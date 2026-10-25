import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/selection/item_selection_contract.dart';
import 'package:fl_app/ui/core/ui/selection/item_selection_screen.dart';
import 'package:fl_app/ui/sorting/flow/sorting_flow_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Binds this flow to the shared item View and ViewModel.
class SortingItemScreen extends ConsumerWidget {
  /// Creates a route-owned screen without business route parameters.
  const SortingItemScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(sortingFlowStoreProvider);
    final flow = ref.read(sortingFlowStoreProvider.notifier);
    return ItemSelectionScreen(
      kind: ItemScreenKind.sorting,
      data: data,
      actions: ItemSelectionCallbacks(
        onChoose: flow.chooseCandidate,
        onReload: flow.reloadCandidates,
        resolveNextRoute: () => flow.routeForStage(SortingStage.destination),
      ),
      title: AppLocalizations.of(context).logisticsSorting,
      semanticId: ScreenSemanticIds.sortingItem,
    );
  }
}
