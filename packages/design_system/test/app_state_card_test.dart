import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget buildSubject(Widget child, {double textScaleFactor = 1}) {
    return MaterialApp(
      theme: AppTheme.light(),
      home: MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(textScaleFactor)),
        child: Scaffold(body: SingleChildScrollView(child: child)),
      ),
    );
  }

  testWidgets('empty state exposes stable empty semantics', (tester) async {
    await tester.pumpWidget(
      buildSubject(
        const AppStateCard(
          automationId: 'result-state',
          variant: AppStateCardVariant.empty,
          title: 'No results',
          message: 'Change the filter and try again.',
        ),
      ),
    );

    final semantics = tester.getSemantics(
      find.byKey(const ValueKey<String>('result-state')),
    );
    expect(semantics.identifier, 'result-state');
    expect(semantics.value, 'empty');
    expect(find.text('No results'), findsOneWidget);
  });

  testWidgets('error state exposes an error state and retry action', (
    tester,
  ) async {
    var retries = 0;
    await tester.pumpWidget(
      buildSubject(
        AppStateCard(
          automationId: 'load-state',
          variant: AppStateCardVariant.error,
          title: 'Could not load',
          message: 'Check the connection and try again.',
          actionLabel: 'Retry',
          onAction: () => retries += 1,
        ),
      ),
    );

    final semantics = tester.getSemantics(
      find.byKey(const ValueKey<String>('load-state')),
    );
    expect(semantics.identifier, 'load-state');
    expect(semantics.value, 'error');
    expect(
      find.byKey(const ValueKey<String>('load-state.action')),
      findsOneWidget,
    );

    await tester.tap(find.text('Retry'));
    expect(retries, 1);
  });

  testWidgets('long error content remains visible at a large text scale', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      buildSubject(
        const AppStateCard(
          automationId: 'large-text-state',
          variant: AppStateCardVariant.error,
          title: 'The requested information could not be loaded',
          message:
              'Check the network connection, then return here and try this operation one more time.',
        ),
        textScaleFactor: 3,
      ),
    );

    expect(tester.takeException(), isNull);
    expect(
      find.text('The requested information could not be loaded'),
      findsOneWidget,
    );
    expect(find.textContaining('Check the network connection'), findsOneWidget);
  });
}
