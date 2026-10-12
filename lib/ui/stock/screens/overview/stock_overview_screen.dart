import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/stock/flow/contracts/stock_screen_contracts.dart';
import 'package:fl_app/ui/stock/flow/stock_screen_adapters.dart';
import 'package:fl_app/ui/stock/screens/overview/stock_overview_view_model.dart';
import 'package:fl_app/ui/stock/screens/stock_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Independent overview stage of the stock flow.
class StockOverviewScreen extends ConsumerWidget {
  /// Creates the stock overview screen value.
  const StockOverviewScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = ref.watch(stockOverviewViewModelProvider);
    final vm = ref.read(stockOverviewViewModelProvider.notifier);
    final state = ref.watch(stockOverviewDataProvider);
    final l10n = AppLocalizations.of(context);
    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: view.navigationIntent,
      onConsumed: vm.consumeNavigation,
      logger: ref.watch(appLoggerProvider),
      child: FlowFrame(
        screenId: ScreenSemanticIds.stockOverview,
        title: l10n.logisticsStock,
        busy: state.busy,
        error: state.error,
        notice: state.notice,
        slivers: [
          flowControls([
            if (state.masters == null)
              FlowAction(
                id: FeedbackSemanticIds.errorRetry,
                label: l10n.logisticsRetryLoading,
                enabled: !state.busy,
                action: vm.retryLoad,
              ),
            if (state.masters case final masters?)
              FlowSelect(
                id: LogisticsSemanticIds.stockOwner,
                label: l10n.logisticsStockOwner,
                values: masters.organizations,
                value: state.ownerOrgId,
                enabled: !state.busy,
                onChanged: vm.setOwner,
              ),
            FlowAction(
              id: LogisticsSemanticIds.refreshStock,
              label: l10n.logisticsRefreshStock,
              enabled: !state.busy && state.ownerOrgId != null,
              action: vm.refreshStock,
            ),
            TextButton(
              onPressed: state.busy || state.ownerOrgId == null ? null : () => vm.openStage(StockStage.reservations),
              child: Text(l10n.logisticsReservations),
            ),
            TextButton(
              onPressed: state.busy || state.ownerOrgId == null ? null : () => vm.openStage(StockStage.counts),
              child: Text(l10n.logisticsInventoryCounts),
            ),
          ]),
          SliverList.builder(
            itemCount: state.stocks.length,
            itemBuilder: (context, index) {
              final stock = state.stocks[index];
              final masters = state.masters;
              String name(List<LogisticsMaster>? values, int? id) =>
                  values?.where((v) => v.id == id).firstOrNull?.label ?? '';
              return Semantics(
                identifier: LogisticsSemanticIds.stockRow(stock.id).value,
                child: ds.ListTile(
                  title: Text(
                    '${name(masters?.items, stock.itemVariantId)} · ${name(masters?.locations, stock.locationId)}',
                  ),
                  subtitle: Text(
                    '${l10n.logisticsLot}: ${name(masters?.lots, stock.lotId)} · ${l10n.logisticsStockStatus}: ${name(masters?.stockStatuses, stock.stockStatusId)}\n${l10n.logisticsOnHandReservedAvailable}: ${stock.quantity} / ${stock.reservedQuantity} / ${stock.availableQuantity}',
                  ),
                  onTap: state.busy
                      ? null
                      : () {
                          vm
                            ..selectStock(stock)
                            ..openStage(StockStage.edit);
                        },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
