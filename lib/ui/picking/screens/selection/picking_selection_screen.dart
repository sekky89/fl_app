import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/selection/selection_widgets.dart';
import 'package:fl_app/ui/picking/screens/selection/picking_selection_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Presents one independently owned feature selection screen.
class PickingSelectionScreen extends ConsumerWidget {
  /// Connects typed route input to a screen-scoped ViewModel.
  const PickingSelectionScreen({required this.input, required this.semanticId, super.key});

  /// Immutable parameters supplied by the route wrapper.
  final PickingSelectionInput input;

  /// Stable automation identity of the mounted screen.
  final ds.SemanticId semanticId;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(pickingSelectionViewModelProvider(input));
    final model = ref.read(pickingSelectionViewModelProvider(input).notifier);
    final l10n = AppLocalizations.of(context);
    final item = input is PickingItemInput;
    final masters = model.visibleMasters();
    final candidates = model.visibleCandidates();
    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: data.navigationIntent,
      onConsumed: model.consumeNavigation,
      onChildReturned: () => unawaited(model.reload()),
      logger: ref.watch(appLoggerProvider),
      child: SelectionPage(
        id: semanticId,
        title: l10n.logisticsPicking,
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
                label: item ? l10n.logisticsSearchItems : l10n.logisticsSearchChoices,
                value: data.search,
                enabled: !data.busy,
                onChanged: model.search,
              ),
            ),
            Expanded(
              child: (item ? candidates.isEmpty : masters.isEmpty)
                  ? Center(child: Text(l10n.emptyList))
                  : ListView.builder(
                      itemCount: item ? candidates.length : masters.length,
                      itemBuilder: (context, index) {
                        final id = item ? candidates[index].id : masters[index].id;
                        return Semantics(
                          identifier:
                              (item
                                      ? LogisticsSemanticIds.candidateRow(id)
                                      : (input is PickingOfficeInput
                                            ? LogisticsSemanticIds.officeRow(id)
                                            : LogisticsSemanticIds.partnerRow(id)))
                                  .value,
                          child: ds.ListTile(
                            title: Text(item ? candidates[index].itemLabel : masters[index].label),
                            subtitle: item
                                ? Text('${candidates[index].voucherNumber} · ${candidates[index].quantity}')
                                : null,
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
