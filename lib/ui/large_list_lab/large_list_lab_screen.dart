import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:fl_app/ui/large_list_lab/view_models/large_list_lab_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LargeListLabScreen extends ConsumerStatefulWidget {
  const LargeListLabScreen({super.key});

  @override
  ConsumerState<LargeListLabScreen> createState() => _LargeListLabScreenState();
}

class _LargeListLabScreenState extends ConsumerState<LargeListLabScreen> {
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
    final state = ref.watch(largeListLabViewModelProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.largeListLabTitle)),
      body: Semantics(
        identifier: ScreenAutomationIds.largeListLab.value,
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
                      for (final count in LargeListLabViewModel.supportedRecordCounts)
                        ButtonSegment(value: count, label: Text(l10n.itemsCount(count))),
                    ],
                    selected: {state.selectedRecordCount},
                    onSelectionChanged: state.phase == LargeListLoadPhase.loading
                        ? null
                        : (selection) =>
                              ref.read(largeListLabViewModelProvider.notifier).selectRecordCount(selection.single),
                  ),
                  const SizedBox(height: ds.AppSpacing.small),
                  Row(
                    children: [
                      Expanded(
                        child: ds.Button(
                          automationId: LargeListLabAutomationIds.load,
                          label: l10n.largeListLabLoad,
                          onPressed: state.phase == LargeListLoadPhase.loading
                              ? null
                              : () => unawaited(ref.read(largeListLabViewModelProvider.notifier).loadSelected()),
                        ),
                      ),
                      const SizedBox(width: ds.AppSpacing.small),
                      Expanded(
                        child: ds.Button(
                          automationId: LargeListLabAutomationIds.jumpToEnd,
                          label: l10n.largeListLabJumpToEnd,
                          variant: ds.ButtonVariant.secondary,
                          onPressed: state.phase == LargeListLoadPhase.ready ? _jumpToEnd : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: ds.AppSpacing.small),
                  Semantics(
                    identifier: LargeListLabAutomationIds.status.value,
                    value: _phaseLabel(l10n, state.phase),
                    liveRegion: true,
                    child: Text(_phaseLabel(l10n, state.phase)),
                  ),
                  Semantics(
                    identifier: LargeListLabAutomationIds.recordCount.value,
                    value: l10n.itemsCount(state.loadedRecordCount),
                    child: Text(l10n.itemsCount(state.loadedRecordCount)),
                  ),
                  Semantics(
                    identifier: LargeListLabAutomationIds.endReached.value,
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

  Widget _buildList(LargeListLabState state) {
    if (state.phase == LargeListLoadPhase.loading) {
      return const Center(child: ds.LoadingIndicator(automationId: LargeListLabAutomationIds.loading));
    }
    if (state.phase != LargeListLoadPhase.ready) return const SizedBox.shrink();
    return CustomScrollView(
      controller: _scrollController,
      slivers: [
        SliverFixedExtentList.builder(
          itemExtent: _rowExtent,
          itemCount: state.loadedRecordCount,
          itemBuilder: (context, index) {
            final record = ref.read(largeListLabViewModelProvider.notifier).recordAt(index);
            return Semantics(
              identifier: LargeListLabAutomationIds.row.value,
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
      ref.read(largeListLabViewModelProvider.notifier).markEndReached();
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
