import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/labeling/screens/labeling_widgets.dart';
import 'package:fl_app/ui/labeling/screens/print/labeling_print_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Independent labeling print screen with screen-owned reads, input, and updates.
class LabelingPrintScreen extends ConsumerWidget {
  /// Creates a screen from validated scalar route arguments.
  const LabelingPrintScreen({required this.partnerId, required this.candidateId, super.key});

  /// Route-owned partnerId.
  final int partnerId;

  /// Route-owned candidateId.
  final int candidateId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final input = LabelingPrintInput(partnerId: partnerId, candidateId: candidateId);
    final view = ref.watch(labelingPrintViewModelProvider(input));
    final model = ref.read(labelingPrintViewModelProvider(input).notifier);
    final data = view;
    final l10n = AppLocalizations.of(context);
    final labelingAllowed = data.order?.steps.any((step) => step.kind == 'labeling') ?? false;

    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: view.navigationIntent,
      onConsumed: model.consumeNavigation,
      logger: ref.watch(appLoggerProvider),
      child: LabelingPage(
        id: ScreenSemanticIds.labelingPrint,
        title: l10n.logisticsLabeling,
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
                LabelingAction(
                  id: LogisticsSemanticIds.prepareWork,
                  label: l10n.logisticsPrepareWork,
                  enabled: !data.busy,
                  onPressed: () => unawaited(model.prepare()),
                ),
              LabelingProgress(order: data.order),
              if (data.order != null && !labelingAllowed) Text(l10n.logisticsLabelingUnavailableForContainerSorting),
              if (data.order != null)
                LabelingAction(
                  id: LogisticsSemanticIds.refreshWork,
                  label: l10n.logisticsRefreshWorkProgress,
                  enabled: !data.busy,
                  onPressed: () => unawaited(model.refresh()),
                ),
              LabelingSelect(
                id: LogisticsSemanticIds.delivery,
                label: l10n.logisticsDeliveryDestination,
                values: data.destinations,
                value: view.destinationOfficeId,
                enabled: !data.busy,
                onChanged: model.setDestinationOfficeId,
              ),
              LabelingField(
                id: LogisticsSemanticIds.printCopies,
                label: l10n.logisticsCopies,
                value: view.copies,
                enabled: !data.busy,
                onChanged: model.setCopies,
                numeric: true,
              ),
              LabelingAction(
                id: LogisticsSemanticIds.printLabel,
                label: l10n.logisticsPrintLabel,
                enabled: !data.busy && labelingAllowed,
                onPressed: () => unawaited(model.print()),
              ),
              if (view.printDialogOpened) Text(l10n.logisticsPrintDialogOpened),
              LabelingField(
                id: LogisticsSemanticIds.workQuantity,
                label: l10n.logisticsQuantityCompleted,
                value: view.quantity,
                enabled: !data.busy,
                onChanged: model.setQuantity,
                numeric: true,
              ),
              LabelingSelect(
                id: LogisticsSemanticIds.owner,
                label: l10n.logisticsStockOwner,
                values: data.organizations,
                value: view.ownerOrgId,
                enabled: !data.busy,
                onChanged: model.setOwnerOrgId,
              ),
              LabelingSelect(
                id: LogisticsSemanticIds.lot,
                label: l10n.logisticsLot,
                values: data.lots,
                value: view.lotId,
                enabled: !data.busy,
                onChanged: model.setLotId,
              ),
              LabelingAction(
                id: LogisticsSemanticIds.createLot,
                label: l10n.logisticsCreateUnnamedLot,
                enabled: !data.busy,
                onPressed: () => unawaited(model.createLot()),
              ),
              LabelingSelect(
                id: LogisticsSemanticIds.stockStatus,
                label: l10n.logisticsStockStatus,
                values: data.statuses,
                value: view.stockStatusId,
                enabled: !data.busy,
                onChanged: model.setStockStatusId,
              ),
              LabelingAction(
                id: LogisticsSemanticIds.confirmWork,
                label: l10n.logisticsConfirmResult,
                enabled: !data.busy && labelingAllowed,
                onPressed: () => unawaited(model.submit()),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
