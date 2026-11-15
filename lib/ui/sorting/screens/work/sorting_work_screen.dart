import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/sorting/screens/sorting_widgets.dart';
import 'package:fl_app/ui/sorting/screens/work/sorting_work_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Independent sorting work screen with screen-owned reads, input, and updates.
class SortingWorkScreen extends ConsumerWidget {
  /// Creates a screen from validated scalar route arguments.
  const SortingWorkScreen({
    required this.partnerId,
    required this.candidateId,
    required this.destinationOfficeId,
    required this.containerSorting,
    super.key,
  });

  /// Route-owned partnerId.
  final int partnerId;

  /// Route-owned candidateId.
  final int candidateId;

  /// Route-owned destinationOfficeId.
  final int destinationOfficeId;

  /// Route-owned containerSorting.
  final bool containerSorting;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final input = SortingWorkInput(
      partnerId: partnerId,
      candidateId: candidateId,
      destinationOfficeId: destinationOfficeId,
      containerSorting: containerSorting,
    );
    final view = ref.watch(sortingWorkViewModelProvider(input));
    final model = ref.read(sortingWorkViewModelProvider(input).notifier);
    final data = view;
    final l10n = AppLocalizations.of(context);

    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: view.navigationIntent,
      onConsumed: model.consumeNavigation,
      logger: ref.watch(appLoggerProvider),
      child: SortingPage(
        id: ScreenSemanticIds.sortingWork,
        title: l10n.logisticsSorting,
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
              if (data.order == null)
                SortingAction(
                  id: LogisticsSemanticIds.prepareWork,
                  label: l10n.logisticsPrepareWork,
                  enabled: !data.busy,
                  onPressed: () => unawaited(model.prepare()),
                ),
              SortingProgress(order: data.order),
              if (data.order != null)
                SortingAction(
                  id: LogisticsSemanticIds.refreshWork,
                  label: l10n.logisticsRefreshWorkProgress,
                  enabled: !data.busy,
                  onPressed: () => unawaited(model.refresh()),
                ),
              SortingField(
                id: LogisticsSemanticIds.workQuantity,
                label: l10n.logisticsQuantityCompleted,
                value: view.quantity,
                enabled: !data.busy,
                onChanged: model.setQuantity,
                numeric: true,
              ),
              SortingSelect(
                id: LogisticsSemanticIds.owner,
                label: l10n.logisticsStockOwner,
                values: data.organizations,
                value: view.ownerOrgId,
                enabled: !data.busy,
                onChanged: model.setOwnerOrgId,
              ),
              SortingSelect(
                id: LogisticsSemanticIds.lot,
                label: l10n.logisticsLot,
                values: data.lots,
                value: view.lotId,
                enabled: !data.busy,
                onChanged: model.setLotId,
              ),
              SortingAction(
                id: LogisticsSemanticIds.createLot,
                label: l10n.logisticsCreateUnnamedLot,
                enabled: !data.busy,
                onPressed: () => unawaited(model.createLot()),
              ),
              SortingSelect(
                id: LogisticsSemanticIds.stockStatus,
                label: l10n.logisticsStockStatus,
                values: data.statuses,
                value: view.stockStatusId,
                enabled: !data.busy,
                onChanged: model.setStockStatusId,
              ),
              SortingSelect(
                id: LogisticsSemanticIds.sourceLocation,
                label: l10n.logisticsSourceLocation,
                values: data.locations,
                value: view.sourceLocationId,
                enabled: !data.busy,
                onChanged: model.setSourceLocationId,
              ),
              SortingSelect(
                id: LogisticsSemanticIds.destinationLocation,
                label: l10n.logisticsDestinationLocation,
                values: data.locations,
                value: view.destinationLocationId,
                enabled: !data.busy,
                onChanged: model.setDestinationLocationId,
              ),
              if (data.containerSorting)
                SortingField(
                  id: LogisticsSemanticIds.container,
                  label: l10n.logisticsContainerIdentifier,
                  value: view.containerCode,
                  enabled: !data.busy,
                  onChanged: model.setContainerCode,
                ),
              SortingAction(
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
