import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/selection/item_selection_contract.dart';
import 'package:fl_app/ui/core/ui/selection/item_selection_screen.dart';
import 'package:fl_app/ui/receiving/flow/receiving_flow_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Binds this flow to the shared item View and ViewModel.
class ReceivingItemScreen extends ConsumerWidget {
  /// Creates a route-owned screen without business route parameters.
  const ReceivingItemScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(receivingFlowStoreProvider);
    final flow = ref.read(receivingFlowStoreProvider.notifier);
    return ItemSelectionScreen(
      kind: ItemScreenKind.receiving,
      data: data,
      actions: ItemSelectionCallbacks(
        onChoose: flow.chooseCandidate,
        onReload: flow.reloadCandidates,
        resolveNextRoute: () => flow.routeForStage(ReceivingStage.work),
      ),
      title: AppLocalizations.of(context).logisticsReceiving,
      semanticId: ScreenSemanticIds.receivingItem,
    );
  }
}
