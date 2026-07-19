import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/core/logging/app_logging.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/ui/startup/startup_screen.dart';
import 'package:fl_app/ui/workflow/workflow_step1_screen.dart';
import 'package:fl_app/ui/workflow/workflow_step2_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final navigatorObservers = ref.watch(navigatorObserversProvider);
  final routingConfig = ValueNotifier<RoutingConfig>(_routingConfigFor(ref.read(sessionControllerProvider)));
  late final GoRouter router;
  router = GoRouter.routingConfig(
    routingConfig: routingConfig,
    initialLocation: '/',
    observers: navigatorObservers,
    errorBuilder: (context, state) => Scaffold(body: Center(child: Text(state.error.toString()))),
  );
  ref.listen(sessionControllerProvider, (previous, next) {
    if (previous?.status == SessionStatus.ready && next.status != SessionStatus.ready) {
      router.go('/');
    }
    routingConfig.value = _routingConfigFor(next);
  });
  ref.onDispose(() {
    router.dispose();
    routingConfig.dispose();
  });
  return router;
});

RoutingConfig _routingConfigFor(SessionState session) {
  return RoutingConfig(
    routes: <RouteBase>[
      GoRoute(path: '/', builder: (context, state) => const StartupScreen()),
      if (session.status == SessionStatus.ready)
        for (final definition in session.configuration!.routes) _buildRegisteredRoute(definition),
    ],
    redirect: (context, state) => session.status != SessionStatus.ready && state.uri.path != '/' ? '/' : null,
  );
}

GoRoute _buildRegisteredRoute(RouteDefinition definition) {
  return switch (definition.screenId) {
    'workflow_step1' => GoRoute(
      path: definition.path,
      name: definition.routeId,
      builder: (context, state) => WorkflowStep1Screen(workflowId: state.pathParameters['workflowId']!),
    ),
    'workflow_step2' => GoRoute(
      path: definition.path,
      name: definition.routeId,
      builder: (context, state) => WorkflowStep2Screen(
        workflowId: state.pathParameters['workflowId']!,
        step1ItemId: state.pathParameters['step1ItemId']!,
      ),
    ),
    _ => throw StateError('Unsupported validated screen: ${definition.screenId}'),
  };
}

String resolveRouteLocation(SessionConfiguration configuration, String routeId, Map<String, String> pathParameters) {
  final definition = configuration.routes.singleWhere((route) => route.routeId == routeId);
  var location = definition.path;
  for (final entry in pathParameters.entries) {
    location = location.replaceAll(':${entry.key}', Uri.encodeComponent(entry.value));
  }
  if (location.contains(':')) throw StateError('Missing path parameter for $routeId');
  return location;
}
