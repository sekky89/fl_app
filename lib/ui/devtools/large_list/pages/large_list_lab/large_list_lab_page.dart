import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/devtools/large_list/pages/large_list_lab/large_list_lab_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LargeListLabPage extends ConsumerStatefulWidget {
  const LargeListLabPage({super.key});

  @override
  ConsumerState<LargeListLabPage> createState() => _LargeListLabPageState();
}

class _LargeListLabPageState extends ConsumerState<LargeListLabPage> {
  static const _rowExtent = 72.0;
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_observeScrollEnd);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_observeScrollEnd)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(largeListLabPageControllerProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.largeListLabTitle)),
      body: Semantics(
        identifier: ScreenSemanticIds.largeListLab.value,
        container: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(ds.AppSpacing.medium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.largeListLabDescription),
                  const SizedBox(height: ds.AppSpacing.medium),
                  SegmentedButton<int>(
                    segments: [
                      for (final count in LargeListLabPageController.supportedRecordCounts)
                        ButtonSegment(value: count, label: Text(l10n.itemsCount(count))),
                    ],
                    selected: {state.selectedRecordCount},
                    onSelectionChanged: state.phase == LargeListLoadPhase.loading
                        ? null
                        : (selection) =>
                              ref.read(largeListLabPageControllerProvider.notifier).selectRecordCount(selection.single),
                  ),
                  const SizedBox(height: ds.AppSpacing.small),
                  Row(
                    children: [
                      Expanded(
                        child: Semantics(
                          key: ValueKey<String>(LargeListLabSemanticIds.load.value),
                          identifier: LargeListLabSemanticIds.load.value,
                          label: l10n.largeListLabLoad,
                          button: true,
                          enabled: state.phase != LargeListLoadPhase.loading,
                          onTap: state.phase == LargeListLoadPhase.loading
                              ? null
                              : () => unawaited(ref.read(largeListLabPageControllerProvider.notifier).loadSelected()),
                          excludeSemantics: true,
                          child: FilledButton(
                            onPressed: state.phase == LargeListLoadPhase.loading
                                ? null
                                : () => unawaited(ref.read(largeListLabPageControllerProvider.notifier).loadSelected()),
                            child: Text(l10n.largeListLabLoad),
                          ),
                        ),
                      ),
                      const SizedBox(width: ds.AppSpacing.small),
                      Expanded(
                        child: Semantics(
                          key: ValueKey<String>(LargeListLabSemanticIds.jumpToEnd.value),
                          identifier: LargeListLabSemanticIds.jumpToEnd.value,
                          label: l10n.largeListLabJumpToEnd,
                          button: true,
                          enabled: state.phase == LargeListLoadPhase.ready,
                          onTap: state.phase == LargeListLoadPhase.ready ? _jumpToEnd : null,
                          excludeSemantics: true,
                          child: OutlinedButton(
                            onPressed: state.phase == LargeListLoadPhase.ready ? _jumpToEnd : null,
                            child: Text(l10n.largeListLabJumpToEnd),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: ds.AppSpacing.small),
                  Semantics(
                    identifier: LargeListLabSemanticIds.status.value,
                    value: _phaseLabel(l10n, state.phase),
                    liveRegion: true,
                    child: Text(_phaseLabel(l10n, state.phase)),
                  ),
                  Semantics(
                    identifier: LargeListLabSemanticIds.recordCount.value,
                    value: l10n.itemsCount(state.loadedRecordCount),
                    child: Text(l10n.itemsCount(state.loadedRecordCount)),
                  ),
                  Semantics(
                    identifier: LargeListLabSemanticIds.endReached.value,
                    value: state.reachedEnd ? l10n.largeListLabEndReached : l10n.largeListLabEndNotReached,
                    liveRegion: true,
                    child: Text(state.reachedEnd ? l10n.largeListLabEndReached : l10n.largeListLabEndNotReached),
                  ),
                ],
              ),
            ),
            Expanded(child: _buildList(state)),
          ],
        ),
      ),
    );
  }

  Widget _buildList(LargeListLabPageState state) {
    if (state.phase == LargeListLoadPhase.loading) {
      return const Center(child: ds.LoadingIndicator(semanticId: LargeListLabSemanticIds.loading));
    }
    if (state.phase != LargeListLoadPhase.ready) return const SizedBox.shrink();
    return CustomScrollView(
      controller: _scrollController,
      slivers: [
        SliverFixedExtentList.builder(
          itemExtent: _rowExtent,
          itemCount: state.loadedRecordCount,
          itemBuilder: (context, index) {
            final record = ref.read(largeListLabPageControllerProvider.notifier).recordAt(index);
            return Semantics(
              identifier: LargeListLabSemanticIds.row.value,
              value: record.id,
              child: ListTile(
                key: ValueKey(record.id),
                leading: Text('${record.index + 1}'),
                title: Text(record.id),
                subtitle: Text(record.groupId),
              ),
            );
          },
        ),
      ],
    );
  }

  void _observeScrollEnd() {
    if (_scrollController.hasClients && _scrollController.position.extentAfter <= 1) {
      ref.read(largeListLabPageControllerProvider.notifier).markEndReached();
    }
  }

  void _jumpToEnd() {
    if (!_scrollController.hasClients) return;
    _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
    _observeScrollEnd();
  }
}

String _phaseLabel(AppLocalizations l10n, LargeListLoadPhase phase) => switch (phase) {
  LargeListLoadPhase.idle => l10n.largeListLabIdle,
  LargeListLoadPhase.loading => l10n.largeListLabLoading,
  LargeListLoadPhase.ready => l10n.largeListLabReady,
};
