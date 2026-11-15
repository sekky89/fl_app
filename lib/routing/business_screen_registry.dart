import 'package:fl_app/domain/session/business_screen_id.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/business_route_parameters.dart';
import 'package:fl_app/routing/navigation_stack_policy.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/imports/screens/imports_screens.dart';
import 'package:fl_app/ui/labeling/screens/labeling_screens.dart';
import 'package:fl_app/ui/picking/screens/picking_screens.dart';
import 'package:fl_app/ui/putaway/screens/putaway_screens.dart';
import 'package:fl_app/ui/receiving/screens/receiving_screens.dart';
import 'package:fl_app/ui/shipping/screens/shipping_screens.dart';
import 'package:fl_app/ui/sorting/screens/sorting_screens.dart';
import 'package:fl_app/ui/stock/screens/stock_screens.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Builds one registered business screen without carrying business data in routes.
typedef BusinessScreenBuilder = Widget Function(BuildContext context, GoRouterState state);

/// Screens implemented by independently owned workflow features.
final Map<String, BusinessScreenBuilder> businessScreenRegistry = Map<String, BusinessScreenBuilder>.unmodifiable(
  <String, BusinessScreenBuilder>{
    BusinessScreenIds.receivingPartner: (context, state) => const ReceivingPartnerScreen(),
    BusinessScreenIds.receivingItem: (context, state) =>
        ReceivingItemScreen(partnerId: _requiredId(state, 'partnerId')),
    BusinessScreenIds.receivingWork: (context, state) =>
        ReceivingWorkScreen(partnerId: _requiredId(state, 'partnerId'), candidateId: _requiredId(state, 'candidateId')),
    BusinessScreenIds.putawayItem: (context, state) => const PutawayItemScreen(),
    BusinessScreenIds.putawayLocation: (context, state) =>
        PutawayLocationScreen(candidateId: _requiredId(state, 'candidateId')),
    BusinessScreenIds.putawayWork: (context, state) => PutawayWorkScreen(
      candidateId: _requiredId(state, 'candidateId'),
      sourceLocationId: _requiredId(state, 'sourceLocationId'),
      destinationLocationId: _requiredId(state, 'destinationLocationId'),
    ),
    BusinessScreenIds.pickingPartner: (context, state) => const PickingPartnerScreen(),
    BusinessScreenIds.pickingOffice: (context, state) =>
        PickingOfficeScreen(partnerId: _requiredId(state, 'partnerId')),
    BusinessScreenIds.pickingItem: (context, state) =>
        PickingItemScreen(partnerId: _requiredId(state, 'partnerId'), officeId: _requiredId(state, 'officeId')),
    BusinessScreenIds.pickingWork: (context, state) => PickingWorkScreen(
      partnerId: _requiredId(state, 'partnerId'),
      officeId: _requiredId(state, 'officeId'),
      candidateId: _requiredId(state, 'candidateId'),
    ),
    BusinessScreenIds.labelingPartner: (context, state) => const LabelingPartnerScreen(),
    BusinessScreenIds.labelingItem: (context, state) => LabelingItemScreen(partnerId: _requiredId(state, 'partnerId')),
    BusinessScreenIds.labelingPrint: (context, state) =>
        LabelingPrintScreen(partnerId: _requiredId(state, 'partnerId'), candidateId: _requiredId(state, 'candidateId')),
    BusinessScreenIds.sortingPartner: (context, state) => const SortingPartnerScreen(),
    BusinessScreenIds.sortingItem: (context, state) => SortingItemScreen(partnerId: _requiredId(state, 'partnerId')),
    BusinessScreenIds.sortingDestination: (context, state) => SortingDestinationScreen(
      partnerId: _requiredId(state, 'partnerId'),
      candidateId: _requiredId(state, 'candidateId'),
    ),
    BusinessScreenIds.sortingWork: (context, state) => SortingWorkScreen(
      partnerId: _requiredId(state, 'partnerId'),
      candidateId: _requiredId(state, 'candidateId'),
      destinationOfficeId: _requiredId(state, 'destinationOfficeId'),
      containerSorting: _requiredFlag(state, 'containerSorting'),
    ),
    BusinessScreenIds.shippingPartner: (context, state) => const ShippingPartnerScreen(),
    BusinessScreenIds.shippingDestination: (context, state) =>
        ShippingDestinationScreen(partnerId: _requiredId(state, 'partnerId')),
    BusinessScreenIds.shippingInspection: (context, state) => ShippingInspectionScreen(
      partnerId: _requiredId(state, 'partnerId'),
      destinationOfficeId: _requiredId(state, 'destinationOfficeId'),
    ),
    BusinessScreenIds.stockOverview: (context, state) => const StockOverviewScreen(),
    BusinessScreenIds.stockEdit: (context, state) =>
        StockEditScreen(ownerOrgId: _requiredId(state, 'ownerOrgId'), stockId: _requiredId(state, 'stockId')),
    BusinessScreenIds.stockReservations: (context, state) =>
        StockReservationsScreen(ownerOrgId: _requiredId(state, 'ownerOrgId')),
    BusinessScreenIds.stockCounts: (context, state) => StockCountsScreen(
      ownerOrgId: _requiredId(state, 'ownerOrgId'),
      stockId: _optionalId(state, 'stockId'),
      countId: _optionalId(state, 'countId'),
    ),
    BusinessScreenIds.importsScope: (context, state) => const ImportsScopeScreen(),
    BusinessScreenIds.importsSettings: (context, state) =>
        ImportsSettingsScreen(partnerId: _requiredId(state, 'partnerId'), officeId: _optionalId(state, 'officeId')),
    BusinessScreenIds.importsUpload: (context, state) => ImportsUploadScreen(
      partnerId: _requiredId(state, 'partnerId'),
      settingId: _requiredId(state, 'settingId'),
      officeId: _optionalId(state, 'officeId'),
    ),
  },
);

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
    builder: (context, state) {
      try {
        validateBusinessRouteParameters(definition.screenId, state.uri, pathParameters: state.pathParameters);
        return builder(context, state);
      } on FormatException {
        return Semantics(
          identifier: ScreenSemanticIds.invalidRoute.value,
          child: Scaffold(
            body: Center(child: Text(AppLocalizations.of(context).logisticsCheckTheRequiredSelectionsAndQuantity)),
          ),
        );
      }
    },
    routes: [
      for (final child in definitions.where((route) => route.parentRouteId == definition.routeId))
        buildRegisteredBusinessRoute(child, definitions: definitions, parentPath: definition.path),
    ],
  );
}

int _requiredId(GoRouterState state, String name) =>
    BusinessRouteParameters(state.uri, state.pathParameters).requiredId(name);
int? _optionalId(GoRouterState state, String name) =>
    BusinessRouteParameters(state.uri, state.pathParameters).optionalId(name);
bool _requiredFlag(GoRouterState state, String name) =>
    BusinessRouteParameters(state.uri, state.pathParameters).requiredFlag(name);
