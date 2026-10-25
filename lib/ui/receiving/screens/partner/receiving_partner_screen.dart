import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/selection/partner_selection_contract.dart';
import 'package:fl_app/ui/core/ui/selection/partner_selection_screen.dart';
import 'package:fl_app/ui/receiving/flow/receiving_flow_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Binds this flow to the shared partner View and ViewModel.
class ReceivingPartnerScreen extends ConsumerWidget {
  /// Creates a route-owned screen without business route parameters.
  const ReceivingPartnerScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(receivingFlowStoreProvider);
    final flow = ref.read(receivingFlowStoreProvider.notifier);
    return PartnerSelectionScreen(
      kind: PartnerScreenKind.receiving,
      data: data,
      actions: PartnerSelectionCallbacks(
        onChoose: flow.choosePartner,
        onReload: flow.initialize,
        resolveNextRoute: () => flow.routeForStage(ReceivingStage.item),
      ),
      title: AppLocalizations.of(context).logisticsReceiving,
      semanticId: ScreenSemanticIds.receivingPartner,
    );
  }
}
