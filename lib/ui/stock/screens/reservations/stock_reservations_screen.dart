import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/stock/screens/reservations/stock_reservations_view_model.dart';
import 'package:fl_app/ui/stock/screens/stock_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Independent reservations stage of the stock flow.
class StockReservationsScreen extends ConsumerWidget {
  /// Creates the stock reservations screen value.
  const StockReservationsScreen({required this.ownerOrgId, super.key});

  /// Inventory owner supplied by the route.
  final int ownerOrgId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = ref.watch(stockReservationsViewModelProvider(ownerOrgId));
    final vm = ref.read(stockReservationsViewModelProvider(ownerOrgId).notifier);
    final state = view;
    final l10n = AppLocalizations.of(context);
    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: view.navigationIntent,
      onConsumed: vm.consumeNavigation,
      onChildReturned: () => unawaited(vm.refreshStock()),
      logger: ref.watch(appLoggerProvider),
      child: FlowFrame(
        screenId: ScreenSemanticIds.stockReservations,
        title: l10n.logisticsReservations,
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
            itemCount: state.reservations.length,
            itemBuilder: (context, index) {
              final reservation = state.reservations[index];
              return Semantics(
                identifier: StockSemanticIds.reservationRow(reservation.id).value,
                child: ds.ListTile(
                  title: Text('${l10n.logisticsVoucherDetail} ${reservation.voucherDetailId}: ${reservation.quantity}'),
                  subtitle: Text('${l10n.logisticsConsumed}: ${reservation.consumedQuantity}'),
                  onTap: state.busy || reservation.released ? null : () => vm.selectReservation(reservation),
                  trailing: reservation.released
                      ? Text(l10n.logisticsReleased)
                      : TextButton(
                          onPressed: state.busy ? null : () => unawaited(vm.release(reservation)),
                          child: Text(l10n.logisticsRelease),
                        ),
                ),
              );
            },
          ),
          flowControls([
            if (state.selectedReservation != null) ...[
              FlowInput(
                id: LogisticsSemanticIds.reservationQuantity,
                label: l10n.logisticsNewReservedQuantity,
                value: view.quantity,
                enabled: !state.busy,
                onChanged: vm.setQuantity,
                numeric: true,
              ),
              FlowAction(
                id: LogisticsSemanticIds.changeReservation,
                label: l10n.logisticsChangeReservation,
                enabled: !state.busy,
                action: vm.changeReservation,
              ),
            ],
          ]),
        ],
      ),
    );
  }
}
