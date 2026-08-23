import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/domain/session/business_screen_id.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/routing/app_router.dart';
import 'package:fl_app/routing/business_screen_registry.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  test('business screen registry is the complete supported screen source', () {
    expect(businessScreenRegistry.keys.toSet(), BusinessScreenIds.values);
  });

  test('debug targets own unique route names and locations', () {
    expect(
      DebugNavigationTarget.values.map((target) => target.name).toSet(),
      hasLength(DebugNavigationTarget.values.length),
    );
    expect(
      DebugNavigationTarget.values.map((target) => target.location).toSet(),
      hasLength(DebugNavigationTarget.values.length),
    );
  });

  test('resolves a validated route definition instead of a hard-coded path', () {
    final routes = [
      const RouteDefinition(
        routeId: 'inventory-step1',
        screenId: 'workflow_step1',
        path: '/custom/:workflowId/:flowInstanceId/start',
        presentation: RoutePresentation.page,
        scope: RouteScope.businessFlow,
      ),
      fixtureSessionConfiguration.routes.last,
    ];
    final configuration = SessionConfiguration(
      schemaVersion: fixtureSessionConfiguration.schemaVersion,
      configurationVersion: fixtureSessionConfiguration.configurationVersion,
      currentUser: fixtureSessionConfiguration.currentUser,
      workflows: fixtureSessionConfiguration.workflows,
      routes: routes,
    );
    final router = _routerFor(configuration);
    addTearDown(router.dispose);

    expect(
      resolveRouteLocation(router, configuration, 'inventory-step1', {
        'workflowId': 'inventory',
        'flowInstanceId': 'flow-1',
      }),
      '/custom/inventory/flow-1/start',
    );
  });

  test('delegates path encoding and missing-parameter validation to go_router', () {
    final router = _routerFor(fixtureSessionConfiguration);
    addTearDown(router.dispose);
    expect(
      resolveRouteLocation(router, fixtureSessionConfiguration, 'inventory-step1', {
        'workflowId': 'inventory count',
        'flowInstanceId': 'flow/1',
      }),
      '/workflows/inventory%20count/flow%2F1/step-1',
    );
    expect(
      () => resolveRouteLocation(router, fixtureSessionConfiguration, 'inventory-step1', {'workflowId': 'inventory'}),
      throwsA(anyOf(isA<GoException>(), isA<AssertionError>())),
    );
  });

  test('encodes query parameters while preserving the resolved path', () {
    final router = _routerFor(fixtureSessionConfiguration);
    addTearDown(router.dispose);
    expect(
      resolveRouteLocation(
        router,
        fixtureSessionConfiguration,
        'inventory-step1',
        {'workflowId': 'inventory', 'flowInstanceId': 'flow-1'},
        queryParameters: {'filter': 'open items', 'cursor': 'a/b'},
      ),
      '/workflows/inventory/flow-1/step-1?filter=open+items&cursor=a%2Fb',
    );
  });

  test('matches complete parameter names when one token prefixes another', () {
    final configuration = _configurationWithRoute(
      const RouteDefinition(
        routeId: 'prefix-route',
        screenId: 'workflow_step1',
        path: '/prefix/:id/:idLong',
        presentation: RoutePresentation.page,
        scope: RouteScope.page,
      ),
    );
    final router = _routerFor(configuration);
    addTearDown(router.dispose);

    expect(
      resolveRouteLocation(router, configuration, 'prefix-route', {'id': 'short', 'idLong': 'long/value'}),
      '/prefix/short/long%2Fvalue',
    );
  });

  test('rejects an unknown route identity before navigation', () {
    final router = _routerFor(fixtureSessionConfiguration);
    addTearDown(router.dispose);
    expect(
      () => resolveRouteLocation(router, fixtureSessionConfiguration, 'unknown-route', const {}),
      throwsStateError,
    );
  });
}

SessionConfiguration _configurationWithRoute(RouteDefinition route) => SessionConfiguration(
  schemaVersion: fixtureSessionConfiguration.schemaVersion,
  configurationVersion: fixtureSessionConfiguration.configurationVersion,
  currentUser: fixtureSessionConfiguration.currentUser,
  workflows: fixtureSessionConfiguration.workflows,
  routes: [route],
);

GoRouter _routerFor(SessionConfiguration configuration) =>
    GoRouter(routes: [for (final route in configuration.routes) buildRegisteredBusinessRoute(route)]);
