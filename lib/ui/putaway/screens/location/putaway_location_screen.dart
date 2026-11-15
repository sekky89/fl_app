import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/putaway/screens/location/putaway_location_view_model.dart';
import 'package:fl_app/ui/putaway/screens/putaway_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Independent putaway location screen connected to its dedicated flow.
class PutawayLocationScreen extends ConsumerWidget {
  /// Creates a route-owned screen without business route parameters.
  const PutawayLocationScreen({required this.candidateId, super.key});

  /// Selected detail supplied by the route.
  final int candidateId;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final input = PutawayLocationInput(candidateId: candidateId);
    final view = ref.watch(putawayLocationViewModelProvider(input));
    final model = ref.read(putawayLocationViewModelProvider(input).notifier);
    final data = view;
    final l10n = AppLocalizations.of(context);

    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: view.navigationIntent,
      onConsumed: model.consumeNavigation,
      onChildReturned: () => unawaited(model.reload()),
      logger: ref.watch(appLoggerProvider),
      child: PutawayPage(
        id: ScreenSemanticIds.putawayLocation,
        title: l10n.logisticsPutaway,
        busy: data.busy,
        error: view.error ?? data.error,
        back: model.back,
        retry: () => unawaited(model.reload()),
        body: ListView(
          padding: const EdgeInsets.all(ds.AppSpacing.medium),
          children: [
            PutawaySelect(
              id: LogisticsSemanticIds.sourceLocation,
              label: l10n.logisticsSourceLocation,
              values: data.locations,
              value: view.sourceLocationId,
              enabled: !data.busy,
              onChanged: model.source,
            ),
            PutawaySelect(
              id: LogisticsSemanticIds.destinationLocation,
              label: l10n.logisticsDestinationLocation,
              values: data.locations,
              value: view.destinationLocationId,
              enabled: !data.busy,
              onChanged: model.destination,
            ),
            PutawayAction(
              id: LogisticsSemanticIds.prepareWork,
              label: l10n.logisticsNext,
              enabled: !data.busy,
              onPressed: () => unawaited(model.choose()),
            ),
          ],
        ),
      ),
    );
  }
}
