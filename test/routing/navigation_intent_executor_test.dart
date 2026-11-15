import 'dart:async';

import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/routing/navigation_stack_policy.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../support/fixture_session_repository.dart';

void main() {
  testWidgets('invalid input for a registered destination keeps the parent and stack', (tester) async {
    final logger = _RecordingLogger();
    final consumed = <UiEffectId>[];
    final router = GoRouter(
      initialLocation: '/receiving',
      routes: [
        GoRoute(
          path: '/receiving',
          name: dynamicRouteName('fixture-root'),
          builder: (context, state) => NavigationIntentExecutor(
            configuration: fixtureSessionConfiguration,
            intent: OpenRouteNavigationIntent(
              id: const UiEffectId('invalid-child'),
              routeId: 'fixture-work',
              queryParameters: const [
                RouteParameter(name: 'partnerId', value: '7'),
                RouteParameter(name: 'candidateId', value: '-1'),
              ],
            ),
            onConsumed: consumed.add,
            logger: logger,
            child: const Text('parent'),
          ),
          routes: [
            GoRoute(path: 'items/work', name: dynamicRouteName('fixture-work'), builder: (_, _) => const Text('child')),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
    expect(find.text('parent'), findsOneWidget);
    expect(find.text('child'), findsNothing);
    expect(router.canPop(), isFalse);
    expect(logger.errors, [AppLogEvent.navigationIntentRejected]);
    expect(consumed, [const UiEffectId('invalid-child')]);
  });

  testWidgets('child return notifies only the originating mounted screen once', (tester) async {
    var returned = 0;
    final router = GoRouter(
      initialLocation: '/receiving',
      routes: [
        GoRoute(
          path: '/receiving',
          name: dynamicRouteName('fixture-root'),
          builder: (context, state) => NavigationIntentExecutor(
            configuration: fixtureSessionConfiguration,
            intent: OpenRouteNavigationIntent(
              id: const UiEffectId('open-child'),
              routeId: 'fixture-item',
              queryParameters: const [RouteParameter(name: 'partnerId', value: '7')],
            ),
            onConsumed: (_) {},
            onChildReturned: () => returned++,
            logger: _RecordingLogger(),
            child: const Text('parent'),
          ),
          routes: [
            GoRoute(path: 'items', name: dynamicRouteName('fixture-item'), builder: (_, _) => const Text('child')),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
    expect(find.text('child'), findsOneWidget);
    expect(returned, 0);
    router.pop();
    await tester.pumpAndSettle();
    expect(find.text('parent'), findsOneWidget);
    expect(returned, 1);
    await tester.pump();
    expect(returned, 1);
  });

  testWidgets('invalid route intent is logged, consumed, and keeps the current screen', (tester) async {
    final logger = _RecordingLogger();
    final consumed = <UiEffectId>[];
    await tester.pumpWidget(
      MaterialApp(
        home: NavigationIntentExecutor(
          configuration: fixtureSessionConfiguration,
          intent: OpenRouteNavigationIntent(id: const UiEffectId('unknown-route-effect'), routeId: 'unknown-route'),
          onConsumed: consumed.add,
          logger: logger,
          child: const Text('current screen'),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('current screen'), findsOneWidget);
    expect(logger.errors, [AppLogEvent.navigationIntentRejected]);
    expect(consumed, [const UiEffectId('unknown-route-effect')]);
  });

  testWidgets('duplicate screen intent is consumed without pushing another route', (tester) async {
    final logger = _RecordingLogger();
    final consumed = <UiEffectId>[];
    late final GoRouter router;
    router = GoRouter(
      initialLocation: '/workflows/receiving/step-2/shelf-a',
      routes: [
        GoRoute(
          path: '/workflows/:workflowId/step-2/:step1ItemId',
          name: dynamicRouteName('fixture-work'),
          builder: (context, state) => const Text('step 2'),
        ),
        GoRoute(
          path: '/review',
          name: dynamicRouteName('fixture-review'),
          builder: (context, state) => NavigationIntentExecutor(
            configuration: fixtureSessionConfiguration,
            intent: OpenRouteNavigationIntent(
              id: const UiEffectId('duplicate-effect'),
              routeId: 'fixture-work',
              pathParameters: const [
                RouteParameter(name: 'workflowId', value: 'receiving'),
                RouteParameter(name: 'step1ItemId', value: 'shelf-a'),
              ],
            ),
            onConsumed: consumed.add,
            logger: logger,
            child: const Text('review'),
          ),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    unawaited(router.push('/review'));
    await tester.pumpAndSettle();

    expect(router.routerDelegate.currentConfiguration.last.matchedLocation, '/review');
    expect(find.text('review'), findsOneWidget);
    expect(logger.warnings, [AppLogEvent.navigationDuplicateScreenIgnored]);
    expect(consumed, [const UiEffectId('duplicate-effect')]);
  });

  testWidgets('back intent is consumed before its listener route is unmounted', (tester) async {
    final consumed = <UiEffectId>[];
    late final GoRouter router;
    router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (context, state) => const Text('root')),
        GoRoute(
          path: '/review',
          builder: (context, state) => NavigationIntentExecutor(
            configuration: fixtureSessionConfiguration,
            intent: const BackNavigationIntent(id: UiEffectId('back-effect')),
            onConsumed: consumed.add,
            logger: _RecordingLogger(),
            child: const Text('review'),
          ),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    unawaited(router.push('/review'));
    await tester.pumpAndSettle();

    expect(find.text('root'), findsOneWidget);
    expect(consumed, [const UiEffectId('back-effect')]);
  });

  testWidgets('rejected back intent reports failure while keeping the current screen', (tester) async {
    final results = <bool>[];
    final logger = _RecordingLogger();
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => NavigationIntentExecutor(
            configuration: fixtureSessionConfiguration,
            intent: const BackNavigationIntent(id: UiEffectId('rejected-back-effect')),
            onConsumed: (_) {},
            onBackResult: results.add,
            logger: logger,
            child: const Text('root'),
          ),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pump();

    expect(find.text('root'), findsOneWidget);
    expect(results, [false]);
    expect(logger.warnings, [AppLogEvent.navigationBackRejected]);
  });
}

final class _RecordingLogger implements AppLogger {
  final List<AppLogEvent> errors = [];
  final List<AppLogEvent> warnings = [];

  @override
  void debug(AppLogEvent event, {AppLogContext? context}) {}

  @override
  void info(AppLogEvent event, {AppLogContext? context}) {}

  @override
  void warning(AppLogEvent event, {AppLogContext? context}) => warnings.add(event);

  @override
  void error(AppLogEvent event, Object error, StackTrace stackTrace, {AppLogContext? context}) => errors.add(event);
}
