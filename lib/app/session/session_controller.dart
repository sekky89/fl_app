import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/session/login_session_id.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/config/app_config.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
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

/// Routing projection of the sealed session state; not stored separately.
enum SessionStatus { splash, unauthenticated, loading, ready, configurationError }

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

@riverpod
SessionConfiguration loginSessionConfiguration(Ref ref, LoginSessionId id) {
  // Capture the immutable snapshot once. Watching the app owner here would
  // rebuild a still-mounted route subtree during logout.
  final state = ref.read(sessionControllerProvider);
  if (state case SessionReady(sessionId: final sessionId, configuration: final configuration) when sessionId == id) {
    return configuration;
  }
  throw StateError('Login session ${id.value} is no longer active.');
}

@Riverpod(keepAlive: true)
final class SessionController extends _$SessionController {
  int _generation = 0;
  bool _bootstrapAttempted = false;
  Future<void>? _bootstrapRun;
  Future<void>? _terminationRun;

  @override
  SessionState build() => const SessionState.splash();

  Future<void> bootstrap() => _bootstrapRun ??= _runBootstrap().whenComplete(() => _bootstrapRun = null);

  Future<void> retryBootstrap() => bootstrap();

  Future<void> signOutAfterBootstrapFailure() async {
    if (state case SessionSplash(failure: StartupFailure(step: StartupStep.authenticationRestore, canSignOut: true))) {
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
    if (state is! SessionSplash) return;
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
      state = SessionState.splash(appConfig: configuration, activeStep: step);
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
      // Auth0 composition reads appConfigProvider; publish it before restore.
      state = SessionState.splash(appConfig: configuration);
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
      state = SessionState.splash(appConfig: configuration, failure: failure);
      return;
    }

    if (authentication is AuthenticationSignedIn) {
      await _loadSession(configuration!, generation);
    } else {
      state = SessionState.unauthenticated(appConfig: configuration!);
    }
  }

  Future<void> retrySessionLoad() async {
    if (state case SessionLoadError(:final appConfig)) {
      await _loadSession(appConfig, ++_generation);
    }
  }

  Future<void> _loadSession(AppConfig appConfig, int generation) async {
    state = SessionState.loading(appConfig: appConfig);
    try {
      final result = await ref.read(loadSessionConfigurationUseCaseProvider).call();
      if (generation != _generation) return;
      final configuration = result.configuration;
      final issues = result.issues;
      state = issues.isEmpty
          ? SessionState.ready(
              appConfig: appConfig,
              sessionId: LoginSessionId(ref.read(uuidProvider).v4()),
              configuration: configuration,
            )
          : SessionState.loadError(
              appConfig: appConfig,
              kind: SessionLoadFailureKind.invalidConfiguration,
              issues: issues,
            );
    } on Object catch (error, stackTrace) {
      if (generation != _generation) return;
      ref.read(appLoggerProvider).error(AppLogEvent.startupStepFailed, error, stackTrace);
      state = SessionState.loadError(appConfig: appConfig, kind: SessionLoadFailureKind.unavailable);
    }
  }

  /// Opens Auth0 Universal Login, then builds a validated session snapshot.
  Future<void> authenticate() async {
    if (state is! SessionUnauthenticated) return;
    final appConfig = state.appConfig!;
    final generation = ++_generation;
    state = SessionState.loading(appConfig: appConfig);
    try {
      await ref.read(startupAuthenticationServiceProvider).signIn();
    } on AuthenticationException catch (error) {
      if (generation == _generation) {
        state = SessionState.unauthenticated(
          appConfig: appConfig,
          authenticationFailure: error.kind == AuthenticationFailureKind.cancelled ? null : error.kind,
        );
      }
      return;
    } on Object catch (error, stackTrace) {
      ref.read(appLoggerProvider).error(AppLogEvent.startupStepFailed, error, stackTrace);
      if (generation == _generation) {
        state = SessionState.unauthenticated(
          appConfig: appConfig,
          authenticationFailure: AuthenticationFailureKind.unknown,
        );
      }
      return;
    }
    if (generation == _generation) await _loadSession(appConfig, generation);
  }

  Future<void> logout() => _terminationRun ??= _endSession(signOut: true).whenComplete(() => _terminationRun = null);

  /// Forced session teardown bypasses page-level dirty guards.
  Future<void> authenticationExpired() =>
      _terminationRun ??= _endSession(signOut: false).whenComplete(() => _terminationRun = null);

  Future<void> _endSession({required bool signOut}) async {
    _generation++;
    final ending = state;
    if (signOut) await ref.read(startupAuthenticationServiceProvider).signOut();
    if (ending case SessionReady(:final configuration)) {
      await ref.read(sessionTerminationProvider)(configuration.currentUser.userId);
    }
    final appConfig = ending.appConfig;
    if (appConfig != null) state = SessionState.unauthenticated(appConfig: appConfig);
  }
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
