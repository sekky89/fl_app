import 'dart:async';

import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/routing/business_screen_registry.dart';
import 'package:fl_app/routing/fixed_routes.dart';
import 'package:fl_app/routing/navigation_stack_policy.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

/// Owns routing resources and replaces the graph when the session snapshot changes.
@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final navigatorObservers = ref.watch(navigatorObserversProvider);
  final routingConfig = ValueNotifier<RoutingConfig>(_routingConfigFor(ref.read(sessionViewProvider)));
  late final GoRouter router;
  router = GoRouter.routingConfig(
    routingConfig: routingConfig,
    initialLocation: const SessionLoadingRoute().location,
    observers: navigatorObservers,
    errorBuilder: (context, state) => Scaffold(body: Center(child: Text(state.error.toString()))),
  );
  ref.listen(sessionViewProvider, (previous, next) {
    final destination = _fixedLocationFor(next);
    final previousDestination = previous == null ? null : _fixedLocationFor(previous);
    if (previousDestination != destination || previous?.configuration != next.configuration) {
      routingConfig.value = _routingConfigFor(next);
    }
    if (previousDestination != destination) {
      // ValueNotifier updates synchronously, while GoRouter applies a new
      // RoutingConfig through its own notification cycle. Defer navigation so
      // the previous graph's redirect cannot send the new destination back to
      // the old session route.
      scheduleMicrotask(() {
        if (!ref.mounted) return;
        if (_fixedLocationFor(ref.read(sessionViewProvider)) == destination) router.go(destination);
      });
    }
  });
  ref.onDispose(() {
    router.dispose();
    routingConfig.dispose();
  });
  return router;
}

RoutingConfig _routingConfigFor(SessionState session) {
  return RoutingConfig(
    routes: <RouteBase>[
      ...$appRoutes,
      if (session case SessionReady(:final configuration))
        for (final workflow in configuration.workflows)
          ShellRoute(
            builder: (context, state, child) =>
                buildRegisteredBusinessFlowHost(child: child, workflowId: workflow.workflowId),
            routes: [
              buildRegisteredBusinessRoute(
                configuration.routes.singleWhere((route) => route.routeId == workflow.rootRouteId),
                definitions: configuration.routes,
              ),
            ],
          ),
    ],
    redirect: (context, state) {
      final requiredFixedLocation = _fixedLocationFor(session);
      if (session is! SessionReady) {
        return state.uri.path == requiredFixedLocation ? null : requiredFixedLocation;
      }
      if (_startupFixedLocations.contains(state.uri.path) && state.uri.path != const MenuRoute().location) {
        return const MenuRoute().location;
      }
      return null;
    },
  );
}

final Set<String> _startupFixedLocations = {
  const LoginRoute().location,
  const SessionLoadingRoute().location,
  const ConfigurationErrorRoute().location,
  const MenuRoute().location,
};

String _fixedLocationFor(SessionState session) => switch (session) {
  SessionBootstrap() => const SessionLoadingRoute().location,
  SessionUnauthenticated() => const LoginRoute().location,
  SessionLoading() => const SessionLoadingRoute().location,
  SessionReady() => const MenuRoute().location,
  SessionLoadError() => const ConfigurationErrorRoute().location,
};

/// Resolves a unique session route and its declared parameters to a location.
///
/// Throws [StateError] when [routeId] is not registered exactly once.
String resolveRouteLocation(
  GoRouter router,
  SessionConfiguration configuration,
  String routeId,
  Map<String, String> pathParameters, {
  Map<String, String> queryParameters = const {},
}) {
  final matchingRoutes = configuration.routes.where((route) => route.routeId == routeId).toList(growable: false);
  if (matchingRoutes.length != 1) throw StateError('Route ID is not registered exactly once: $routeId');
  return router.namedLocation(
    dynamicRouteName(routeId),
    pathParameters: pathParameters,
    queryParameters: queryParameters,
  );
}

/// Resolves the unique route associated with [screenId] in the session snapshot.
String resolveScreenLocation(
  GoRouter router,
  SessionConfiguration configuration,
  String screenId,
  Map<String, String> pathParameters,
) => resolveRouteLocation(
  router,
  configuration,
  configuration.routes.singleWhere((route) => route.screenId == screenId).routeId,
  pathParameters,
);
