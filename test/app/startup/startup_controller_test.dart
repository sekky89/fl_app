import 'dart:async';

import 'package:fl_app/app/composition/core/app_config_provider.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/app/startup/startup_controller.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/config/app_config.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/outbox/outbox_storage_integrity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('runs typed startup steps in order and publishes resolved dependencies', () async {
    final calls = <String>[];
    final authentication = _FakeAuthenticationService(
      restoreResult: const AuthenticationSignedOut(),
      onRestore: () => calls.add('auth'),
    );
    final container = ProviderContainer(
      overrides: [
        startupConfigurationLoaderProvider.overrideWithValue(() async {
          calls.add('config');
          return _configuration;
        }),
        startupOutboxInitializerProvider.overrideWithValue(() async => calls.add('outbox')),
        startupAuthenticationServiceProvider.overrideWithValue(authentication),
        startupRequiredSdkInitializerProvider.overrideWithValue(() async => calls.add('sdk')),
      ],
    );
    addTearDown(container.dispose);

    await container.read(startupControllerProvider.notifier).start();

    final state = container.read(startupControllerProvider);
    expect(calls, ['config', 'outbox', 'auth', 'sdk']);
    expect(state.phase, StartupPhase.succeeded);
    expect(state.completedSteps, StartupStep.values);
    expect(state.configuration, same(_configuration));
    expect(container.read(appConfigProvider), same(_configuration));
    expect(state.authentication, isA<AuthenticationSignedOut>());
  });

  test('classifies corrupt outbox as fail-closed and stops later steps', () async {
    var authenticationCalled = false;
    var sdkCalled = false;
    final container = ProviderContainer(
      overrides: [
        startupConfigurationLoaderProvider.overrideWithValue(() async => _configuration),
        startupOutboxInitializerProvider.overrideWithValue(
          () async => throw const OutboxStorageIntegrityException(OutboxStorageIntegrityFailure.corrupt),
        ),
        startupAuthenticationServiceProvider.overrideWithValue(
          _FakeAuthenticationService(
            restoreResult: const AuthenticationSignedOut(),
            onRestore: () => authenticationCalled = true,
          ),
        ),
        startupRequiredSdkInitializerProvider.overrideWithValue(() async => sdkCalled = true),
      ],
    );
    addTearDown(container.dispose);

    await container.read(startupControllerProvider.notifier).start();

    final state = container.read(startupControllerProvider);
    expect(state.phase, StartupPhase.failed);
    expect(
      state.failure,
      const StartupFailure(
        step: StartupStep.outboxDatabase,
        kind: StartupFailureKind.outboxCorrupt,
        retryable: false,
      ),
    );
    expect(state.completedSteps, [StartupStep.environmentConfiguration]);
    expect(authenticationCalled, isFalse);
    expect(sdkCalled, isFalse);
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
    this.onRestore,
  });

  final AuthenticationState restoreResult;
  Object? restoreError;
  final void Function()? onRestore;
  int signOutCalls = 0;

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
  Future<AuthenticationSignedIn> signIn() => throw UnimplementedError();

  @override
  Future<void> signOut() async => signOutCalls++;
}
