import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/selection/item_selection_contract.dart';
import 'package:fl_app/ui/core/ui/selection/item_selection_screen.dart';
import 'package:fl_app/ui/putaway/flow/putaway_flow_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Binds this flow to the shared item View and ViewModel.
class PutawayItemScreen extends ConsumerWidget {
  /// Creates a route-owned screen without business route parameters.
  const PutawayItemScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(putawayFlowStoreProvider);
    final flow = ref.read(putawayFlowStoreProvider.notifier);
    return ItemSelectionScreen(
      kind: ItemScreenKind.putaway,
      data: data,
      actions: ItemSelectionCallbacks(
        onChoose: flow.chooseCandidate,
        onReload: flow.reloadCandidates,
        resolveNextRoute: () => flow.routeForStage(PutawayStage.location),
      ),
      title: AppLocalizations.of(context).logisticsPutaway,
      semanticId: ScreenSemanticIds.putawayItem,
    );
  }
}
