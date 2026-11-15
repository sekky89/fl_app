import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/putaway/screens/putaway_widgets.dart';
import 'package:fl_app/ui/putaway/screens/work/putaway_work_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Independent putaway work screen with route-owned state.
class PutawayWorkScreen extends ConsumerWidget {
  /// Creates a route-owned screen from validated scalar route parameters.
  const PutawayWorkScreen({
    required this.candidateId,
    required this.sourceLocationId,
    required this.destinationLocationId,
    super.key,
  });

  /// Validated route identity.
  final int candidateId;

  /// Validated route identity.
  final int sourceLocationId;

  /// Validated route identity.
  final int destinationLocationId;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final input = PutawayWorkInput(
      candidateId: candidateId,
      sourceLocationId: sourceLocationId,
      destinationLocationId: destinationLocationId,
    );
    final view = ref.watch(putawayWorkViewModelProvider(input));
    final model = ref.read(putawayWorkViewModelProvider(input).notifier);
    final data = view;
    final l10n = AppLocalizations.of(context);

    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: view.navigationIntent,
      onConsumed: model.consumeNavigation,
      onChildReturned: () => unawaited(model.reload()),
      logger: ref.watch(appLoggerProvider),
      child: PutawayPage(
        id: ScreenSemanticIds.putawayWork,
        title: l10n.logisticsPutaway,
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
                PutawayAction(
                  id: LogisticsSemanticIds.prepareWork,
                  label: l10n.logisticsPrepareWork,
                  enabled: !data.busy,
                  onPressed: () => unawaited(model.prepare()),
                ),
              PutawayProgress(order: data.order),
              if (data.order != null)
                PutawayAction(
                  id: LogisticsSemanticIds.refreshWork,
                  label: l10n.logisticsRefreshWorkProgress,
                  enabled: !data.busy,
                  onPressed: () => unawaited(model.refresh()),
                ),
              Text('${l10n.logisticsSourceLocation}: ${model.sourceLocationLabel()}'),
              Text('${l10n.logisticsDestinationLocation}: ${model.destinationLocationLabel()}'),
              PutawayField(
                id: LogisticsSemanticIds.workQuantity,
                label: l10n.logisticsQuantityCompleted,
                value: view.quantity,
                enabled: !data.busy,
                onChanged: model.setQuantity,
                numeric: true,
              ),
              PutawaySelect(
                id: LogisticsSemanticIds.owner,
                label: l10n.logisticsStockOwner,
                values: data.organizations,
                value: view.ownerOrgId,
                enabled: !data.busy,
                onChanged: model.setOwnerOrgId,
              ),
              PutawaySelect(
                id: LogisticsSemanticIds.lot,
                label: l10n.logisticsLot,
                values: data.lots,
                value: view.lotId,
                enabled: !data.busy,
                onChanged: model.setLotId,
              ),
              PutawayAction(
                id: LogisticsSemanticIds.createLot,
                label: l10n.logisticsCreateUnnamedLot,
                enabled: !data.busy,
                onPressed: () => unawaited(model.createLot()),
              ),
              PutawaySelect(
                id: LogisticsSemanticIds.stockStatus,
                label: l10n.logisticsStockStatus,
                values: data.statuses,
                value: view.stockStatusId,
                enabled: !data.busy,
                onChanged: model.setStockStatusId,
              ),
              PutawayAction(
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
