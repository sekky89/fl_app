import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/selection/partner_selection_contract.dart';
import 'package:fl_app/ui/core/ui/selection/partner_selection_screen.dart';
import 'package:fl_app/ui/shipping/flow/shipping_flow_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Binds this flow to the shared partner View and ViewModel.
class ShippingPartnerScreen extends ConsumerWidget {
  /// Creates a route-owned screen without business route parameters.
  const ShippingPartnerScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(shippingFlowStoreProvider);
    final flow = ref.read(shippingFlowStoreProvider.notifier);
    return PartnerSelectionScreen(
      kind: PartnerScreenKind.shipping,
      data: data,
      actions: PartnerSelectionCallbacks(
        onChoose: flow.choosePartner,
        onReload: flow.initialize,
        resolveNextRoute: () => flow.routeForStage(ShippingStage.destination),
      ),
      title: AppLocalizations.of(context).logisticsShipping,
      semanticId: ScreenSemanticIds.shippingPartner,
    );
  }
}
