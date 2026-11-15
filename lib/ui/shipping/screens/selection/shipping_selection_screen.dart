import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/selection/selection_widgets.dart';
import 'package:fl_app/ui/shipping/screens/selection/shipping_selection_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Presents one independently owned feature selection screen.
class ShippingSelectionScreen extends ConsumerWidget {
  /// Connects typed route input to a screen-scoped ViewModel.
  const ShippingSelectionScreen({required this.input, required this.semanticId, super.key});

  /// Immutable parameters supplied by the route wrapper.
  final ShippingSelectionInput input;

  /// Stable automation identity of the mounted screen.
  final ds.SemanticId semanticId;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(shippingSelectionViewModelProvider(input));
    final model = ref.read(shippingSelectionViewModelProvider(input).notifier);
    final l10n = AppLocalizations.of(context);
    final masters = model.visibleMasters();
    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: data.navigationIntent,
      onConsumed: model.consumeNavigation,
      onChildReturned: () => unawaited(model.reload()),
      logger: ref.watch(appLoggerProvider),
      child: SelectionPage(
        id: semanticId,
        title: l10n.logisticsShipping,
        busy: data.busy,
        error: data.error,
        back: model.back,
        retry: () => unawaited(model.reload()),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: ds.AppSpacing.medium),
              child: SelectionSearchField(
                id: LogisticsSemanticIds.itemSearch,
                label: l10n.logisticsSearchChoices,
                value: data.search,
                enabled: !data.busy,
                onChanged: model.search,
              ),
            ),
            Expanded(
              child: masters.isEmpty
                  ? Center(child: Text(l10n.emptyList))
                  : ListView.builder(
                      itemCount: masters.length,
                      itemBuilder: (context, index) {
                        final id = masters[index].id;
                        return Semantics(
                          identifier:
                              (input is ShippingDestinationInput
                                      ? LogisticsSemanticIds.officeRow(id)
                                      : LogisticsSemanticIds.partnerRow(id))
                                  .value,
                          child: ds.ListTile(
                            title: Text(masters[index].label),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: data.busy ? null : () => model.choose(id),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
