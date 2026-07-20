import 'dart:async';

import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/app/logging/app_logging.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/routing/fixed_routes.dart';
import 'package:fl_app/routing/navigation_stack_policy.dart';
import 'package:fl_app/ui/inventory/inventory_review_screen.dart';
import 'package:fl_app/ui/inventory/inventory_step1_screen.dart';
import 'package:fl_app/ui/inventory/inventory_step2_screen.dart';
import 'package:fl_app/ui/large_list_lab/large_list_lab_screen.dart';
import 'package:fl_app/ui/outbox/outbox_status_screen.dart';
import 'package:fl_app/ui/validation_lab/validation_lab_screen.dart';
import 'package:fl_app/routing/scopes/business_flow_view_model.dart';
import 'package:fl_app/routing/scopes/workflow_page_view_model.dart';
import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final navigatorObservers = ref.watch(navigatorObserversProvider);
  final routingConfig = ValueNotifier<RoutingConfig>(_routingConfigFor(ref.read(sessionControllerProvider)));
  late final GoRouter router;
  router = GoRouter.routingConfig(
    routingConfig: routingConfig,
    initialLocation: const SplashRoute().location,
    observers: navigatorObservers,
    errorBuilder: (context, state) => Scaffold(body: Center(child: Text(state.error.toString()))),
  );
  ref.listen(sessionControllerProvider, (previous, next) {
    final sessionChanged = previous?.status != next.status || previous?.sessionId != next.sessionId;
    routingConfig.value = _routingConfigFor(next);
    if (sessionChanged) {
      final destination = _fixedLocationFor(next);
      // ValueNotifier updates synchronously, while GoRouter applies a new
      // RoutingConfig through its own notification cycle. Defer navigation so
      // the previous graph's redirect cannot send the new destination back to
      // the old session route.
      scheduleMicrotask(() {
        if (_fixedLocationFor(ref.read(sessionControllerProvider)) == destination) router.go(destination);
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
      if (kDebugMode && session.status == SessionStatus.ready)
        GoRoute(
          name: 'validation-lab',
          path: '/validation-lab',
          builder: (context, state) => const ValidationLabScreen(),
        ),
      if (kDebugMode && session.status == SessionStatus.ready)
        GoRoute(
          name: 'outbox-lab',
          path: '/outbox-lab',
          builder: (context, state) => OutboxStatusScreen(userId: session.configuration!.currentUser.userId),
        ),
      if (kDebugMode && session.status == SessionStatus.ready)
        GoRoute(
          name: 'large-list-lab',
          path: '/large-list-lab',
          builder: (context, state) => const LargeListLabScreen(),
        ),
      if (session.status == SessionStatus.ready)
        ShellRoute(
          builder: (context, state, child) {
            final rawFlowId = state.pathParameters['flowInstanceId'];
            if (rawFlowId == null || rawFlowId.isEmpty) return child;
            return _BusinessFlowHost(
              key: ValueKey<String>(rawFlowId),
              flowInstanceId: FlowInstanceId(rawFlowId),
              child: child,
            );
          },
          routes: [for (final definition in session.configuration!.routes) _buildRegisteredRoute(definition)],
        ),
    ],
    redirect: (context, state) {
      final requiredFixedLocation = _fixedLocationFor(session);
      if (session.status != SessionStatus.ready) {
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
  const SplashRoute().location,
  const LoginRoute().location,
  const SessionLoadingRoute().location,
  const ConfigurationErrorRoute().location,
  const MenuRoute().location,
};

String _fixedLocationFor(SessionState session) => switch (session.status) {
  SessionStatus.splash => const SplashRoute().location,
  SessionStatus.unauthenticated => const LoginRoute().location,
  SessionStatus.loading => const SessionLoadingRoute().location,
  SessionStatus.ready => const MenuRoute().location,
  SessionStatus.configurationError => const ConfigurationErrorRoute().location,
};

GoRoute _buildRegisteredRoute(RouteDefinition definition) {
  return switch (definition.screenId) {
    'workflow_step1' => GoRoute(
      path: definition.path,
      name: dynamicRouteName(definition.routeId),
      builder: (context, state) {
        final flowInstanceId = FlowInstanceId(state.pathParameters['flowInstanceId']!);
        return _PageScopeHost(
          pageInstanceId: PageInstanceId(flowInstanceId: flowInstanceId, value: 'shelf-list'),
          child: InventoryStep1Screen(workflowId: state.pathParameters['workflowId']!, flowInstanceId: flowInstanceId),
        );
      },
    ),
    'workflow_step2' => GoRoute(
      path: definition.path,
      name: dynamicRouteName(definition.routeId),
      builder: (context, state) {
        final flowInstanceId = FlowInstanceId(state.pathParameters['flowInstanceId']!);
        return _PageScopeHost(
          pageInstanceId: PageInstanceId(
            flowInstanceId: flowInstanceId,
            value: 'count-${state.pathParameters['step1ItemId']!}',
          ),
          child: InventoryStep2Screen(
            workflowId: state.pathParameters['workflowId']!,
            flowInstanceId: flowInstanceId,
            step1ItemId: state.pathParameters['step1ItemId']!,
          ),
        );
      },
    ),
    'inventory_review' => GoRoute(
      path: definition.path,
      name: dynamicRouteName(definition.routeId),
      builder: (context, state) {
        final flowInstanceId = FlowInstanceId(state.pathParameters['flowInstanceId']!);
        return _PageScopeHost(
          pageInstanceId: PageInstanceId(flowInstanceId: flowInstanceId, value: 'review'),
          child: InventoryReviewScreen(flowInstanceId: flowInstanceId),
        );
      },
    ),
    _ => throw StateError('Unsupported validated screen: ${definition.screenId}'),
  };
}

class _BusinessFlowHost extends ConsumerStatefulWidget {
  const _BusinessFlowHost({required this.flowInstanceId, required this.child, super.key});

  final FlowInstanceId flowInstanceId;
  final Widget child;

  @override
  ConsumerState<_BusinessFlowHost> createState() => _BusinessFlowHostState();
}

class _BusinessFlowHostState extends ConsumerState<_BusinessFlowHost> {
  @override
  Widget build(BuildContext context) {
    ref.watch(businessFlowViewModelProvider(widget.flowInstanceId));
    return widget.child;
  }
}

class _PageScopeHost extends ConsumerStatefulWidget {
  const _PageScopeHost({required this.pageInstanceId, required this.child});

  final PageInstanceId pageInstanceId;
  final Widget child;

  @override
  ConsumerState<_PageScopeHost> createState() => _PageScopeHostState();
}

class _PageScopeHostState extends ConsumerState<_PageScopeHost> {
  @override
  Widget build(BuildContext context) {
    ref.watch(workflowPageViewModelProvider(widget.pageInstanceId));
    return widget.child;
  }
}

String resolveRouteLocation(
  SessionConfiguration configuration,
  String routeId,
  Map<String, String> pathParameters, {
  Map<String, String> queryParameters = const {},
}) {
  final matchingRoutes = configuration.routes.where((route) => route.routeId == routeId).toList(growable: false);
  if (matchingRoutes.length != 1) throw StateError('Route ID is not registered exactly once: $routeId');
  final definition = matchingRoutes.single;
  var location = definition.path;
  for (final entry in pathParameters.entries) {
    location = location.replaceAll(':${entry.key}', Uri.encodeComponent(entry.value));
  }
  if (location.contains(':')) throw StateError('Missing path parameter for $routeId');
  if (queryParameters.isEmpty) return location;
  return Uri(path: location, queryParameters: queryParameters).toString();
}

String resolveScreenLocation(SessionConfiguration configuration, String screenId, Map<String, String> pathParameters) =>
    resolveRouteLocation(
      configuration,
      configuration.routes.singleWhere((route) => route.screenId == screenId).routeId,
      pathParameters,
    );
