import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:go_router/go_router.dart';

const _dynamicRouteNamePrefix = 'business:';

/// Keeps runtime business route names disjoint from generated fixed and debug
/// route names, even when loaded route IDs use the same text.
String dynamicRouteName(String routeId) => '$_dynamicRouteNamePrefix$routeId';

String? _dynamicRouteId(String? routeName) {
  if (routeName == null || !routeName.startsWith(_dynamicRouteNamePrefix)) return null;
  return routeName.substring(_dynamicRouteNamePrefix.length);
}

final class ActiveRouteLocation {
  const ActiveRouteLocation({required this.routeName, required this.matchedLocation});

  final String routeName;
  final String matchedLocation;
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
/// Login-session screens are singleton. Business-flow screens are keyed by
/// `flowInstanceId`. Page screens are keyed by every typed path parameter in
/// their route contract, so another flow or item remains a distinct instance.
String? duplicateScreenId({
  required SessionConfiguration configuration,
  required String targetRouteId,
  required Map<String, String> targetPathParameters,
  required Iterable<ActiveRouteLocation> activeRoutes,
}) {
  final routesById = {for (final route in configuration.routes) route.routeId: route};
  final target = routesById[targetRouteId];
  if (target == null) throw StateError('Route ID is not registered exactly once: $targetRouteId');
  final targetIdentity = _instanceIdentity(target, targetPathParameters);

  for (final active in activeRoutes) {
    final activeRouteId = _dynamicRouteId(active.routeName);
    final activeDefinition = activeRouteId == null ? null : routesById[activeRouteId];
    if (activeDefinition == null || activeDefinition.screenId != target.screenId) continue;
    final activeParameters = _pathParameters(activeDefinition.path, active.matchedLocation);
    if (activeParameters == null) continue;
    if (_mapsEqual(_instanceIdentity(activeDefinition, activeParameters), targetIdentity)) {
      return target.screenId;
    }
  }
  return null;
}

bool _mapsEqual(Map<String, String> left, Map<String, String> right) =>
    left.length == right.length && left.entries.every((entry) => right[entry.key] == entry.value);

Map<String, String> _instanceIdentity(RouteDefinition route, Map<String, String> pathParameters) =>
    switch (route.scope) {
      RouteScope.loginSession => const {},
      RouteScope.businessFlow => {'flowInstanceId': ?pathParameters['flowInstanceId']},
      RouteScope.page => {for (final name in _pathParameterNames(route.path)) name: ?pathParameters[name]},
    };

Iterable<String> _pathParameterNames(String path) =>
    RegExp(r':([A-Za-z][A-Za-z0-9_]*)').allMatches(path).map((match) => match.group(1)!);

Map<String, String>? _pathParameters(String template, String matchedLocation) {
  final templateSegments = Uri.parse(template).pathSegments;
  final actualSegments = Uri.parse(matchedLocation).pathSegments;
  if (templateSegments.length != actualSegments.length) return null;
  final result = <String, String>{};
  for (var index = 0; index < templateSegments.length; index++) {
    final templateSegment = templateSegments[index];
    final actualSegment = actualSegments[index];
    if (templateSegment.startsWith(':')) {
      result[templateSegment.substring(1)] = actualSegment;
    } else if (templateSegment != actualSegment) {
      return null;
    }
  }
  return result;
}
