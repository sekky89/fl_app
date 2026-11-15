import 'dart:async';

import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/stock/screens/edit/stock_edit_view_model.dart';
import 'package:fl_app/ui/stock/screens/stock_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Independent edit stage of the stock flow.
class StockEditScreen extends ConsumerWidget {
  /// Creates the stock edit screen value.
  const StockEditScreen({required this.ownerOrgId, required this.stockId, super.key});

  /// Inventory owner supplied by the route.
  final int ownerOrgId;

  /// Optional stock target supplied by the route.
  final int stockId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = ref.watch(stockEditViewModelProvider(ownerOrgId, stockId));
    final vm = ref.read(stockEditViewModelProvider(ownerOrgId, stockId).notifier);
    final state = view;
    final l10n = AppLocalizations.of(context);
    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: view.navigationIntent,
      onConsumed: vm.consumeNavigation,
      onChildReturned: () => unawaited(vm.refreshStock()),
      logger: ref.watch(appLoggerProvider),
      child: FlowFrame(
        screenId: ScreenSemanticIds.stockEdit,
        title: l10n.logisticsStock,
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
            if (state.selectedStock case final stock?)
              Text('${l10n.logisticsStock} ${stock.id}: ${stock.availableQuantity}'),
            FlowInput(
              id: LogisticsSemanticIds.stockQuantity,
              label: l10n.logisticsQuantity,
              value: view.quantity,
              enabled: !state.busy && state.selectedStock != null,
              onChanged: vm.setQuantity,
              numeric: true,
            ),
            FlowAction(
              id: LogisticsSemanticIds.reservationTargets,
              label: l10n.logisticsLoadReservationTargets,
              enabled: !state.busy && state.selectedStock != null,
              action: vm.reservationCandidates,
            ),
            DropdownButtonFormField<int>(
              key: ValueKey('target:${state.candidate?.id}:${state.candidates.length}'),
              initialValue: state.candidate?.id,
              decoration: InputDecoration(labelText: l10n.logisticsVoucherDetail),
              items: [
                for (final candidate in state.candidates)
                  DropdownMenuItem(
                    value: candidate.id,
                    child: Text('${candidate.voucherNumber} · ${candidate.itemLabel}'),
                  ),
              ],
              onChanged: state.busy
                  ? null
                  : (id) {
                      if (id != null) vm.selectReservationTarget(state.candidates.singleWhere((c) => c.id == id));
                    },
            ),
            FlowAction(
              id: LogisticsSemanticIds.reserveStock,
              label: l10n.logisticsReserveStock,
              enabled: !state.busy && state.candidate != null,
              action: vm.reserve,
            ),
            FlowAction(
              id: LogisticsSemanticIds.startCount,
              label: l10n.logisticsStartInventoryCount,
              enabled: !state.busy && state.selectedStock != null,
              action: vm.startAndOpenCount,
            ),
          ]),
        ],
      ),
    );
  }
}
