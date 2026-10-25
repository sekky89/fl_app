import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/selection/partner_selection_contract.dart';
import 'package:fl_app/ui/core/ui/selection/partner_selection_screen.dart';
import 'package:fl_app/ui/picking/flow/picking_flow_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Binds this flow to the shared partner View and ViewModel.
class PickingPartnerScreen extends ConsumerWidget {
  /// Creates a route-owned screen without business route parameters.
  const PickingPartnerScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(pickingFlowStoreProvider);
    final flow = ref.read(pickingFlowStoreProvider.notifier);
    return PartnerSelectionScreen(
      kind: PartnerScreenKind.picking,
      data: data,
      actions: PartnerSelectionCallbacks(
        onChoose: flow.choosePartner,
        onReload: flow.initialize,
        resolveNextRoute: () => flow.routeForStage(PickingStage.office),
      ),
      title: AppLocalizations.of(context).logisticsPicking,
      semanticId: ScreenSemanticIds.pickingPartner,
    );
  }
}
