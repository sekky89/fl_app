import 'dart:async';

import 'package:fl_app/app/composition/core/app_config_provider.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/app/startup/startup_controller.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/config/app_config.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('runs typed startup steps in order and publishes resolved dependencies', () async {
    final calls = <String>[];
    final authentication = _FakeAuthenticationService(
      restoreResult: const AuthenticationSignedOut(),
      signInResult: const AuthenticationSignedIn(AuthenticatedUser(userId: 'signed-in', displayName: 'User')),
      onRestore: () => calls.add('auth'),
    );
    final container = ProviderContainer(
      overrides: [
        startupConfigurationLoaderProvider.overrideWithValue(() async {
          calls.add('config');
          return _configuration;
        }),
        startupAuthenticationServiceProvider.overrideWithValue(authentication),
        startupRequiredSdkInitializerProvider.overrideWithValue(() async => calls.add('sdk')),
      ],
    );
    addTearDown(container.dispose);

    await container.read(startupControllerProvider.notifier).start();

    final state = container.read(startupControllerProvider);
    expect(calls, ['config', 'auth', 'sdk']);
    expect(state.phase, StartupPhase.succeeded);
    expect(state.completedSteps, StartupStep.values);
    expect(state.configuration, same(_configuration));
    expect(container.read(appConfigProvider), same(_configuration));
    expect(state.authentication, isA<AuthenticationSignedIn>());
    expect(authentication.signInCalls, 1);
  });

  test('authentication failure can sign out and retry from a clean startup state', () async {
    final authentication = _FakeAuthenticationService(
      restoreError: const AuthenticationException(AuthenticationFailureKind.network),
      restoreResult: const AuthenticationSignedOut(),
    );
    final container = ProviderContainer(
      overrides: [
        startupConfigurationLoaderProvider.overrideWithValue(() async => _configuration),
        startupAuthenticationServiceProvider.overrideWithValue(authentication),
      ],
    );
    addTearDown(container.dispose);

    final controller = container.read(startupControllerProvider.notifier);
    await controller.start();
    expect(container.read(startupControllerProvider).failure?.canSignOut, isTrue);

    await controller.signOutAfterAuthenticationFailure();
    await controller.start();

    expect(authentication.signOutCalls, 1);
    expect(container.read(startupControllerProvider).phase, StartupPhase.succeeded);
  });

  test('restored authentication proceeds through session loading to ready', () async {
    final container = ProviderContainer(
      overrides: [
        splashDelayProvider.overrideWithValue(Duration.zero),
        startupAuthenticationServiceProvider.overrideWithValue(
          _FakeAuthenticationService(
            restoreResult: const AuthenticationSignedIn(AuthenticatedUser(userId: 'restored', displayName: 'User')),
          ),
        ),
        sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
      ],
    );
    addTearDown(container.dispose);

    await container.read(sessionControllerProvider.notifier).bootstrap();

    expect(container.read(startupControllerProvider).phase, StartupPhase.succeeded);
    expect(container.read(sessionControllerProvider).status, SessionStatus.ready);
  });

  test('missing authentication opens Universal Login and proceeds to ready', () async {
    final authentication = _FakeAuthenticationService(
      restoreResult: const AuthenticationSignedOut(),
      signInResult: const AuthenticationSignedIn(AuthenticatedUser(userId: 'new-user', displayName: 'User')),
    );
    final container = ProviderContainer(
      overrides: [
        splashDelayProvider.overrideWithValue(Duration.zero),
        startupAuthenticationServiceProvider.overrideWithValue(authentication),
        sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
      ],
    );
    addTearDown(container.dispose);

    await container.read(sessionControllerProvider.notifier).bootstrap();

    expect(authentication.signInCalls, 1);
    expect(container.read(sessionControllerProvider).status, SessionStatus.ready);
  });

  test('Universal Login cancellation leaves the Login retry route available', () async {
    final container = ProviderContainer(
      overrides: [
        splashDelayProvider.overrideWithValue(Duration.zero),
        startupAuthenticationServiceProvider.overrideWithValue(
          _FakeAuthenticationService(
            restoreResult: const AuthenticationSignedOut(),
            signInError: const AuthenticationException(AuthenticationFailureKind.cancelled),
          ),
        ),
      ],
    );
    addTearDown(container.dispose);

    await container.read(sessionControllerProvider.notifier).bootstrap();

    expect(container.read(startupControllerProvider).phase, StartupPhase.succeeded);
    expect(container.read(sessionControllerProvider).status, SessionStatus.unauthenticated);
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
    this.signInResult,
    this.signInError,
    this.onRestore,
  });

  final AuthenticationState restoreResult;
  Object? restoreError;
  final AuthenticationSignedIn? signInResult;
  final Object? signInError;
  final void Function()? onRestore;
  int signOutCalls = 0;
  int signInCalls = 0;

  @override
  AuthenticationState get currentState => restoreResult;

  @override
  Stream<AuthenticationState> get stateChanges => const Stream.empty();

  @override
  Future<AuthenticationState> restore() async {
    onRestore?.call();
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
}
