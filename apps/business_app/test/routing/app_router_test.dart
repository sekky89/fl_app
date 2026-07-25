import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/routing/app_router.dart';
import 'package:fl_app/routing/business_screen_registry.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('business screen registry is the complete supported screen source', () {
    expect(registeredBusinessScreenIds, {'workflow_step1', 'workflow_step2', 'inventory_review'});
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

    expect(
      resolveRouteLocation(configuration, 'inventory-step1', {'workflowId': 'inventory', 'flowInstanceId': 'flow-1'}),
      '/custom/inventory/flow-1/start',
    );
  });

  test('encodes path values and rejects a missing required path parameter', () {
    expect(
      resolveRouteLocation(fixtureSessionConfiguration, 'inventory-step1', {
        'workflowId': 'inventory count',
        'flowInstanceId': 'flow/1',
      }),
      '/workflows/inventory%20count/flow%2F1/step-1',
    );
    expect(
      () => resolveRouteLocation(fixtureSessionConfiguration, 'inventory-step1', {'workflowId': 'inventory'}),
      throwsStateError,
    );
  });

  test('encodes query parameters while preserving the resolved path', () {
    expect(
      resolveRouteLocation(
        fixtureSessionConfiguration,
        'inventory-step1',
        {'workflowId': 'inventory', 'flowInstanceId': 'flow-1'},
        queryParameters: {'filter': 'open items', 'cursor': 'a/b'},
      ),
      '/workflows/inventory/flow-1/step-1?filter=open+items&cursor=a%2Fb',
    );
  });

  test('rejects an unknown route identity before navigation', () {
    expect(() => resolveRouteLocation(fixtureSessionConfiguration, 'unknown-route', const {}), throwsStateError);
  });
}
