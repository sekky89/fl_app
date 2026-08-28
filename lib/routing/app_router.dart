import 'dart:async';

import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/routing/business_screen_registry.dart';
import 'package:fl_app/routing/fixed_routes.dart';
import 'package:fl_app/routing/navigation_stack_policy.dart';
import 'package:fl_app/routing/scopes/workflow_scope_lifecycle.dart';
import 'package:fl_app/ui/devtools/large_list/pages/large_list_lab/large_list_lab_page.dart';
import 'package:fl_app/ui/outbox/pages/status/outbox_status_page.dart';
import 'package:fl_app/ui/devtools/validation/pages/validation_lab/validation_lab_page.dart';
import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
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
        for (final target in DebugNavigationTarget.values) _buildDebugRoute(target, session),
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
          routes: [for (final definition in session.configuration!.routes) buildRegisteredBusinessRoute(definition)],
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

GoRoute _buildDebugRoute(DebugNavigationTarget target, SessionState session) => GoRoute(
  name: target.name,
  path: target.location,
  builder: (context, state) => switch (target) {
    DebugNavigationTarget.validationLab => const ValidationLabPage(),
    DebugNavigationTarget.outboxLab => OutboxStatusPage(userId: session.configuration!.currentUser.userId),
    DebugNavigationTarget.largeListLab => const LargeListLabPage(),
  },
);

class _BusinessFlowHost extends ConsumerStatefulWidget {
  const _BusinessFlowHost({required this.flowInstanceId, required this.child, super.key});

  final FlowInstanceId flowInstanceId;
  final Widget child;

  @override
  ConsumerState<_BusinessFlowHost> createState() => _BusinessFlowHostState();
}

class _BusinessFlowHostState extends ConsumerState<_BusinessFlowHost> {
  late final WorkflowScopeLifecycleObserver _lifecycleObserver;

  @override
  void initState() {
    super.initState();
    _lifecycleObserver = ref.read(workflowScopeLifecycleObserverProvider);
  }

  @override
  void dispose() {
    final flowInstanceId = widget.flowInstanceId;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _lifecycleObserver.didDispose(FlowScopeDisposed(flowInstanceId));
    });
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return buildRegisteredBusinessFlowHost(flowInstanceId: widget.flowInstanceId, child: widget.child);
  }
}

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
