import 'package:fl_app/domain/session/business_screen_id.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/routing/app_router.dart';
import 'package:fl_app/routing/business_screen_registry.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../support/fixture_session_repository.dart';

void main() {
  test('business screen registry is the complete supported screen source', () {
    expect(businessScreenRegistry.keys.toSet(), BusinessScreenIds.all);
  });

  test('resolves a validated route definition instead of a hard-coded path', () {
    final routes = [
      const RouteDefinition(
        routeId: 'fixture-root',
        screenId: 'receiving_partner',
        path: '/custom/:workflowId/start',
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
      resolveRouteLocation(router, configuration, 'fixture-root', {'workflowId': 'receiving'}),
      '/custom/receiving/start',
    );
  });

  test('delegates path encoding and missing-parameter validation to go_router', () {
    final configuration = _configurationWithRoute(
      const RouteDefinition(
        routeId: 'fixture-root',
        screenId: 'receiving_partner',
        path: '/custom/:workflowId/start',
        presentation: RoutePresentation.page,
        scope: RouteScope.businessFlow,
      ),
    );
    final router = _routerFor(configuration);
    addTearDown(router.dispose);
    expect(
      resolveRouteLocation(router, configuration, 'fixture-root', {'workflowId': 'receiving flow'}),
      '/custom/receiving%20flow/start',
    );
    expect(
      () => resolveRouteLocation(router, configuration, 'fixture-root', const {}),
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
        'fixture-root',
        const {},
        queryParameters: {'filter': 'open items', 'cursor': 'a/b'},
      ),
      '/receiving?filter=open+items&cursor=a%2Fb',
    );
  });

  test('matches complete parameter names when one token prefixes another', () {
    final configuration = _configurationWithRoute(
      const RouteDefinition(
        routeId: 'prefix-route',
        screenId: 'receiving_partner',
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
