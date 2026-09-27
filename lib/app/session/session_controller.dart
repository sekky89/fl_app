import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/session/login_session_id.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/app/config/app_config.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/session/business_screen_id.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/domain/session/session_configuration_validator.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session_controller.freezed.dart';
part 'session_controller.g.dart';

enum StartupStep { environmentConfiguration, authenticationRestore, requiredSdk }

enum StartupFailureKind { invalidConfiguration, authenticationUnavailable, requiredSdkUnavailable, unknown }

@freezed
abstract class StartupFailure with _$StartupFailure {
  const factory StartupFailure({
    required StartupStep step,
    required StartupFailureKind kind,
    required bool retryable,
    @Default(false) bool canSignOut,
  }) = _StartupFailure;
}

enum SessionLoadFailureKind { invalidConfiguration, unavailable }

enum SessionStatus { splash, unauthenticated, loading, ready, configurationError }

/// A read-only projection for routing and presentation, not a third state owner.
@freezed
sealed class SessionState with _$SessionState {
  const factory SessionState.splash({AppConfig? appConfig, StartupStep? activeStep, StartupFailure? failure}) =
      SessionSplash;

  const factory SessionState.unauthenticated({
    required AppConfig appConfig,
    AuthenticationFailureKind? authenticationFailure,
  }) = SessionUnauthenticated;

  const factory SessionState.loading({required AppConfig appConfig}) = SessionLoading;

  const factory SessionState.ready({
    required AppConfig appConfig,
    required LoginSessionId sessionId,
    required SessionConfiguration configuration,
  }) = SessionReady;

  const factory SessionState.loadError({
    required AppConfig appConfig,
    required LoginSessionId sessionId,
    required SessionLoadFailureKind kind,
    @Default([]) List<ConfigurationIssue> issues,
  }) = SessionLoadError;
}

extension SessionStateValues on SessionState {
  SessionStatus get status => switch (this) {
    SessionSplash() => SessionStatus.splash,
    SessionUnauthenticated() => SessionStatus.unauthenticated,
    SessionLoading() => SessionStatus.loading,
    SessionReady() => SessionStatus.ready,
    SessionLoadError() => SessionStatus.configurationError,
  };

  LoginSessionId? get sessionId => switch (this) {
    SessionReady(:final sessionId) => sessionId,
    SessionLoadError(:final sessionId) => sessionId,
    _ => null,
  };

  AppConfig? get appConfig => switch (this) {
    SessionSplash(:final appConfig) => appConfig,
    SessionUnauthenticated(:final appConfig) => appConfig,
    SessionLoading(:final appConfig) => appConfig,
    SessionReady(:final appConfig) => appConfig,
    SessionLoadError(:final appConfig) => appConfig,
  };

  SessionConfiguration? get configuration => switch (this) {
    SessionReady(:final configuration) => configuration,
    _ => null,
  };
}

@freezed
sealed class BootstrapState with _$BootstrapState {
  const factory BootstrapState.splash({AppConfig? appConfig, StartupStep? activeStep, StartupFailure? failure}) =
      BootstrapSplash;

  const factory BootstrapState.unauthenticated({
    required AppConfig appConfig,
    AuthenticationFailureKind? authenticationFailure,
  }) = BootstrapUnauthenticated;

  const factory BootstrapState.authenticating({required AppConfig appConfig}) = BootstrapAuthenticating;

  const factory BootstrapState.authenticated({required AppConfig appConfig, required LoginSessionId sessionId}) =
      BootstrapAuthenticated;
}

@freezed
sealed class LoginSessionState with _$LoginSessionState {
  const factory LoginSessionState.loading() = LoginSessionLoading;
  const factory LoginSessionState.ready(SessionConfiguration configuration) = LoginSessionReady;
  const factory LoginSessionState.loadError({
    required SessionLoadFailureKind kind,
    @Default([]) List<ConfigurationIssue> issues,
  }) = LoginSessionLoadError;
}

@Riverpod(keepAlive: true)
SessionState sessionView(Ref ref) {
  final bootstrap = ref.watch(bootstrapStoreProvider);
  return switch (bootstrap) {
    BootstrapSplash(:final appConfig, :final activeStep, :final failure) => SessionState.splash(
      appConfig: appConfig,
      activeStep: activeStep,
      failure: failure,
    ),
    BootstrapUnauthenticated(:final appConfig, :final authenticationFailure) => SessionState.unauthenticated(
      appConfig: appConfig,
      authenticationFailure: authenticationFailure,
    ),
    BootstrapAuthenticating(:final appConfig) => SessionState.loading(appConfig: appConfig),
    BootstrapAuthenticated(:final appConfig, :final sessionId) => switch (ref.watch(
      loginSessionStoreProvider(sessionId),
    )) {
      LoginSessionLoading() => SessionState.loading(appConfig: appConfig),
      LoginSessionReady(:final configuration) => SessionState.ready(
        appConfig: appConfig,
        sessionId: sessionId,
        configuration: configuration,
      ),
      LoginSessionLoadError(:final kind, :final issues) => SessionState.loadError(
        appConfig: appConfig,
        sessionId: sessionId,
        kind: kind,
        issues: issues,
      ),
    },
  };
}

@riverpod
SessionConfiguration loginSessionConfiguration(Ref ref, LoginSessionId id) {
  // Capture the validated snapshot without watching teardown in a mounted route.
  final session = ref.read(loginSessionStoreProvider(id));
  if (ref.read(bootstrapStoreProvider) case BootstrapAuthenticated(sessionId: final currentId) when currentId == id) {
    if (session case LoginSessionReady(:final configuration)) return configuration;
  }
  throw StateError('Login session ${id.value} is no longer active.');
}

/// App-lifetime owner of startup, authentication and session identity.
@Riverpod(keepAlive: true)
final class BootstrapStore extends _$BootstrapStore {
  int _generation = 0;
  bool _bootstrapAttempted = false;
  Future<void>? _bootstrapRun;
  Future<void>? _terminationRun;

  @override
  BootstrapState build() => const BootstrapState.splash();

  Future<void> bootstrap() => _bootstrapRun ??= _runBootstrap().whenComplete(() => _bootstrapRun = null);

  Future<void> retryBootstrap() => bootstrap();

  Future<void> signOutAfterBootstrapFailure() async {
    if (state case BootstrapSplash(
      failure: StartupFailure(step: StartupStep.authenticationRestore, canSignOut: true),
    )) {
      try {
        await ref.read(startupAuthenticationServiceProvider).signOut();
        await bootstrap();
      } on Object catch (error, stackTrace) {
        ref
            .read(appLoggerProvider)
            .error(
              AppLogEvent.startupStepFailed,
              error,
              stackTrace,
            context: AppLogContext(
                attributes: {'step': 'authenticationRestore', 'failureKind': 'authenticationUnavailable'},
              ),
            );
      }
    }
  }

  Future<void> _runBootstrap() async {
    if (state is! BootstrapSplash) return;
    final generation = ++_generation;
    if (!_bootstrapAttempted) {
      _bootstrapAttempted = true;
      await Future<void>.delayed(ref.read(splashDelayProvider));
      if (generation != _generation) return;
    }

    AppConfig? configuration;
    var activeStep = StartupStep.environmentConfiguration;

    Future<T> execute<T>(StartupStep step, Future<T> Function() operation) async {
      activeStep = step;
      state = BootstrapState.splash(appConfig: configuration, activeStep: step);
      ref
          .read(appLoggerProvider)
          .info(AppLogEvent.startupStepStarted, context: AppLogContext(attributes: {'step': step.name}));
      final result = await operation();
      ref
          .read(appLoggerProvider)
          .info(AppLogEvent.startupStepCompleted, context: AppLogContext(attributes: {'step': step.name}));
      return result;
    }

    AuthenticationState authentication;
    try {
      configuration = await execute(StartupStep.environmentConfiguration, ref.read(startupConfigurationLoaderProvider));
      if (generation != _generation) return;
      // Auth0 composition reads appConfigProvider during restoration.
      state = BootstrapState.splash(appConfig: configuration);
      authentication = await execute(StartupStep.authenticationRestore, () async {
        final service = ref.read(startupAuthenticationServiceProvider);
        final restored = await service.restore();
        if (restored is AuthenticationSignedIn) return restored;
        try {
          return await service.signIn();
        } on AuthenticationException catch (error) {
          if (error.kind == AuthenticationFailureKind.cancelled) {
            return const AuthenticationSignedOut();
          }
          rethrow;
        }
      });
      if (generation != _generation) return;
      await execute(StartupStep.requiredSdk, ref.read(startupRequiredSdkInitializerProvider));
      if (generation != _generation) return;
    } on Object catch (error, stackTrace) {
      if (generation != _generation) return;
      final failure = _classifyBootstrapFailure(activeStep, error);
      ref
          .read(appLoggerProvider)
          .error(
            AppLogEvent.startupStepFailed,
            error,
            stackTrace,
            context: AppLogContext(attributes: {'step': activeStep.name, 'failureKind': failure.kind.name}),
          );
      state = BootstrapState.splash(appConfig: configuration, failure: failure);
      return;
    }

    if (authentication is AuthenticationSignedIn) {
      await _openSession(configuration!, generation);
    } else {
      state = BootstrapState.unauthenticated(appConfig: configuration!);
    }
  }

  Future<void> authenticate() async {
    if (state is! BootstrapUnauthenticated || _terminationRun != null) return;
    final appConfig = (state as BootstrapUnauthenticated).appConfig;
    final generation = ++_generation;
    state = BootstrapState.authenticating(appConfig: appConfig);
    try {
      await ref.read(startupAuthenticationServiceProvider).signIn();
    } on AuthenticationException catch (error) {
      if (generation == _generation) {
        state = BootstrapState.unauthenticated(
          appConfig: appConfig,
          authenticationFailure: error.kind == AuthenticationFailureKind.cancelled ? null : error.kind,
        );
      }
      return;
    } on Object catch (error, stackTrace) {
      ref.read(appLoggerProvider).error(AppLogEvent.startupStepFailed, error, stackTrace);
      if (generation == _generation) {
        state = BootstrapState.unauthenticated(
          appConfig: appConfig,
          authenticationFailure: AuthenticationFailureKind.unknown,
        );
      }
      return;
    }
    if (generation == _generation) await _openSession(appConfig, generation);
  }

  Future<void> _openSession(AppConfig appConfig, int generation) async {
    final id = LoginSessionId(ref.read(uuidProvider).v4());
    state = BootstrapState.authenticated(appConfig: appConfig, sessionId: id);
    await ref.read(loginSessionStoreProvider(id).notifier).load();
    if (generation != _generation) return;
  }

  Future<void> logout() => _terminationRun ??= _endSession(signOut: true).whenComplete(() => _terminationRun = null);

  Future<void> authenticationExpired() =>
      _terminationRun ??= _endSession(signOut: false).whenComplete(() => _terminationRun = null);

  Future<void> _endSession({required bool signOut}) async {
    _generation++;
    final ending = state;
    if (ending case BootstrapAuthenticated(:final appConfig, :final sessionId)) {
      final current = ref.read(loginSessionStoreProvider(sessionId));
      state = BootstrapState.unauthenticated(appConfig: appConfig);
      try {
        if (signOut) await ref.read(startupAuthenticationServiceProvider).signOut();
        if (current case LoginSessionReady(:final configuration)) {
          await ref.read(sessionTerminationProvider)(configuration.currentUser.userId);
        }
      } finally {
        ref.invalidate(loginSessionStoreProvider(sessionId));
      }
    } else if (ending case BootstrapUnauthenticated(:final appConfig)) {
      if (signOut) await ref.read(startupAuthenticationServiceProvider).signOut();
      state = BootstrapState.unauthenticated(appConfig: appConfig);
    } else if (ending case BootstrapAuthenticating(:final appConfig)) {
      if (signOut) await ref.read(startupAuthenticationServiceProvider).signOut();
      state = BootstrapState.unauthenticated(appConfig: appConfig);
    } else if (ending case BootstrapSplash(:final appConfig) when appConfig != null) {
      if (signOut) await ref.read(startupAuthenticationServiceProvider).signOut();
      state = BootstrapState.unauthenticated(appConfig: appConfig);
    }
  }
}

/// Login-session owner of the validated immutable route/menu snapshot.
@Riverpod(keepAlive: true)
final class LoginSessionStore extends _$LoginSessionStore {
  Future<void>? _loadRun;

  @override
  LoginSessionState build(LoginSessionId id) => const LoginSessionState.loading();

  Future<void> load() => _loadRun ??= _runLoad().whenComplete(() => _loadRun = null);

  Future<void> retrySessionLoad() => load();

  Future<void> _runLoad() async {
    state = const LoginSessionState.loading();
    try {
      final configuration = (await ref.read(sessionRepositoryProvider).loadConfiguration()).immutableCopy();
      if (!ref.mounted || !_isActive) return;
      final issues = SessionConfigurationValidator.validate(
        configuration,
        supportedScreenIds: BusinessScreenIds.values,
      );
      state = issues.isEmpty
          ? LoginSessionState.ready(configuration)
          : LoginSessionState.loadError(kind: SessionLoadFailureKind.invalidConfiguration, issues: issues);
    } on Object catch (error, stackTrace) {
      if (!ref.mounted || !_isActive) return;
      ref.read(appLoggerProvider).error(AppLogEvent.startupStepFailed, error, stackTrace);
      state = const LoginSessionState.loadError(kind: SessionLoadFailureKind.unavailable);
    }
  }

  bool get _isActive => switch (ref.read(bootstrapStoreProvider)) {
    BootstrapAuthenticated(sessionId: final currentId) => currentId == id,
    _ => false,
  };
}

StartupFailure _classifyBootstrapFailure(StartupStep step, Object error) {
  if (error is AuthenticationException && step == StartupStep.authenticationRestore) {
    final invalidConfiguration = error.kind == AuthenticationFailureKind.invalidConfiguration;
    return StartupFailure(
      step: step,
      kind: invalidConfiguration
          ? StartupFailureKind.invalidConfiguration
          : StartupFailureKind.authenticationUnavailable,
      retryable: !invalidConfiguration,
      canSignOut: !invalidConfiguration,
    );
  }
  return switch (step) {
    StartupStep.environmentConfiguration when error is FormatException => const StartupFailure(
      step: StartupStep.environmentConfiguration,
      kind: StartupFailureKind.invalidConfiguration,
      retryable: false,
    ),
    StartupStep.environmentConfiguration => const StartupFailure(
      step: StartupStep.environmentConfiguration,
      kind: StartupFailureKind.unknown,
      retryable: true,
    ),
    StartupStep.authenticationRestore => const StartupFailure(
      step: StartupStep.authenticationRestore,
      kind: StartupFailureKind.authenticationUnavailable,
      retryable: true,
      canSignOut: true,
    ),
    StartupStep.requiredSdk => const StartupFailure(
      step: StartupStep.requiredSdk,
      kind: StartupFailureKind.requiredSdkUnavailable,
      retryable: true,
    ),
  };
}
