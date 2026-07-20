import 'dart:collection';

import 'package:fl_app/ui/core/ui_effect.dart';

final class RouteParameter {
  const RouteParameter({required this.name, required this.value}) : assert(name != ''), assert(value != '');

  final String name;
  final String value;
}

sealed class NavigationIntent implements UiEffect {
  const NavigationIntent({required this.id});

  @override
  final UiEffectId id;
}

/// A typed request to open a route registered in the validated session graph.
/// Resolution into a concrete location remains a View/routing responsibility.
final class OpenRouteNavigationIntent extends NavigationIntent {
  OpenRouteNavigationIntent({
    required super.id,
    required this.routeId,
    List<RouteParameter> pathParameters = const [],
    List<RouteParameter> queryParameters = const [],
  }) : assert(routeId != ''),
       pathParameters = UnmodifiableListView(pathParameters),
       queryParameters = UnmodifiableListView(queryParameters),
       assert(_hasUniqueNames(pathParameters)),
       assert(_hasUniqueNames(queryParameters));

  final String routeId;
  final List<RouteParameter> pathParameters;
  final List<RouteParameter> queryParameters;
}

final class BackNavigationIntent extends NavigationIntent {
  const BackNavigationIntent({required super.id});
}

bool _hasUniqueNames(List<RouteParameter> parameters) =>
    parameters.map((parameter) => parameter.name).toSet().length == parameters.length;
