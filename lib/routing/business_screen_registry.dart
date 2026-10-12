import 'package:fl_app/domain/session/business_screen_id.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/routing/navigation_stack_policy.dart';
import 'package:fl_app/ui/imports/flow/imports_flow_host.dart';
import 'package:fl_app/ui/imports/screens/imports_screens.dart';
import 'package:fl_app/ui/labeling/flow/labeling_flow_host.dart';
import 'package:fl_app/ui/labeling/screens/labeling_screens.dart';
import 'package:fl_app/ui/picking/flow/picking_flow_host.dart';
import 'package:fl_app/ui/picking/screens/picking_screens.dart';
import 'package:fl_app/ui/putaway/flow/putaway_flow_host.dart';
import 'package:fl_app/ui/putaway/screens/putaway_screens.dart';
import 'package:fl_app/ui/receiving/flow/receiving_flow_host.dart';
import 'package:fl_app/ui/receiving/screens/receiving_screens.dart';
import 'package:fl_app/ui/shipping/flow/shipping_flow_host.dart';
import 'package:fl_app/ui/shipping/screens/shipping_screens.dart';
import 'package:fl_app/ui/sorting/flow/sorting_flow_host.dart';
import 'package:fl_app/ui/sorting/screens/sorting_screens.dart';
import 'package:fl_app/ui/stock/flow/stock_flow_host.dart';
import 'package:fl_app/ui/stock/screens/stock_screens.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Builds one registered business screen without carrying business data in routes.
typedef BusinessScreenBuilder = Widget Function(BuildContext context, GoRouterState state);

/// Screens implemented by independently owned workflow features.
final Map<String, BusinessScreenBuilder> businessScreenRegistry = Map.unmodifiable({
  BusinessScreenIds.receivingPartner: (context, state) => const ReceivingPartnerScreen(),
  BusinessScreenIds.receivingItem: (context, state) => const ReceivingItemScreen(),
  BusinessScreenIds.receivingWork: (context, state) => const ReceivingWorkScreen(),
  BusinessScreenIds.putawayItem: (context, state) => const PutawayItemScreen(),
  BusinessScreenIds.putawayLocation: (context, state) => const PutawayLocationScreen(),
  BusinessScreenIds.putawayWork: (context, state) => const PutawayWorkScreen(),
  BusinessScreenIds.pickingPartner: (context, state) => const PickingPartnerScreen(),
  BusinessScreenIds.pickingOffice: (context, state) => const PickingOfficeScreen(),
  BusinessScreenIds.pickingItem: (context, state) => const PickingItemScreen(),
  BusinessScreenIds.pickingWork: (context, state) => const PickingWorkScreen(),
  BusinessScreenIds.labelingPartner: (context, state) => const LabelingPartnerScreen(),
  BusinessScreenIds.labelingItem: (context, state) => const LabelingItemScreen(),
  BusinessScreenIds.labelingPrint: (context, state) => const LabelingPrintScreen(),
  BusinessScreenIds.sortingPartner: (context, state) => const SortingPartnerScreen(),
  BusinessScreenIds.sortingItem: (context, state) => const SortingItemScreen(),
  BusinessScreenIds.sortingDestination: (context, state) => const SortingDestinationScreen(),
  BusinessScreenIds.sortingWork: (context, state) => const SortingWorkScreen(),
  BusinessScreenIds.shippingPartner: (context, state) => const ShippingPartnerScreen(),
  BusinessScreenIds.shippingDestination: (context, state) => const ShippingDestinationScreen(),
  BusinessScreenIds.shippingInspection: (context, state) => const ShippingInspectionScreen(),
  BusinessScreenIds.stockOverview: (context, state) => const StockOverviewScreen(),
  BusinessScreenIds.stockEdit: (context, state) => const StockEditScreen(),
  BusinessScreenIds.stockReservations: (context, state) => const StockReservationsScreen(),
  BusinessScreenIds.stockCounts: (context, state) => const StockCountsScreen(),
  BusinessScreenIds.importsScope: (context, state) => const ImportsScopeScreen(),
  BusinessScreenIds.importsSettings: (context, state) => const ImportsSettingsScreen(),
  BusinessScreenIds.importsUpload: (context, state) => const ImportsUploadScreen(),
});

/// Builds a route and its declared descendants from a validated route graph.
GoRoute buildRegisteredBusinessRoute(
  RouteDefinition definition, {
  List<RouteDefinition> definitions = const [],
  String? parentPath,
}) {
  final builder = businessScreenRegistry[definition.screenId];
  if (builder == null) throw StateError('Unsupported validated screen: ${definition.screenId}');
  final path = parentPath == null ? definition.path : definition.path.substring(parentPath.length + 1);
  return GoRoute(
    path: path,
    name: dynamicRouteName(definition.routeId),
    builder: builder,
    routes: [
      for (final child in definitions.where((route) => route.parentRouteId == definition.routeId))
        buildRegisteredBusinessRoute(child, definitions: definitions, parentPath: definition.path),
    ],
  );
}

/// Retains only the feature state belonging to the active business route subtree.
Widget buildRegisteredBusinessFlowHost({required Widget child, required String workflowId}) => switch (workflowId) {
  'receiving' => ReceivingFlowHost(child: child),
  'putaway' => PutawayFlowHost(child: child),
  'picking' => PickingFlowHost(child: child),
  'labeling' => LabelingFlowHost(child: child),
  'sorting' => SortingFlowHost(child: child),
  'shipping' => ShippingFlowHost(child: child),
  'stock' => StockFlowHost(child: child),
  'imports' => ImportsFlowHost(child: child),
  _ => throw StateError('Unsupported workflow: $workflowId'),
};
