import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/putaway/flow/putaway_screen_flow_adapters.dart';
import 'package:fl_app/ui/putaway/screens/location/putaway_location_view_model.dart';
import 'package:fl_app/ui/putaway/screens/putaway_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Independent putaway location screen using only its stage contract.
class PutawayLocationScreen extends ConsumerWidget {
  /// Creates a route-owned screen without business route parameters.
  const PutawayLocationScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(putawayLocationDataProvider);
    final view = ref.watch(putawayLocationViewModelProvider);
    final model = ref.read(putawayLocationViewModelProvider.notifier);
    final l10n = AppLocalizations.of(context);

    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: view.navigationIntent,
      onConsumed: model.consumeNavigation,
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
