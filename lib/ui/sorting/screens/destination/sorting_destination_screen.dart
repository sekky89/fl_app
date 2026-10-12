import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/sorting/flow/sorting_screen_flow_adapters.dart';
import 'package:fl_app/ui/sorting/screens/destination/sorting_destination_view_model.dart';
import 'package:fl_app/ui/sorting/screens/sorting_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Independent sorting destination screen using only its stage contract.
class SortingDestinationScreen extends ConsumerWidget {
  /// Creates a route-owned screen without business route parameters.
  const SortingDestinationScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(sortingDestinationDataProvider);
    final view = ref.watch(sortingDestinationViewModelProvider);
    final model = ref.read(sortingDestinationViewModelProvider.notifier);
    final l10n = AppLocalizations.of(context);

    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: view.navigationIntent,
      onConsumed: model.consumeNavigation,
      logger: ref.watch(appLoggerProvider),
      child: SortingPage(
        id: ScreenSemanticIds.sortingDestination,
        title: l10n.logisticsSorting,
        busy: data.busy,
        error: data.error,
        back: model.back,
        retry: () => unawaited(model.reload()),
        body: ListView(
          padding: const EdgeInsets.all(ds.AppSpacing.medium),
          children: [
            SortingSelect(
              id: LogisticsSemanticIds.destination,
              label: l10n.logisticsDeliveryDestination,
              values: data.destinations,
              value: view.destinationOfficeId,
              enabled: !data.busy,
              onChanged: model.destination,
            ),
            Semantics(
              identifier: LogisticsSemanticIds.sortingMethod.value,
              child: SwitchListTile(
                title: Text(l10n.logisticsContainerSorting),
                value: view.containerSorting,
                onChanged: data.busy || data.order != null ? null : (value) => model.containerSorting(value: value),
              ),
            ),
            SortingAction(
              id: LogisticsSemanticIds.prepareWork,
              label: l10n.logisticsNext,
              enabled: !data.busy && view.destinationOfficeId != null,
              onPressed: () => unawaited(model.choose()),
            ),
          ],
        ),
      ),
    );
  }
}
