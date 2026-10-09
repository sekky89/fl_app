import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';

part 'navigation_stack_policy.freezed.dart';

const _dynamicRouteNamePrefix = 'business:';

/// Keeps runtime business route names disjoint from generated fixed and debug
/// route names, even when loaded route IDs use the same text.
String dynamicRouteName(String routeId) => '$_dynamicRouteNamePrefix$routeId';

String? _dynamicRouteId(String? routeName) {
  if (routeName == null || !routeName.startsWith(_dynamicRouteNamePrefix)) return null;
  return routeName.substring(_dynamicRouteNamePrefix.length);
}

/// Named route and concrete location captured from the active Navigator stack.
@freezed
abstract class ActiveRouteLocation with _$ActiveRouteLocation {
  /// Creates a snapshot of one active route match.
  const factory ActiveRouteLocation({required String routeName, required String matchedLocation}) =
      _ActiveRouteLocation;
}

/// Captures names and concrete locations from declarative, shell, and
/// imperative route matches in the current Navigator stack.
List<ActiveRouteLocation> activeRouteLocations(Iterable<RouteMatchBase> matches) {
  final locations = <ActiveRouteLocation>[];
  void visit(Iterable<RouteMatchBase> current) {
    for (final match in current) {
      if (match case RouteMatch(:final route, :final matchedLocation)) {
        final name = route.name;
        if (name != null) locations.add(ActiveRouteLocation(routeName: name, matchedLocation: matchedLocation));
      }
      if (match case ShellRouteMatch(:final matches)) visit(matches);
    }
  }

  visit(matches);
  return locations;
}

/// Returns the target screen ID when the same logical screen instance already
/// exists on the active Navigator stack.
///
/// Login-session screens are singleton. Business screens have one active instance of each implementation.
String? duplicateScreenId({
  required SessionConfiguration configuration,
  required String targetRouteId,
  required Iterable<ActiveRouteLocation> activeRoutes,
}) {
  final routesById = {for (final route in configuration.routes) route.routeId: route};
  final target = routesById[targetRouteId];
  if (target == null) throw StateError('Route ID is not registered exactly once: $targetRouteId');

  for (final active in activeRoutes) {
    final activeRouteId = _dynamicRouteId(active.routeName);
    final activeDefinition = activeRouteId == null ? null : routesById[activeRouteId];
    if (activeDefinition == null || activeDefinition.screenId != target.screenId) continue;
    return target.screenId;
  }
  return null;
}
