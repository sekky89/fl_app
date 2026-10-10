import 'dart:async';

import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/config/app_config.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/infrastructure/session/fake_session_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('startup resolves authentication from loaded configuration without a provider cycle', () async {
    final authentication = _FakeAuthenticationService(
      restoreResult: const AuthenticationSignedOut(),
      signInError: const AuthenticationException(AuthenticationFailureKind.cancelled),
    );
    final container = ProviderContainer(
      overrides: [
        splashDelayProvider.overrideWithValue(Duration.zero),
        startupConfigurationLoaderProvider.overrideWithValue(() async => _configuration),
        startupAuthenticationServiceProvider.overrideWith((ref, configuration) {
          expect(configuration, same(_configuration));
          return authentication;
        }),
      ],
    );
    addTearDown(container.dispose);

    await container.read(bootstrapStoreProvider.notifier).bootstrap();

    expect(container.read(sessionViewProvider), isA<SessionUnauthenticated>());
    expect(container.read(startupAuthenticationServiceProvider(_configuration)), same(authentication));
  });

  test('runs bootstrap dependencies in order and publishes app configuration', () async {
    final calls = <String>[];
    final authentication = _FakeAuthenticationService(
      restoreResult: const AuthenticationSignedOut(),
      signInResult: const AuthenticationSignedIn(AuthenticatedUser(userId: 'signed-in', displayName: 'User')),
      onRestore: () => calls.add('auth'),
    );
    final container = ProviderContainer(
      overrides: [
        splashDelayProvider.overrideWithValue(Duration.zero),
        startupConfigurationLoaderProvider.overrideWithValue(() async {
          calls.add('config');
          return _configuration;
        }),
        startupAuthenticationServiceProvider.overrideWith((ref, configuration) => authentication),
        startupRequiredSdkInitializerProvider.overrideWithValue(() async => calls.add('sdk')),
        sessionRepositoryProvider.overrideWith(
          (ref, configuration) => const FakeSessionRepository(delay: Duration.zero),
        ),
      ],
    );
    addTearDown(container.dispose);

    await container.read(bootstrapStoreProvider.notifier).bootstrap();

    expect(calls, ['config', 'auth', 'sdk']);
    expect(container.read(sessionViewProvider).appConfig, same(_configuration));
    expect(container.read(sessionViewProvider), isA<SessionReady>());
    expect(authentication.signInCalls, 1);
  });

  test('authentication failure offers sign-out and retry', () async {
    final authentication = _FakeAuthenticationService(
      restoreError: const AuthenticationException(AuthenticationFailureKind.network),
      restoreResult: const AuthenticationSignedOut(),
    );
    final container = ProviderContainer(
      overrides: [
        splashDelayProvider.overrideWithValue(Duration.zero),
        startupConfigurationLoaderProvider.overrideWithValue(() async => _configuration),
        startupAuthenticationServiceProvider.overrideWith((ref, configuration) => authentication),
      ],
    );
    addTearDown(container.dispose);

    final controller = container.read(bootstrapStoreProvider.notifier);
    await controller.bootstrap();
    expect(
      container.read(sessionViewProvider),
      isA<SessionSplash>().having((state) => state.failure?.canSignOut, 'canSignOut', isTrue),
    );

    await controller.signOutAfterBootstrapFailure();

    expect(authentication.signOutCalls, 1);
    expect(container.read(sessionViewProvider), isA<SessionUnauthenticated>());
  });

  test('restored authentication loads the session without opening login', () async {
    final authentication = _FakeAuthenticationService(
      restoreResult: const AuthenticationSignedIn(AuthenticatedUser(userId: 'restored', displayName: 'User')),
    );
    final container = ProviderContainer(
      overrides: [
        splashDelayProvider.overrideWithValue(Duration.zero),
        startupAuthenticationServiceProvider.overrideWith((ref, configuration) => authentication),
        sessionRepositoryProvider.overrideWith(
          (ref, configuration) => const FakeSessionRepository(delay: Duration.zero),
        ),
      ],
    );
    addTearDown(container.dispose);

    await container.read(bootstrapStoreProvider.notifier).bootstrap();

    expect(container.read(sessionViewProvider), isA<SessionReady>());
    expect(authentication.signInCalls, 0);
  });

  test('missing authentication opens Universal Login before loading session', () async {
    final authentication = _FakeAuthenticationService(
      restoreResult: const AuthenticationSignedOut(),
      signInResult: const AuthenticationSignedIn(AuthenticatedUser(userId: 'new-user', displayName: 'User')),
    );
    final container = ProviderContainer(
      overrides: [
        splashDelayProvider.overrideWithValue(Duration.zero),
        startupAuthenticationServiceProvider.overrideWith((ref, configuration) => authentication),
        sessionRepositoryProvider.overrideWith(
          (ref, configuration) => const FakeSessionRepository(delay: Duration.zero),
        ),
      ],
    );
    addTearDown(container.dispose);

    await container.read(bootstrapStoreProvider.notifier).bootstrap();

    expect(authentication.signInCalls, 1);
    expect(container.read(sessionViewProvider), isA<SessionReady>());
  });

  test('Universal Login cancellation leaves the Login retry route available', () async {
    final container = ProviderContainer(
      overrides: [
        splashDelayProvider.overrideWithValue(Duration.zero),
        startupAuthenticationServiceProvider.overrideWith(
          (ref, configuration) => _FakeAuthenticationService(
            restoreResult: const AuthenticationSignedOut(),
            signInError: const AuthenticationException(AuthenticationFailureKind.cancelled),
          ),
        ),
      ],
    );
    addTearDown(container.dispose);

    await container.read(bootstrapStoreProvider.notifier).bootstrap();

    expect(container.read(sessionViewProvider), isA<SessionUnauthenticated>());
  });

  test('manual login distinguishes cancellation from service failure', () async {
    final authentication = _FakeAuthenticationService(
      restoreResult: const AuthenticationSignedOut(),
      signInError: const AuthenticationException(AuthenticationFailureKind.cancelled),
    );
    final container = ProviderContainer(
      overrides: [
        splashDelayProvider.overrideWithValue(Duration.zero),
        startupAuthenticationServiceProvider.overrideWith((ref, configuration) => authentication),
      ],
    );
    addTearDown(container.dispose);
    final controller = container.read(bootstrapStoreProvider.notifier);
    await controller.bootstrap();

    authentication.signInError = const AuthenticationException(AuthenticationFailureKind.network);
    await controller.authenticate();
    expect(
      container.read(sessionViewProvider),
      isA<SessionUnauthenticated>().having(
        (state) => state.authenticationFailure,
        'authenticationFailure',
        AuthenticationFailureKind.network,
      ),
    );

    authentication.signInError = const AuthenticationException(AuthenticationFailureKind.cancelled);
    await controller.authenticate();
    expect(
      container.read(sessionViewProvider),
      isA<SessionUnauthenticated>().having((state) => state.authenticationFailure, 'authenticationFailure', isNull),
    );
  });
  test('logout during authentication restore cannot revive the session', () async {
    final pendingRestore = Completer<AuthenticationState>();
    final restoreStarted = Completer<void>();
    final authentication = _FakeAuthenticationService(
      restoreResult: const AuthenticationSignedOut(),
      restoreFuture: pendingRestore.future,
      onRestore: restoreStarted.complete,
    );
    final container = ProviderContainer(
      overrides: [
        splashDelayProvider.overrideWithValue(Duration.zero),
        startupConfigurationLoaderProvider.overrideWithValue(() async => _configuration),
        startupAuthenticationServiceProvider.overrideWith((ref, configuration) => authentication),
      ],
    );
    addTearDown(container.dispose);

    final controller = container.read(bootstrapStoreProvider.notifier);
    final bootstrap = controller.bootstrap();
    await restoreStarted.future;
    await controller.logout();
    pendingRestore.complete(
      const AuthenticationSignedIn(AuthenticatedUser(userId: 'old-user', displayName: 'Old User')),
    );
    await bootstrap;

    expect(container.read(sessionViewProvider), isA<SessionUnauthenticated>());
    expect(authentication.signInCalls, 0);
  });
}

final _configuration = AppConfig(
  flavor: AppFlavor.dev,
  apiBaseUrl: Uri.parse('https://example.invalid'),
  auth0Domain: 'example.invalid',
  auth0ClientId: 'client',
);

final class _FakeAuthenticationService implements AuthenticationService {
  _FakeAuthenticationService({
    required this.restoreResult,
    this.restoreError,
    this.restoreFuture,
    this.signInResult,
    this.signInError,
    this.onRestore,
  });

  final AuthenticationState restoreResult;
  AuthenticationException? restoreError;
  final Future<AuthenticationState>? restoreFuture;
  final AuthenticationSignedIn? signInResult;
  AuthenticationException? signInError;
  final void Function()? onRestore;
  int signOutCalls = 0;
  int signInCalls = 0;

  @override
  Future<AuthenticationState> restore() async {
    onRestore?.call();
    if (restoreFuture case final future?) return future;
    final error = restoreError;
    restoreError = null;
    if (error != null) throw error;
    return restoreResult;
  }

  @override
  Future<AuthenticationSignedIn> signIn() async {
    signInCalls++;
    if (signInError case final error?) throw error;
    final result = signInResult;
    if (result == null) throw const AuthenticationException(AuthenticationFailureKind.cancelled);
    return result;
  }

  @override
  Future<void> signOut() async => signOutCalls++;

  @override
  Future<String?> accessToken() async => null;
}
