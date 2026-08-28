import 'dart:async';

import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/composition/outbox/outbox_composition_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/outbox/outbox_session_sync_service.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/domain/session/session_repository.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('logout invalidates an in-flight login completion', () async {
    final repository = _CompletingSessionRepository();
    final container = ProviderContainer(overrides: [sessionRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);

    final controller = container.read(sessionControllerProvider.notifier);
    final login = controller.login();
    expect(container.read(sessionControllerProvider).status, SessionStatus.loading);

    await controller.logout();
    repository.configuration.complete(fixtureSessionConfiguration);
    await login;

    expect(container.read(sessionControllerProvider).status, SessionStatus.unauthenticated);
  });

  test('authentication expiry invalidates an in-flight login completion', () async {
    final repository = _CompletingSessionRepository();
    final container = ProviderContainer(overrides: [sessionRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);

    final controller = container.read(sessionControllerProvider.notifier);
    final login = controller.login();
    await controller.authenticationExpired();
    repository.configuration.complete(fixtureSessionConfiguration);
    await login;

    expect(container.read(sessionControllerProvider).status, SessionStatus.unauthenticated);
  });

  test('login captures an immutable configuration snapshot', () async {
    final workflows = <WorkflowDefinition>[...fixtureSessionConfiguration.workflows];
    final routes = <RouteDefinition>[...fixtureSessionConfiguration.routes];
    final actions = <WorkflowActionDefinition>[...workflows.single.actions];
    workflows[0] = WorkflowDefinition(
      workflowId: workflows.single.workflowId,
      menuOrder: workflows.single.menuOrder,
      menuLabel: workflows.single.menuLabel,
      iconKey: workflows.single.iconKey,
      rootRouteId: workflows.single.rootRouteId,
      step1: workflows.single.step1,
      step2: workflows.single.step2,
      actions: actions,
    );
    final configuration = SessionConfiguration(
      schemaVersion: 1,
      configurationVersion: 'mutable-fixture',
      currentUser: fixtureSessionConfiguration.currentUser,
      workflows: workflows,
      routes: routes,
    );
    final container = ProviderContainer(
      overrides: [
        sessionRepositoryProvider.overrideWithValue(
          FakeSessionRepository(delay: Duration.zero, configuration: configuration),
        ),
      ],
    );
    addTearDown(container.dispose);

    await container.read(sessionControllerProvider.notifier).login();
    final snapshot = container.read(sessionControllerProvider).configuration!;
    workflows.clear();
    routes.clear();
    actions.clear();

    expect(snapshot.workflows, hasLength(1));
    expect(snapshot.routes, hasLength(3));
    expect(snapshot.workflows.single.actions, hasLength(1));
    expect(() => snapshot.routes.clear(), throwsUnsupportedError);
    expect(() => snapshot.workflows.single.actions.clear(), throwsUnsupportedError);
  });

  test('login session is keyed and invokes app cleanup before logout', () async {
    final terminatedUsers = <String>[];
    final container = ProviderContainer(
      overrides: [
        sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
        sessionTerminationProvider.overrideWithValue((sessionId, userId) async => terminatedUsers.add(userId)),
      ],
    );
    addTearDown(container.dispose);

    final controller = container.read(sessionControllerProvider.notifier);
    await controller.login();
    final ready = container.read(sessionControllerProvider);
    final sessionId = ready.sessionId!;
    expect(sessionId.value, isNotEmpty);
    expect(container.read(loginSessionConfigurationProvider(sessionId)).currentUser.userId, 'fixture-user');

    await controller.logout();
    await container.pump();

    expect(terminatedUsers, ['fixture-user']);
    expect(container.read(sessionControllerProvider).status, SessionStatus.unauthenticated);
    expect(() => container.read(loginSessionConfigurationProvider(sessionId)), throwsA(anything));
  });

  test('logout waits for the login-session outbox resource before allowing a new session', () async {
    final disposeCompleter = Completer<void>();
    final service = _DelayedDisposeOutboxService(disposeCompleter.future);
    final container = ProviderContainer(
      overrides: [
        sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
        outboxSessionSyncDisposerProvider.overrideWithValue((id) async => service.dispose()),
      ],
    );
    addTearDown(container.dispose);

    final controller = container.read(sessionControllerProvider.notifier);
    await controller.login();
    final logout = controller.logout();

    await Future<void>.delayed(Duration.zero);
    expect(container.read(sessionControllerProvider).status, SessionStatus.ready);
    expect(service.disposeCalls, 1);

    disposeCompleter.complete();
    await logout;

    expect(container.read(sessionControllerProvider).status, SessionStatus.unauthenticated);
  });
}

final class _DelayedDisposeOutboxService implements OutboxSessionSyncService {
  _DelayedDisposeOutboxService(this._disposeResult);

  final Future<void> _disposeResult;
  int disposeCalls = 0;

  @override
  Future<OutboxSessionSyncSummary> start() async => const OutboxSessionSyncSummary();

  @override
  Future<OutboxSessionSyncSummary> processDue() async => const OutboxSessionSyncSummary();

  @override
  Future<int> pendingCount() async => 0;

  @override
  Future<int> discardPending() async => 0;

  @override
  Future<void> dispose() {
    disposeCalls++;
    return _disposeResult;
  }
}

final class _CompletingSessionRepository implements SessionRepository {
  final configuration = Completer<SessionConfiguration>();

  @override
  Future<SessionConfiguration> loadConfiguration() => configuration.future;

  @override
  Future<List<Step1Item>> loadStep1Items(String workflowId) async => const [];

  @override
  Future<List<Step2Item>> loadStep2Items(String workflowId, String step1ItemId) async => const [];
}
