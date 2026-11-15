import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/sorting/screens/destination/sorting_destination_view_model.dart';
import 'package:fl_app/ui/sorting/screens/sorting_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Independent sorting destination screen with screen-owned reads, input, and updates.
class SortingDestinationScreen extends ConsumerWidget {
  /// Creates a screen from validated scalar route arguments.
  const SortingDestinationScreen({required this.partnerId, required this.candidateId, super.key});

  /// Selected partner scope.
  final int partnerId;

  /// Selected candidate identity.
  final int candidateId;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final input = SortingDestinationInput(partnerId: partnerId, candidateId: candidateId);
    final view = ref.watch(sortingDestinationViewModelProvider(input));
    final model = ref.read(sortingDestinationViewModelProvider(input).notifier);
    final data = view;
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
                onChanged: data.busy ? null : (value) => model.containerSorting(value: value),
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
