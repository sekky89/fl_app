import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/selection/item_selection_contract.dart';
import 'package:fl_app/ui/core/ui/selection/item_selection_screen.dart';
import 'package:fl_app/ui/labeling/flow/labeling_flow_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Binds this flow to the shared item View and ViewModel.
class LabelingItemScreen extends ConsumerWidget {
  /// Creates a route-owned screen without business route parameters.
  const LabelingItemScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(labelingFlowStoreProvider);
    final flow = ref.read(labelingFlowStoreProvider.notifier);
    return ItemSelectionScreen(
      kind: ItemScreenKind.labeling,
      data: data,
      actions: ItemSelectionCallbacks(
        onChoose: flow.chooseCandidate,
        onReload: flow.reloadCandidates,
        resolveNextRoute: () => flow.routeForStage(LabelingStage.print),
      ),
      title: AppLocalizations.of(context).logisticsLabeling,
      semanticId: ScreenSemanticIds.labelingItem,
    );
  }
}
