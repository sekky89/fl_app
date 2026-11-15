import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/stock/screens/counts/stock_counts_view_model.dart';
import 'package:fl_app/ui/stock/screens/stock_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Independent counts stage of the stock flow.
class StockCountsScreen extends ConsumerWidget {
  /// Creates the stock counts screen value.
  const StockCountsScreen({required this.ownerOrgId, this.stockId, this.countId, super.key});

  /// Inventory owner supplied by the route.
  final int ownerOrgId;

  /// Optional stock target supplied by the route.
  final int? stockId;

  /// Optional existing count supplied by the route.
  final int? countId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = ref.watch(stockCountsViewModelProvider(ownerOrgId, stockId: stockId, countId: countId));
    final vm = ref.read(stockCountsViewModelProvider(ownerOrgId, stockId: stockId, countId: countId).notifier);
    final state = view;
    final l10n = AppLocalizations.of(context);
    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: view.navigationIntent,
      onConsumed: vm.consumeNavigation,
      onChildReturned: () => unawaited(vm.refreshStock()),
      logger: ref.watch(appLoggerProvider),
      child: FlowFrame(
        screenId: ScreenSemanticIds.stockCounts,
        title: l10n.logisticsInventoryCounts,
        busy: state.busy,
        error: state.error,
        notice: state.notice,
        slivers: [
          flowControls([
            if (state.hasPendingUpdate)
              FlowAction(
                id: FeedbackSemanticIds.errorRetry,
                label: l10n.retry,
                enabled: !state.busy,
                action: vm.retryPending,
              ),
            FlowAction(
              id: LogisticsSemanticIds.refreshStock,
              label: l10n.logisticsRefreshStock,
              enabled: !state.busy,
              action: vm.refreshStock,
            ),
          ]),
          SliverList.builder(
            itemCount: state.counts.length,
            itemBuilder: (context, index) {
              final count = state.counts[index];
              return Semantics(
                identifier: StockSemanticIds.countRow(count.id).value,
                child: ds.ListTile(
                  title: Text('${l10n.logisticsStock} ${count.stockBalanceId}'),
                  subtitle: Text(
                    '${l10n.logisticsBaselineCounted}: ${count.baselineQuantity} / ${count.countedQuantity ?? l10n.logisticsUncounted}',
                  ),
                  trailing: count.approvedAt != null ? Text(l10n.logisticsApproved) : const Icon(Icons.edit_outlined),
                  onTap: state.busy || count.approvedAt != null ? null : () => vm.selectCount(count),
                ),
              );
            },
          ),
          flowControls([
            if (state.selectedCount case final count?) ...[
              Text(
                '${l10n.logisticsDifference}: ${count.countedQuantity == null ? '—' : count.countedQuantity! - count.baselineQuantity}',
              ),
              FlowInput(
                id: LogisticsSemanticIds.countQuantity,
                label: l10n.logisticsCountedQuantityZeroAllowed,
                value: view.quantity,
                enabled: !state.busy,
                onChanged: vm.setQuantity,
                numeric: true,
              ),
              FlowAction(
                id: LogisticsSemanticIds.recordCount,
                label: l10n.logisticsSaveCount,
                enabled: !state.busy,
                action: vm.recordCount,
              ),
              FlowAction(
                id: LogisticsSemanticIds.approveCount,
                label: l10n.logisticsApproveDifferenceAndAdjustStock,
                enabled:
                    !state.busy &&
                    count.countedQuantity != null &&
                    num.tryParse(view.quantity) == count.countedQuantity,
                action: vm.approveCount,
              ),
            ],
          ]),
        ],
      ),
    );
  }
}
