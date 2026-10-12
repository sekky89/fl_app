import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/picking/flow/picking_screen_flow_adapters.dart';
import 'package:fl_app/ui/picking/screens/picking_widgets.dart';
import 'package:fl_app/ui/picking/screens/work/picking_work_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Independent picking work screen using only its stage contract.
class PickingWorkScreen extends ConsumerWidget {
  /// Creates a route-owned screen without business route parameters.
  const PickingWorkScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(pickingWorkDataProvider);
    final view = ref.watch(pickingWorkViewModelProvider);
    final model = ref.read(pickingWorkViewModelProvider.notifier);
    final l10n = AppLocalizations.of(context);

    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: view.navigationIntent,
      onConsumed: model.consumeNavigation,
      logger: ref.watch(appLoggerProvider),
      child: PickingPage(
        id: ScreenSemanticIds.pickingWork,
        title: l10n.logisticsPicking,
        busy: data.busy || view.allocationBusy,
        error: view.error ?? data.error,
        saved: data.resultSaved,
        back: model.back,
        retry: () => unawaited(model.reload()),
        body: ListView(
          padding: const EdgeInsets.all(ds.AppSpacing.medium),
          children: [
            if (data.candidate == null)
              Text(l10n.logisticsReturnToTheItemListAnd)
            else ...[
              Text(data.candidate!.itemLabel, style: Theme.of(context).textTheme.titleLarge),
              Text('${data.candidate!.voucherNumber} · ${l10n.logisticsPlanned} ${data.candidate!.quantity}'),
              if (data.order == null)
                PickingAction(
                  id: LogisticsSemanticIds.prepareWork,
                  label: l10n.logisticsPrepareWork,
                  enabled: !data.busy && !view.allocationBusy,
                  onPressed: () => unawaited(model.prepare()),
                ),
              PickingProgress(order: data.order),
              if (data.order != null)
                PickingAction(
                  id: LogisticsSemanticIds.refreshWork,
                  label: l10n.logisticsRefreshWorkProgress,
                  enabled: !data.busy && !view.allocationBusy,
                  onPressed: () => unawaited(model.refresh()),
                ),
              PickingField(
                id: LogisticsSemanticIds.workQuantity,
                label: l10n.logisticsQuantityCompleted,
                value: view.quantity,
                enabled: !data.busy && !view.allocationBusy,
                onChanged: model.setQuantity,
                numeric: true,
              ),
              PickingSelect(
                id: LogisticsSemanticIds.owner,
                label: l10n.logisticsStockOwner,
                values: data.organizations,
                value: view.ownerOrgId,
                enabled: !data.busy && !view.allocationBusy,
                onChanged: model.setOwnerOrgId,
              ),
              PickingSelect(
                id: LogisticsSemanticIds.lot,
                label: l10n.logisticsLot,
                values: data.lots,
                value: view.lotId,
                enabled: !data.busy && !view.allocationBusy,
                onChanged: model.setLotId,
              ),
              PickingAction(
                id: LogisticsSemanticIds.createLot,
                label: l10n.logisticsCreateUnnamedLot,
                enabled: !data.busy && !view.allocationBusy,
                onPressed: () => unawaited(model.createLot()),
              ),
              PickingSelect(
                id: LogisticsSemanticIds.stockStatus,
                label: l10n.logisticsStockStatus,
                values: data.statuses,
                value: view.stockStatusId,
                enabled: !data.busy && !view.allocationBusy,
                onChanged: model.setStockStatusId,
              ),
              PickingSelect(
                id: LogisticsSemanticIds.sourceLocation,
                label: l10n.logisticsSourceLocation,
                values: data.locations,
                value: view.sourceLocationId,
                enabled: !data.busy && !view.allocationBusy,
                onChanged: model.setSourceLocationId,
              ),
              PickingSelect(
                id: LogisticsSemanticIds.destinationLocation,
                label: l10n.logisticsDestinationLocation,
                values: data.locations,
                value: view.destinationLocationId,
                enabled: !data.busy && !view.allocationBusy,
                onChanged: model.setDestinationLocationId,
              ),
              PickingAction(
                id: LogisticsSemanticIds.loadReservations,
                label: l10n.logisticsLoadMatchingReservations,
                enabled: !data.busy && !view.allocationBusy && view.ownerOrgId != null,
                onPressed: () => unawaited(model.loadAllocations()),
              ),
              Semantics(
                identifier: LogisticsSemanticIds.workReservation.value,
                child: DropdownButtonFormField<int>(
                  key: ValueKey(view.reservationId),
                  initialValue: view.reservationId,
                  decoration: InputDecoration(labelText: l10n.logisticsReservationWhenReserved),
                  items: [
                    for (final row in model.eligibleReservations())
                      DropdownMenuItem(
                        value: row.id,
                        child: Text('#${row.id} · ${row.quantity - row.consumedQuantity}'),
                      ),
                  ],
                  onChanged: !data.busy && !view.allocationBusy ? model.selectReservation : null,
                ),
              ),
              PickingAction(
                id: LogisticsSemanticIds.confirmWork,
                label: l10n.logisticsConfirmResult,
                enabled: !data.busy && !view.allocationBusy && data.order != null,
                onPressed: () => unawaited(model.submit()),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
