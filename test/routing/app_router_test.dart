import 'package:fl_app/app/config/app_config.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/session/business_screen_id.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/routing/app_router.dart';
import 'package:fl_app/routing/business_screen_registry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../support/fixture_session_repository.dart';

void main() {
  test('queued session navigation is discarded after router disposal', () async {
    await expectLater(
      Future<void>.sync(() async {
        var session = const SessionState.bootstrap();
        final container = ProviderContainer(overrides: [sessionViewProvider.overrideWith((ref) => session)])
          ..read(routerProvider);
        session = SessionState.unauthenticated(appConfig: _configuration);
        container
          ..invalidate(sessionViewProvider)
          ..read(sessionViewProvider)
          ..dispose();
        await Future<void>.delayed(Duration.zero);
      }),
      completes,
    );
  });

  test('session graph changes preserve the router instance', () async {
    var session = const SessionState.bootstrap();
    final container = ProviderContainer(overrides: [sessionViewProvider.overrideWith((ref) => session)]);
    addTearDown(container.dispose);
    final router = container.read(routerProvider);
    session = SessionState.ready(appConfig: _configuration, configuration: fixtureSessionConfiguration);
    container
      ..invalidate(sessionViewProvider)
      ..read(sessionViewProvider);
    await Future<void>.delayed(Duration.zero);
    expect(container.read(routerProvider), same(router));
    expect(resolveRouteLocation(router, fixtureSessionConfiguration, 'fixture-root', const {}), '/receiving');
  });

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

final _configuration = AppConfig(
  flavor: AppFlavor.dev,
  apiBaseUrl: Uri.parse('https://example.invalid'),
  auth0Domain: 'example.auth0.com',
  auth0ClientId: 'client',
);
