import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fl_app/app/composition/api/api_client_factory_provider.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/domain/session/session_repository.dart';
import 'package:fl_app/infrastructure/session/fake_session_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('backend 401 tears down the login session through the common API factory', () async {
    final container = _container(const FakeSessionRepository(delay: Duration.zero));
    addTearDown(container.dispose);
    await container.read(bootstrapStoreProvider.notifier).bootstrap();
    final configuration = container.read(sessionViewProvider).appConfig!;
    final client = container.read(apiClientFactoryProvider(configuration)).create(configuration.apiBaseUrl.toString());
    addTearDown(() => client.close(force: true));
    client.dio.httpClientAdapter = const _StatusAdapter(401);

    await expectLater(client.dio.get<Object>('/private'), throwsA(isA<DioException>()));

    expect(container.read(sessionViewProvider), isA<SessionUnauthenticated>());
    expect(() => container.read(loginSessionConfigurationProvider), throwsA(anything));
  });

  test('backend 403 does not end the login session', () async {
    final container = _container(const FakeSessionRepository(delay: Duration.zero));
    addTearDown(container.dispose);
    await container.read(bootstrapStoreProvider.notifier).bootstrap();
    await container.read(loginSessionStoreProvider.future);
    final configuration = container.read(sessionViewProvider).appConfig!;
    final client = container.read(apiClientFactoryProvider(configuration)).create(configuration.apiBaseUrl.toString());
    addTearDown(() => client.close(force: true));
    client.dio.httpClientAdapter = const _StatusAdapter(403);

    await expectLater(client.dio.get<Object>('/private'), throwsA(isA<DioException>()));

    expect(container.read(sessionViewProvider), isA<SessionReady>());
  });

  test('failed explicit logout keeps the current session snapshot', () async {
    final authentication = _TrackingAuthenticationService()..failSignOut = true;
    final container = _containerWithAuthentication(authentication);
    addTearDown(container.dispose);
    final controller = container.read(bootstrapStoreProvider.notifier);
    await controller.bootstrap();
    await container.read(loginSessionStoreProvider.future);
    final snapshot = container.read(sessionViewProvider).configuration;

    expect(await controller.logout(), isFalse);
    expect(container.read(sessionViewProvider).configuration, same(snapshot));
    expect(authentication.clearCalls, 0);

    authentication.failSignOut = false;
    expect(await controller.logout(), isTrue);
    expect(container.read(sessionViewProvider), isA<SessionUnauthenticated>());
  });

  test('backend authentication expiry clears SDK credentials and the session snapshot', () async {
    final authentication = _TrackingAuthenticationService();
    final container = _containerWithAuthentication(authentication);
    addTearDown(container.dispose);
    final controller = container.read(bootstrapStoreProvider.notifier);
    await controller.bootstrap();
    await container.read(loginSessionStoreProvider.future);

    await controller.authenticationExpired();

    expect(authentication.clearCalls, 1);
    expect(authentication.signOutCalls, 0);
    expect(container.read(sessionViewProvider), isA<SessionUnauthenticated>());
    expect(() => container.read(loginSessionConfigurationProvider), throwsA(anything));
  });

  test('logout invalidates an in-flight session load', () async {
    final repository = _CompletingSessionRepository();
    final container = _container(repository);
    addTearDown(container.dispose);

    final controller = container.read(bootstrapStoreProvider.notifier);
    final loading = controller.bootstrap();
    await repository.started.future;
    expect(container.read(sessionViewProvider), isA<SessionLoading>());

    await controller.logout();
    repository.configuration.complete(fixtureSessionConfiguration);
    await loading;

    expect(container.read(sessionViewProvider), isA<SessionUnauthenticated>());
  });

  test('authentication expiry invalidates an in-flight session load', () async {
    final repository = _CompletingSessionRepository();
    final container = _container(repository);
    addTearDown(container.dispose);

    final controller = container.read(bootstrapStoreProvider.notifier);
    final loading = controller.bootstrap();
    await repository.started.future;
    await controller.authenticationExpired();
    repository.configuration.complete(fixtureSessionConfiguration);
    await loading;

    expect(container.read(sessionViewProvider), isA<SessionUnauthenticated>());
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

    await container.read(bootstrapStoreProvider.notifier).bootstrap();
    await container.read(loginSessionStoreProvider.future);
    final snapshot = container.read(sessionViewProvider).configuration!;
    workflows.clear();
    routes.clear();
    actions.clear();

    expect(snapshot.workflows, hasLength(1));
    expect(snapshot.routes, hasLength(3));
    expect(snapshot.workflows.single.actions, hasLength(1));
    expect(() => snapshot.routes.clear(), throwsUnsupportedError);
    expect(() => snapshot.workflows.single.actions.clear(), throwsUnsupportedError);
  });

  test('single login session is disposed on logout', () async {
    final container = _container(const FakeSessionRepository(delay: Duration.zero));
    addTearDown(container.dispose);

    final controller = container.read(bootstrapStoreProvider.notifier);
    await controller.bootstrap();
    await container.read(loginSessionStoreProvider.future);
    expect(container.read(sessionViewProvider), isA<SessionReady>());
    expect(container.read(loginSessionConfigurationProvider).currentUser.userId, 'fixture-user');

    await controller.logout();
    await container.pump();

    expect(container.read(sessionViewProvider), isA<SessionUnauthenticated>());
    expect(() => container.read(loginSessionConfigurationProvider), throwsA(anything));
  });

  test('old session load cannot overwrite a subsequent login', () async {
    final repository = _SequentialSessionRepository();
    final container = _container(repository);
    addTearDown(container.dispose);
    final controller = container.read(bootstrapStoreProvider.notifier);
    final firstLoad = controller.bootstrap();
    await repository.firstStarted.future;

    await controller.logout();
    await controller.authenticate();
    await container.read(loginSessionStoreProvider.future);
    expect(container.read(sessionViewProvider).configuration?.configurationVersion, 'new-session');

    repository.first.complete(fixtureSessionConfiguration);
    await firstLoad;
    expect(container.read(sessionViewProvider).configuration?.configurationVersion, 'new-session');
  });

  test('login waits for delayed signout and starts a fresh session', () async {
    final authentication = _DelayedSignOutAuthenticationService();
    final repository = _SequentialSessionRepository();
    repository.first.complete(fixtureSessionConfiguration);
    final container = ProviderContainer(
      overrides: [
        startupAuthenticationServiceProvider.overrideWith((ref, configuration) => authentication),
        sessionRepositoryProvider.overrideWith((ref, configuration) => repository),
      ],
    )..listen(sessionViewProvider, (_, _) {});
    addTearDown(container.dispose);
    final controller = container.read(bootstrapStoreProvider.notifier);
    await controller.bootstrap();
    await container.read(loginSessionStoreProvider.future);

    final logout = controller.logout();
    await authentication.signOutStarted.future;
    await controller.authenticate();
    await container.read(loginSessionStoreProvider.future);
    expect(authentication.signInCalls, 0);
    expect(repository.calls, 1);
    expect(container.read(sessionViewProvider), isA<SessionReady>());

    authentication.signOutFinished.complete();
    await logout;
    await controller.authenticate();
    await container.read(loginSessionStoreProvider.future);
    expect(authentication.signInCalls, 1);
    expect(repository.calls, 2);
    expect(container.read(sessionViewProvider).configuration?.configurationVersion, 'new-session');
  });

  test('repository failure is not reported as invalid route configuration', () async {
    final container = _container(_FailingSessionRepository());
    addTearDown(container.dispose);

    await container.read(bootstrapStoreProvider.notifier).bootstrap();
    await container.read(loginSessionStoreProvider.future);

    expect(
      container.read(sessionViewProvider),
      isA<SessionLoadError>().having((state) => state.kind, 'kind', SessionLoadFailureKind.unavailable),
    );
  });
}

final class _StatusAdapter implements HttpClientAdapter {
  const _StatusAdapter(this.statusCode);

  final int statusCode;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    '{}',
    statusCode,
    headers: {
      Headers.contentTypeHeader: ['application/json'],
    },
  );

  @override
  void close({bool force = false}) {}
}

ProviderContainer _container(SessionRepository repository) {
  final container = ProviderContainer(
    overrides: [
      startupAuthenticationServiceProvider.overrideWith((ref, configuration) => const _RestoredAuthenticationService()),
      sessionRepositoryProvider.overrideWith((ref, configuration) => repository),
    ],
  )..listen(sessionViewProvider, (_, _) {});
  return container;
}

ProviderContainer _containerWithAuthentication(AuthenticationService authentication) {
  final container = ProviderContainer(
    overrides: [
      startupAuthenticationServiceProvider.overrideWith((ref, configuration) => authentication),
      sessionRepositoryProvider.overrideWith((ref, configuration) => const FakeSessionRepository(delay: Duration.zero)),
    ],
  )..listen(sessionViewProvider, (_, _) {});
  return container;
}

final class _TrackingAuthenticationService implements AuthenticationService {
  bool failSignOut = false;
  int clearCalls = 0;
  int signOutCalls = 0;

  @override
  Future<AuthenticationState> restore() async =>
      const AuthenticationSignedIn(AuthenticatedUser(userId: 'fixture-user', displayName: 'Fixture User'));

  @override
  Future<AuthenticationSignedIn> signIn() async =>
      const AuthenticationSignedIn(AuthenticatedUser(userId: 'fixture-user', displayName: 'Fixture User'));

  @override
  Future<void> signOut() async {
    signOutCalls++;
    if (failSignOut) throw const AuthenticationException(AuthenticationFailureKind.network);
  }

  @override
  Future<void> clearCredentials() async {
    clearCalls++;
  }

  @override
  Future<String?> accessToken() async => null;

  @override
  Future<String?> refreshAccessToken() async => null;
}

final class _RestoredAuthenticationService implements AuthenticationService {
  const _RestoredAuthenticationService();

  @override
  Future<AuthenticationState> restore() async =>
      const AuthenticationSignedIn(AuthenticatedUser(userId: 'fixture-user', displayName: 'Fixture User'));

  @override
  Future<AuthenticationSignedIn> signIn() async =>
      const AuthenticationSignedIn(AuthenticatedUser(userId: 'fixture-user', displayName: 'Fixture User'));

  @override
  Future<void> signOut() async {}

  @override
  Future<String?> accessToken() async => null;

  @override
  Future<String?> refreshAccessToken() async => null;

  @override
  Future<void> clearCredentials() async {}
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

final class _SequentialSessionRepository implements SessionRepository {
  final firstStarted = Completer<void>();
  final first = Completer<SessionConfiguration>();
  int calls = 0;

  @override
  Future<SessionConfiguration> loadConfiguration() {
    if (++calls == 1) {
      firstStarted.complete();
      return first.future;
    }
    return Future.value(fixtureSessionConfiguration.copyWith(configurationVersion: 'new-session'));
  }

  @override
  Future<List<Step1Item>> loadStep1Items(String workflowId) async => const [];

  @override
  Future<List<Step2Item>> loadStep2Items(String workflowId, String step1ItemId) async => const [];
}

final class _DelayedSignOutAuthenticationService implements AuthenticationService {
  final signOutStarted = Completer<void>();
  final signOutFinished = Completer<void>();
  int signInCalls = 0;

  @override
  Future<AuthenticationState> restore() async =>
      const AuthenticationSignedIn(AuthenticatedUser(userId: 'fixture-user', displayName: 'Fixture User'));

  @override
  Future<AuthenticationSignedIn> signIn() async {
    signInCalls++;
    return const AuthenticationSignedIn(AuthenticatedUser(userId: 'fixture-user', displayName: 'Fixture User'));
  }

  @override
  Future<void> signOut() {
    signOutStarted.complete();
    return signOutFinished.future;
  }

  @override
  Future<String?> accessToken() async => null;

  @override
  Future<String?> refreshAccessToken() async => null;

  @override
  Future<void> clearCredentials() async {}
}
