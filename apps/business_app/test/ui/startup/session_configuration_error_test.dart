import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/data/session/session_repository.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('invalid route configuration blocks menu and offers retry', (tester) async {
    final repository = _SequenceSessionRepository([_invalidConfiguration(), fixtureSessionConfiguration]);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          splashDelayProvider.overrideWithValue(Duration.zero),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('login.submit')));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier('session.configuration_error'), findsOneWidget);
    expect(find.bySemanticsIdentifier('screen.menu'), findsNothing);
    expect(find.bySemanticsIdentifier('session.configuration_error.logout'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey<String>('session.configuration_error.action')));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier('screen.menu'), findsOneWidget);
    expect(repository.loadCount, 2);
  });

  testWidgets('configuration error logout returns to unauthenticated login', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(_SequenceSessionRepository([_invalidConfiguration()])),
          splashDelayProvider.overrideWithValue(Duration.zero),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('login.submit')));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier('session.configuration_error.logout'));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier('screen.login'), findsOneWidget);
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
