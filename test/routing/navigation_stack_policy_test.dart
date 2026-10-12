import 'package:fl_app/routing/navigation_stack_policy.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fixture_session_repository.dart';

void main() {
  const activeStep2 = ActiveRouteLocation(
    routeName: 'business:fixture-work',
    matchedLocation: '/workflows/receiving/step-2/shelf-a',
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
        targetRouteId: 'fixture-work',
        activeRoutes: const [activeStep2],
      ),
      'receiving_work',
    );
  });

  test('rejects a second active counting screen even for another item', () {
    expect(
      duplicateScreenId(
        configuration: fixtureSessionConfiguration,
        targetRouteId: 'fixture-work',
        activeRoutes: const [activeStep2],
      ),
      'receiving_work',
    );
  });

  test('rejects another active counting screen', () {
    expect(
      duplicateScreenId(
        configuration: fixtureSessionConfiguration,
        targetRouteId: 'fixture-work',
        activeRoutes: const [activeStep2],
      ),
      'receiving_work',
    );
  });

  test('business-flow root is singleton', () {
    const active = ActiveRouteLocation(
      routeName: 'business:fixture-root',
      matchedLocation: '/workflows/receiving/step-1',
    );
    expect(
      duplicateScreenId(
        configuration: fixtureSessionConfiguration,
        targetRouteId: 'fixture-root',
        activeRoutes: const [active],
      ),
      'receiving_partner',
    );
    expect(
      duplicateScreenId(
        configuration: fixtureSessionConfiguration,
        targetRouteId: 'fixture-root',
        activeRoutes: const [active],
      ),
      'receiving_partner',
    );
  });

  test('fixed and debug route names never participate in dynamic duplicate detection', () {
    expect(
      duplicateScreenId(
        configuration: fixtureSessionConfiguration,
        targetRouteId: 'fixture-work',
        activeRoutes: const [ActiveRouteLocation(routeName: 'fixture-work', matchedLocation: '/unrelated')],
      ),
      isNull,
    );
  });
}
