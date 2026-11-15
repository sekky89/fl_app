import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/shipping/screens/inspection/shipping_inspection_view_model.dart';
import 'package:fl_app/ui/shipping/screens/shipping_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Independent shipping inspection screen with screen-owned reads, input, and updates.
class ShippingInspectionScreen extends ConsumerWidget {
  /// Creates a screen from validated scalar route arguments.
  const ShippingInspectionScreen({required this.partnerId, required this.destinationOfficeId, super.key});

  /// Route-owned partnerId.
  final int partnerId;

  /// Route-owned destinationOfficeId.
  final int destinationOfficeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final input = ShippingInspectionInput(partnerId: partnerId, destinationOfficeId: destinationOfficeId);
    final view = ref.watch(shippingInspectionViewModelProvider(input));
    final model = ref.read(shippingInspectionViewModelProvider(input).notifier);
    final data = view;
    final l10n = AppLocalizations.of(context);
    final rows = model.visibleRows();
    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: view.navigationIntent,
      onConsumed: model.consumeNavigation,
      logger: ref.watch(appLoggerProvider),
      child: ShippingPage(
        id: ScreenSemanticIds.shippingInspection,
        title: l10n.logisticsShipping,
        busy: data.busy || view.allocationBusy,
        error: view.error ?? data.error,
        saved: data.resultSaved,
        back: model.back,
        retry: () => unawaited(model.reload()),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: ds.AppSpacing.medium),
                child: ShippingField(
                  id: LogisticsSemanticIds.itemSearch,
                  label: l10n.logisticsSearchItems,
                  value: view.search,
                  enabled: !data.busy && !view.allocationBusy,
                  onChanged: model.search,
                ),
              ),
            ),
            SliverList.builder(
              itemCount: rows.length,
              itemBuilder: (context, index) {
                final row = rows[index];
                return Semantics(
                  identifier: LogisticsSemanticIds.candidateRow(row.id).value,
                  child: ListTile(
                    title: Text(row.itemLabel),
                    subtitle: Text('${row.voucherNumber} · ${row.quantity}'),
                    selected: data.candidate?.id == row.id,
                    enabled: !data.busy && !view.allocationBusy,
                    onTap: () => unawaited(model.choose(row)),
                  ),
                );
              },
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(ds.AppSpacing.medium),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (data.candidate == null)
                      Text(l10n.logisticsReturnToTheItemListAnd)
                    else ...[
                      Text(data.candidate!.itemLabel, style: Theme.of(context).textTheme.titleLarge),
                      Text('${data.candidate!.voucherNumber} · ${l10n.logisticsPlanned} ${data.candidate!.quantity}'),
                      if (data.order == null && data.candidate!.stockType != 'DC')
                        DropdownButtonFormField<int>(
                          initialValue: view.upstreamOrderId,
                          decoration: InputDecoration(labelText: l10n.logisticsUpstreamReceivingWorkOrder),
                          items: [
                            for (final row in data.upstreamOrders)
                              DropdownMenuItem(value: row.id, child: Text('#${row.id} · ${row.quantity}')),
                          ],
                          onChanged: !data.busy && !view.allocationBusy ? model.setUpstreamOrderId : null,
                        ),
                      if (data.order == null)
                        ShippingAction(
                          id: LogisticsSemanticIds.prepareWork,
                          label: l10n.logisticsPrepareWork,
                          enabled: !data.busy && !view.allocationBusy,
                          onPressed: () => unawaited(model.prepare()),
                        ),
                      ShippingProgress(order: data.order),
                      if (data.order != null)
                        ShippingAction(
                          id: LogisticsSemanticIds.refreshWork,
                          label: l10n.logisticsRefreshWorkProgress,
                          enabled: !data.busy && !view.allocationBusy,
                          onPressed: () => unawaited(model.refresh()),
                        ),
                      ShippingField(
                        id: LogisticsSemanticIds.workQuantity,
                        label: l10n.logisticsQuantityCompleted,
                        value: view.quantity,
                        enabled: !data.busy && !view.allocationBusy,
                        onChanged: model.setQuantity,
                        numeric: true,
                      ),
                      ShippingSelect(
                        id: LogisticsSemanticIds.owner,
                        label: l10n.logisticsStockOwner,
                        values: data.organizations,
                        value: view.ownerOrgId,
                        enabled: !data.busy && !view.allocationBusy,
                        onChanged: model.setOwnerOrgId,
                      ),
                      ShippingSelect(
                        id: LogisticsSemanticIds.lot,
                        label: l10n.logisticsLot,
                        values: data.lots,
                        value: view.lotId,
                        enabled: !data.busy && !view.allocationBusy,
                        onChanged: model.setLotId,
                      ),
                      ShippingAction(
                        id: LogisticsSemanticIds.createLot,
                        label: l10n.logisticsCreateUnnamedLot,
                        enabled: !data.busy && !view.allocationBusy,
                        onPressed: () => unawaited(model.createLot()),
                      ),
                      ShippingSelect(
                        id: LogisticsSemanticIds.stockStatus,
                        label: l10n.logisticsStockStatus,
                        values: data.statuses,
                        value: view.stockStatusId,
                        enabled: !data.busy && !view.allocationBusy,
                        onChanged: model.setStockStatusId,
                      ),
                      ShippingSelect(
                        id: LogisticsSemanticIds.sourceLocation,
                        label: l10n.logisticsSourceLocation,
                        values: data.locations,
                        value: view.sourceLocationId,
                        enabled: !data.busy && !view.allocationBusy,
                        onChanged: model.setSourceLocationId,
                      ),
                      ShippingAction(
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
                      Semantics(
                        identifier: LogisticsSemanticIds.shipmentCheck.value,
                        child: CheckboxListTile(
                          title: Text(l10n.logisticsItemQuantityAndDeliveryDestinationChecked),
                          value: view.shipmentConfirmed,
                          onChanged: !data.busy && !view.allocationBusy
                              ? (value) => model.confirmShipment(value: value ?? false)
                              : null,
                        ),
                      ),
                      if (view.confirmationRequired) Text(l10n.logisticsShipmentCheckIsRequired),
                      ShippingAction(
                        id: LogisticsSemanticIds.confirmWork,
                        label: l10n.logisticsConfirmResult,
                        enabled: !data.busy && !view.allocationBusy && data.order != null,
                        onPressed: () => unawaited(model.submit()),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
