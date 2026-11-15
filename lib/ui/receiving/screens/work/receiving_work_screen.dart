import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/receiving/screens/receiving_widgets.dart';
import 'package:fl_app/ui/receiving/screens/work/receiving_work_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Independent receiving work screen with route-owned state.
class ReceivingWorkScreen extends ConsumerWidget {
  /// Creates a route-owned screen from validated scalar route parameters.
  const ReceivingWorkScreen({required this.partnerId, required this.candidateId, super.key});

  /// Validated route identity.
  final int partnerId;

  /// Validated route identity.
  final int candidateId;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final input = ReceivingWorkInput(partnerId: partnerId, candidateId: candidateId);
    final view = ref.watch(receivingWorkViewModelProvider(input));
    final model = ref.read(receivingWorkViewModelProvider(input).notifier);
    final data = view;
    final l10n = AppLocalizations.of(context);

    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: view.navigationIntent,
      onConsumed: model.consumeNavigation,
      onChildReturned: () => unawaited(model.reload()),
      logger: ref.watch(appLoggerProvider),
      child: ReceivingPage(
        id: ScreenSemanticIds.receivingWork,
        title: l10n.logisticsReceiving,
        busy: data.busy,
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
              if (data.candidate!.stockType == 'TC2')
                Semantics(
                  identifier: LogisticsSemanticIds.sortingMethod.value,
                  child: SwitchListTile(
                    title: Text(l10n.logisticsContainerSorting),
                    value: data.order == null
                        ? view.containerSorting
                        : data.order!.steps.any((step) => step.kind == 'container_sorting'),
                    onChanged: data.busy || data.order != null ? null : (value) => model.containerSorting(value: value),
                  ),
                ),
              if (data.order == null)
                ReceivingAction(
                  id: LogisticsSemanticIds.prepareWork,
                  label: l10n.logisticsPrepareWork,
                  enabled: !data.busy,
                  onPressed: () => unawaited(model.prepare()),
                ),
              ReceivingProgress(order: data.order),
              if (data.order != null)
                ReceivingAction(
                  id: LogisticsSemanticIds.refreshWork,
                  label: l10n.logisticsRefreshWorkProgress,
                  enabled: !data.busy,
                  onPressed: () => unawaited(model.refresh()),
                ),
              ReceivingField(
                id: LogisticsSemanticIds.workQuantity,
                label: l10n.logisticsQuantityCompleted,
                value: view.quantity,
                enabled: !data.busy,
                onChanged: model.setQuantity,
                numeric: true,
              ),
              ReceivingSelect(
                id: LogisticsSemanticIds.owner,
                label: l10n.logisticsStockOwner,
                values: data.organizations,
                value: view.ownerOrgId,
                enabled: !data.busy,
                onChanged: model.setOwnerOrgId,
              ),
              ReceivingSelect(
                id: LogisticsSemanticIds.lot,
                label: l10n.logisticsLot,
                values: data.lots,
                value: view.lotId,
                enabled: !data.busy,
                onChanged: model.setLotId,
              ),
              ReceivingAction(
                id: LogisticsSemanticIds.createLot,
                label: l10n.logisticsCreateUnnamedLot,
                enabled: !data.busy,
                onPressed: () => unawaited(model.createLot()),
              ),
              ReceivingSelect(
                id: LogisticsSemanticIds.stockStatus,
                label: l10n.logisticsStockStatus,
                values: data.statuses,
                value: view.stockStatusId,
                enabled: !data.busy,
                onChanged: model.setStockStatusId,
              ),
              ReceivingSelect(
                id: LogisticsSemanticIds.destinationLocation,
                label: l10n.logisticsDestinationLocation,
                values: data.locations,
                value: view.destinationLocationId,
                enabled: !data.busy,
                onChanged: model.setDestinationLocationId,
              ),
              ReceivingAction(
                id: LogisticsSemanticIds.confirmWork,
                label: l10n.logisticsConfirmResult,
                enabled: !data.busy && data.order != null,
                onPressed: () => unawaited(model.submit()),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
