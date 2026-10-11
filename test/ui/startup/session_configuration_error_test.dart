import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/domain/session/session_repository.dart';
import 'package:fl_app/infrastructure/session/fake_session_repository.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/business_app_test_harness.dart';

void main() {
  testWidgets('invalid route configuration blocks menu and offers retry', (tester) async {
    final repository = _SequenceSessionRepository([_invalidConfiguration(), fixtureSessionConfiguration]);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWith((ref, configuration) => repository),
          startupAuthenticationServiceProvider.overrideWith((ref, configuration) => FixtureAuthenticationService()),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey<String>(LoginSemanticIds.submit.value)));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(LoginSemanticIds.error.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.menu.value), findsNothing);
    expect(find.bySemanticsIdentifier(LoginSemanticIds.configurationLogout.value), findsOneWidget);

    await tester.tap(find.byKey(ValueKey<String>(FeedbackSemanticIds.errorRetry.value)));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.menu.value), findsOneWidget);
    expect(repository.loadCount, 2);
  });

  testWidgets('configuration error logout returns to unauthenticated login', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWith(
            (ref, configuration) => _SequenceSessionRepository([_invalidConfiguration()]),
          ),
          startupAuthenticationServiceProvider.overrideWith((ref, configuration) => FixtureAuthenticationService()),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey<String>(LoginSemanticIds.submit.value)));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(LoginSemanticIds.configurationLogout.value));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(ScreenSemanticIds.login.value), findsOneWidget);
  });

  testWidgets('failed logout from configuration error keeps the retry screen', (tester) async {
    tester.platformDispatcher.localesTestValue = const [Locale('ja', 'JP')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWith(
            (ref, configuration) => _SequenceSessionRepository([_invalidConfiguration()]),
          ),
          startupAuthenticationServiceProvider.overrideWith(
            (ref, configuration) => FixtureAuthenticationService(failSignOut: true),
          ),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey<String>(LoginSemanticIds.submit.value)));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsIdentifier(LoginSemanticIds.configurationLogout.value));
    await tester.pump();

    expect(find.bySemanticsIdentifier(LoginSemanticIds.error.value), findsOneWidget);
    expect(find.text('ログアウトできませんでした。もう一度お試しください。'), findsOneWidget);
  });
}

SessionConfiguration _invalidConfiguration() => const SessionConfiguration(
  schemaVersion: 1,
  configurationVersion: 'invalid',
  currentUser: CurrentUser(userId: 'user', displayName: 'User'),
  workflows: [],
  routes: [
    RouteDefinition(
      routeId: 'unknown',
      screenId: 'server_widget',
      path: '/unknown',
      presentation: RoutePresentation.page,
      scope: RouteScope.page,
    ),
  ],
);

final class _SequenceSessionRepository implements SessionRepository {
  _SequenceSessionRepository(this.configurations);

  final List<SessionConfiguration> configurations;
  int loadCount = 0;

  @override
  Future<SessionConfiguration> loadConfiguration() async => configurations[loadCount++];

  @override
  Future<List<Step1Item>> loadStep1Items(String workflowId) async => const [];

  @override
  Future<List<Step2Item>> loadStep2Items(String workflowId, String step1ItemId) async => const [];
}
