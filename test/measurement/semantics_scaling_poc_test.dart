import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

const _rowCount = 10000;
const _rowExtent = 56.0;
const _timingSampleCount = 5;

enum _IdentifierStrategy { none, viewportContract, everyRequiredRowElement }

void main() {
  testWidgets('Semantics identifier strategies preserve lazy construction and expose their structural cost', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    try {
      await _runProbe(tester);
    } finally {
      semantics.dispose();
    }
  });
}

Future<void> _runProbe(WidgetTester tester) async {
  // Prime Flutter's first-build and font/layout caches before elapsed-time
  // observations so one strategy does not absorb one-time framework startup.
  await tester.pumpWidget(_ProbeApp(strategy: _IdentifierStrategy.none, onRowBuilt: (_) {}));
  await tester.pump();
  await tester.drag(find.byType(ListView), const Offset(0, -2800));
  await tester.pump();
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump();

  final results = <_IdentifierStrategy, _ProbeResult>{};
  final initialBuildSamples = {for (final strategy in _IdentifierStrategy.values) strategy: <int>[]};
  final scrollUpdateSamples = {for (final strategy in _IdentifierStrategy.values) strategy: <int>[]};
  for (var round = 0; round < _timingSampleCount; round += 1) {
    for (var offset = 0; offset < _IdentifierStrategy.values.length; offset += 1) {
      final strategy = _IdentifierStrategy.values[(round + offset) % _IdentifierStrategy.values.length];
      final result = await _measure(tester, strategy);
      results[strategy] = result;
      initialBuildSamples[strategy]!.add(result.initialBuildElapsedMicroseconds);
      scrollUpdateSamples[strategy]!.add(result.scrollUpdateElapsedMicroseconds);
    }
  }

  final noIdentifiers = results[_IdentifierStrategy.none]!;
  final viewportContract = results[_IdentifierStrategy.viewportContract]!;
  final everyRequiredRowElement = results[_IdentifierStrategy.everyRequiredRowElement]!;

  for (final result in results.values) {
    expect(result.initialUniqueBuiltRows, isPositive);
    expect(result.initialUniqueBuiltRows, lessThan(_rowCount));
    expect(result.uniqueBuiltRowsAfterScroll, lessThan(_rowCount));
    expect(result.uniqueBuiltRowsAfterScroll, greaterThan(result.initialUniqueBuiltRows));
    expect(result.initialSemanticNodeCount, isPositive);
  }

  expect(noIdentifiers.initialIdentifierCount, 0);
  expect(viewportContract.initialIdentifierCount, 2);
  expect(
    everyRequiredRowElement.initialIdentifierCount,
    greaterThanOrEqualTo(everyRequiredRowElement.initialUniqueBuiltRows * 4),
  );
  expect(everyRequiredRowElement.initialIdentifierCount, greaterThan(viewportContract.initialIdentifierCount));

  // Timings are deliberately emitted as diagnostic evidence only. Host load,
  // debug-mode assertions, and the test renderer make fixed thresholds flaky
  // and unsuitable as release-device performance criteria.
  // ignore: avoid_print
  print(
    'SEMANTICS_SCALING_POC ${jsonEncode({'schemaVersion': 1, 'environment': 'flutter-widget-test-debug-host', 'rowCount': _rowCount, 'timingSampleCount': _timingSampleCount, 'results': results.map((strategy, result) => MapEntry(strategy.name, result.toJson(initialBuildSamples: initialBuildSamples[strategy]!, scrollUpdateSamples: scrollUpdateSamples[strategy]!)))})}',
  );
}

Future<_ProbeResult> _measure(WidgetTester tester, _IdentifierStrategy strategy) async {
  final builtRows = <int>{};
  var builderInvocationCount = 0;

  final initialWatch = Stopwatch()..start();
  await tester.pumpWidget(
    _ProbeApp(
      strategy: strategy,
      onRowBuilt: (index) {
        builderInvocationCount += 1;
        builtRows.add(index);
      },
    ),
  );
  await tester.pump();
  initialWatch.stop();

  final initialUniqueBuiltRows = builtRows.length;
  final initialBuilderInvocationCount = builderInvocationCount;
  final initialTree = _semanticsSnapshot(tester);

  final updateWatch = Stopwatch()..start();
  await tester.drag(find.byType(ListView), const Offset(0, -2800));
  await tester.pump();
  updateWatch.stop();

  final updatedTree = _semanticsSnapshot(tester);
  return _ProbeResult(
    initialUniqueBuiltRows: initialUniqueBuiltRows,
    uniqueBuiltRowsAfterScroll: builtRows.length,
    initialBuilderInvocationCount: initialBuilderInvocationCount,
    builderInvocationCountAfterScroll: builderInvocationCount,
    initialSemanticNodeCount: initialTree.nodeCount,
    semanticNodeCountAfterScroll: updatedTree.nodeCount,
    initialIdentifierCount: initialTree.identifierCount,
    identifierCountAfterScroll: updatedTree.identifierCount,
    initialBuildElapsedMicroseconds: initialWatch.elapsedMicroseconds,
    scrollUpdateElapsedMicroseconds: updateWatch.elapsedMicroseconds,
  );
}

_SemanticsSnapshot _semanticsSnapshot(WidgetTester tester) {
  final root = _findSemanticsRoot(tester.binding.rootPipelineOwner);
  if (root == null) return const _SemanticsSnapshot(nodeCount: 0, identifierCount: 0);

  var nodeCount = 0;
  var identifierCount = 0;
  void visit(SemanticsNode node) {
    nodeCount += 1;
    if (node.getSemanticsData().identifier.isNotEmpty) identifierCount += 1;
    node.visitChildren((child) {
      visit(child);
      return true;
    });
  }

  visit(root);
  return _SemanticsSnapshot(nodeCount: nodeCount, identifierCount: identifierCount);
}

SemanticsNode? _findSemanticsRoot(PipelineOwner owner) {
  final node = owner.semanticsOwner?.rootSemanticsNode;
  if (node != null) return node;

  SemanticsNode? result;
  owner.visitChildren((child) {
    result ??= _findSemanticsRoot(child);
  });
  return result;
}

class _ProbeApp extends StatelessWidget {
  const _ProbeApp({required this.strategy, required this.onRowBuilt});

  final _IdentifierStrategy strategy;
  final ValueChanged<int> onRowBuilt;

  @override
  Widget build(BuildContext context) {
    final list = ListView.builder(
      scrollCacheExtent: const ScrollCacheExtent.pixels(0),
      itemCount: _rowCount,
      itemExtent: _rowExtent,
      itemBuilder: (context, index) {
        onRowBuilt(index);
        final row = _ProbeRow(
          index: index,
          includeIdentifiers: strategy == _IdentifierStrategy.everyRequiredRowElement,
        );
        return switch (strategy) {
          _IdentifierStrategy.none || _IdentifierStrategy.viewportContract => row,
          _IdentifierStrategy.everyRequiredRowElement => row,
        };
      },
    );

    final body = switch (strategy) {
      _IdentifierStrategy.none || _IdentifierStrategy.everyRequiredRowElement => list,
      _IdentifierStrategy.viewportContract => Column(
        children: [
          Semantics(identifier: 'poc.large-list.status', value: 'ready', child: const Text('Ready')),
          Expanded(
            child: Semantics(
              identifier: 'poc.large-list.viewport',
              container: true,
              explicitChildNodes: true,
              child: list,
            ),
          ),
        ],
      ),
    };

    return MaterialApp(
      home: Scaffold(body: SizedBox(height: 600, child: body)),
    );
  }
}

class _ProbeRow extends StatelessWidget {
  const _ProbeRow({required this.index, required this.includeIdentifiers});

  final int index;
  final bool includeIdentifiers;

  @override
  Widget build(BuildContext context) {
    final name = Text('Record ${index + 1}');
    final status = Text(index.isEven ? 'Available' : 'Reserved');
    final input = Checkbox(value: index.isEven, onChanged: (_) {});
    final action = IconButton(tooltip: 'Open', onPressed: () {}, icon: const Icon(Icons.open_in_new));
    return Row(
      children: [
        Expanded(
          child: includeIdentifiers
              ? Semantics(
                  identifier: 'poc.large-list.row.name',
                  value: 'Record ${index + 1}',
                  child: ExcludeSemantics(child: name),
                )
              : name,
        ),
        Expanded(
          child: includeIdentifiers
              ? Semantics(
                  identifier: 'poc.large-list.row.status',
                  value: index.isEven ? 'Available' : 'Reserved',
                  child: ExcludeSemantics(child: status),
                )
              : status,
        ),
        if (includeIdentifiers) Semantics(identifier: 'poc.large-list.row.selected', child: input) else input,
        if (includeIdentifiers) Semantics(identifier: 'poc.large-list.row.open', child: action) else action,
      ],
    );
  }
}

class _SemanticsSnapshot {
  const _SemanticsSnapshot({required this.nodeCount, required this.identifierCount});

  final int nodeCount;
  final int identifierCount;
}

class _ProbeResult {
  const _ProbeResult({
    required this.initialUniqueBuiltRows,
    required this.uniqueBuiltRowsAfterScroll,
    required this.initialBuilderInvocationCount,
    required this.builderInvocationCountAfterScroll,
    required this.initialSemanticNodeCount,
    required this.semanticNodeCountAfterScroll,
    required this.initialIdentifierCount,
    required this.identifierCountAfterScroll,
    required this.initialBuildElapsedMicroseconds,
    required this.scrollUpdateElapsedMicroseconds,
  });

  final int initialUniqueBuiltRows;
  final int uniqueBuiltRowsAfterScroll;
  final int initialBuilderInvocationCount;
  final int builderInvocationCountAfterScroll;
  final int initialSemanticNodeCount;
  final int semanticNodeCountAfterScroll;
  final int initialIdentifierCount;
  final int identifierCountAfterScroll;
  final int initialBuildElapsedMicroseconds;
  final int scrollUpdateElapsedMicroseconds;

  Map<String, Object> toJson({required List<int> initialBuildSamples, required List<int> scrollUpdateSamples}) => {
    'initialUniqueBuiltRows': initialUniqueBuiltRows,
    'uniqueBuiltRowsAfterScroll': uniqueBuiltRowsAfterScroll,
    'initialBuilderInvocationCount': initialBuilderInvocationCount,
    'builderInvocationCountAfterScroll': builderInvocationCountAfterScroll,
    'initialSemanticNodeCount': initialSemanticNodeCount,
    'semanticNodeCountAfterScroll': semanticNodeCountAfterScroll,
    'initialIdentifierCount': initialIdentifierCount,
    'identifierCountAfterScroll': identifierCountAfterScroll,
    'initialBuildElapsedMicroseconds': _timingJson(initialBuildSamples),
    'scrollUpdateElapsedMicroseconds': _timingJson(scrollUpdateSamples),
  };
}

Map<String, Object> _timingJson(List<int> samples) {
  final sorted = [...samples]..sort();
  return {'samples': samples, 'median': sorted[sorted.length ~/ 2], 'minimum': sorted.first, 'maximum': sorted.last};
}
