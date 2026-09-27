import 'package:fl_app/infrastructure/session/fake_session_repository.dart';
import 'package:fl_app/routing/navigation_stack_policy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const activeStep2 = ActiveRouteLocation(
    routeName: 'business:inventory-step2',
    matchedLocation: '/workflows/inventory/flow-1/step-2/shelf-a',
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
        targetPathParameters: const {'workflowId': 'inventory', 'flowInstanceId': 'flow-1', 'step1ItemId': 'shelf-a'},
        activeRoutes: const [activeStep2],
      ),
      'workflow_step2',
    );
  });

  test('allows the same page screen for another item', () {
    expect(
      duplicateScreenId(
        configuration: fixtureSessionConfiguration,
        targetRouteId: 'inventory-step2',
        targetPathParameters: const {'workflowId': 'inventory', 'flowInstanceId': 'flow-1', 'step1ItemId': 'shelf-b'},
        activeRoutes: const [activeStep2],
      ),
      isNull,
    );
  });

  test('allows the same page screen for another flow instance', () {
    expect(
      duplicateScreenId(
        configuration: fixtureSessionConfiguration,
        targetRouteId: 'inventory-step2',
        targetPathParameters: const {'workflowId': 'inventory', 'flowInstanceId': 'flow-2', 'step1ItemId': 'shelf-a'},
        activeRoutes: const [activeStep2],
      ),
      isNull,
    );
  });

  test('business-flow root is singleton only within the same flow instance', () {
    const active = ActiveRouteLocation(
      routeName: 'business:inventory-step1',
      matchedLocation: '/workflows/inventory/flow-1/step-1',
    );
    expect(
      duplicateScreenId(
        configuration: fixtureSessionConfiguration,
        targetRouteId: 'inventory-step1',
        targetPathParameters: const {'workflowId': 'inventory', 'flowInstanceId': 'flow-1'},
        activeRoutes: const [active],
      ),
      'workflow_step1',
    );
    expect(
      duplicateScreenId(
        configuration: fixtureSessionConfiguration,
        targetRouteId: 'inventory-step1',
        targetPathParameters: const {'workflowId': 'inventory', 'flowInstanceId': 'flow-2'},
        activeRoutes: const [active],
      ),
      isNull,
    );
  });

  test('fixed and debug route names never participate in dynamic duplicate detection', () {
    expect(
      duplicateScreenId(
        configuration: fixtureSessionConfiguration,
        targetRouteId: 'inventory-step2',
        targetPathParameters: const {'workflowId': 'inventory', 'flowInstanceId': 'flow-1', 'step1ItemId': 'shelf-a'},
        activeRoutes: const [ActiveRouteLocation(routeName: 'inventory-step2', matchedLocation: '/unrelated')],
      ),
      isNull,
    );
  });
}
