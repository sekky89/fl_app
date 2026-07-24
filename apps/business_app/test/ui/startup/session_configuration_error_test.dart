import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/providers/outbox_composition_providers.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/data/session/session_repository.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_outbox_repository_handle.dart';

void main() {
  testWidgets('invalid route configuration blocks menu and offers retry', (tester) async {
    final repository = _SequenceSessionRepository([_invalidConfiguration(), fixtureSessionConfiguration]);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          splashDelayProvider.overrideWithValue(Duration.zero),
          outboxRepositoryHandleProvider.overrideWithValue(createFakeOutboxRepositoryHandle()),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey<String>(LoginAutomationIds.submit.value)));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(LoginAutomationIds.error.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.menu.value), findsNothing);
    expect(find.bySemanticsIdentifier(LoginAutomationIds.configurationLogout.value), findsOneWidget);

    await tester.tap(find.byKey(ValueKey<String>(FeedbackAutomationIds.errorRetry.value)));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.menu.value), findsOneWidget);
    expect(repository.loadCount, 2);
  });

  testWidgets('configuration error logout returns to unauthenticated login', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(_SequenceSessionRepository([_invalidConfiguration()])),
          splashDelayProvider.overrideWithValue(Duration.zero),
          outboxRepositoryHandleProvider.overrideWithValue(createFakeOutboxRepositoryHandle()),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey<String>(LoginAutomationIds.submit.value)));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(LoginAutomationIds.configurationLogout.value));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(ScreenAutomationIds.login.value), findsOneWidget);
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
