import 'dart:async';

import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/infrastructure/session/fake_session_repository.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/domain/session/session_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('logout invalidates an in-flight session load', () async {
    final repository = _CompletingSessionRepository();
    final container = _container(repository);
    addTearDown(container.dispose);

    final controller = container.read(sessionControllerProvider.notifier);
    final loading = controller.bootstrap();
    await repository.started.future;
    expect(container.read(sessionControllerProvider), isA<SessionLoading>());

    await controller.logout();
    repository.configuration.complete(fixtureSessionConfiguration);
    await loading;

    expect(container.read(sessionControllerProvider), isA<SessionUnauthenticated>());
  });

  test('authentication expiry invalidates an in-flight session load', () async {
    final repository = _CompletingSessionRepository();
    final container = _container(repository);
    addTearDown(container.dispose);

    final controller = container.read(sessionControllerProvider.notifier);
    final loading = controller.bootstrap();
    await repository.started.future;
    await controller.authenticationExpired();
    repository.configuration.complete(fixtureSessionConfiguration);
    await loading;

    expect(container.read(sessionControllerProvider), isA<SessionUnauthenticated>());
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
    final container = _container(FakeSessionRepository(delay: Duration.zero, configuration: configuration));
    addTearDown(container.dispose);

    await container.read(sessionControllerProvider.notifier).bootstrap();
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
    final container = _container(
      const FakeSessionRepository(delay: Duration.zero),
      termination: (userId) async => terminatedUsers.add(userId),
    );
    addTearDown(container.dispose);

    final controller = container.read(sessionControllerProvider.notifier);
    await controller.bootstrap();
    final ready = container.read(sessionControllerProvider);
    final sessionId = ready.sessionId!;
    expect(sessionId.value, isNotEmpty);
    expect(container.read(loginSessionConfigurationProvider(sessionId)).currentUser.userId, 'fixture-user');

    await controller.logout();
    await container.pump();

    expect(terminatedUsers, ['fixture-user']);
    expect(container.read(sessionControllerProvider), isA<SessionUnauthenticated>());
    expect(() => container.read(loginSessionConfigurationProvider(sessionId)), throwsA(anything));
  });

  test('repository failure is not reported as invalid route configuration', () async {
    final container = _container(_FailingSessionRepository());
    addTearDown(container.dispose);

    await container.read(sessionControllerProvider.notifier).bootstrap();

    expect(
      container.read(sessionControllerProvider),
      isA<SessionLoadError>().having((state) => state.kind, 'kind', SessionLoadFailureKind.unavailable),
    );
  });
}

ProviderContainer _container(SessionRepository repository, {SessionTermination? termination}) => ProviderContainer(
  overrides: [
    splashDelayProvider.overrideWithValue(Duration.zero),
    startupAuthenticationServiceProvider.overrideWithValue(const _RestoredAuthenticationService()),
    sessionRepositoryProvider.overrideWithValue(repository),
    if (termination != null) sessionTerminationProvider.overrideWithValue(termination),
  ],
);

final class _RestoredAuthenticationService implements AuthenticationService {
  const _RestoredAuthenticationService();

  @override
  Future<AuthenticationState> restore() async =>
      const AuthenticationSignedIn(AuthenticatedUser(userId: 'fixture-user', displayName: 'Fixture User'));

  @override
  Future<AuthenticationSignedIn> signIn() async => throw StateError('signIn should not be called');

  @override
  Future<void> signOut() async {}

  @override
  Future<String?> accessToken() async => null;
}

final class _CompletingSessionRepository implements SessionRepository {
  final started = Completer<void>();
  final configuration = Completer<SessionConfiguration>();

  @override
  Future<SessionConfiguration> loadConfiguration() {
    started.complete();
    return configuration.future;
  }

  @override
  Future<List<Step1Item>> loadStep1Items(String workflowId) async => const [];

  @override
  Future<List<Step2Item>> loadStep2Items(String workflowId, String step1ItemId) async => const [];
}

final class _FailingSessionRepository implements SessionRepository {
  @override
  Future<SessionConfiguration> loadConfiguration() async => throw StateError('offline');

  @override
  Future<List<Step1Item>> loadStep1Items(String workflowId) async => const [];

  @override
  Future<List<Step2Item>> loadStep2Items(String workflowId, String step1ItemId) async => const [];
}
