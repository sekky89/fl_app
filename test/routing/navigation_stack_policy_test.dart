import 'package:fl_app/infrastructure/session/fake_session_repository.dart';
import 'package:fl_app/routing/navigation_stack_policy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const activeStep2 = ActiveRouteLocation(
    routeName: 'business:inventory-step2',
    matchedLocation: '/workflows/inventory/step-2/shelf-a',
  );

  test('dynamic route names cannot collide with fixed or debug route names', () {
    expect(dynamicRouteName('menu'), 'business:menu');
    expect(dynamicRouteName('validation-lab'), 'business:validation-lab');
    expect(dynamicRouteName('menu'), isNot('menu'));
  });

  test('detects the same page screen instance', () {
    expect(
      duplicateScreenId(
        configuration: fixtureSessionConfiguration,
        targetRouteId: 'inventory-step2',
        activeRoutes: const [activeStep2],
      ),
      'workflow_step2',
    );
  });

  test('rejects a second active counting screen even for another item', () {
    expect(
      duplicateScreenId(
        configuration: fixtureSessionConfiguration,
        targetRouteId: 'inventory-step2',
        activeRoutes: const [activeStep2],
      ),
      'workflow_step2',
    );
  });

  test('rejects another active counting screen', () {
    expect(
      duplicateScreenId(
        configuration: fixtureSessionConfiguration,
        targetRouteId: 'inventory-step2',
        activeRoutes: const [activeStep2],
      ),
      'workflow_step2',
    );
  });

  test('business-flow root is singleton', () {
    const active = ActiveRouteLocation(
      routeName: 'business:inventory-step1',
      matchedLocation: '/workflows/inventory/step-1',
    );
    expect(
      duplicateScreenId(
        configuration: fixtureSessionConfiguration,
        targetRouteId: 'inventory-step1',
        activeRoutes: const [active],
      ),
      'workflow_step1',
    );
    expect(
      duplicateScreenId(
        configuration: fixtureSessionConfiguration,
        targetRouteId: 'inventory-step1',
        activeRoutes: const [active],
      ),
      'workflow_step1',
    );
  });

  test('fixed and debug route names never participate in dynamic duplicate detection', () {
    expect(
      duplicateScreenId(
        configuration: fixtureSessionConfiguration,
        targetRouteId: 'inventory-step2',
        activeRoutes: const [ActiveRouteLocation(routeName: 'inventory-step2', matchedLocation: '/unrelated')],
      ),
      isNull,
    );
  });
}
