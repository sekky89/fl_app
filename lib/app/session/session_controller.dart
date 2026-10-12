import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/config/app_config.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/session/business_screen_id.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/domain/session/session_configuration_validator.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session_controller.freezed.dart';
part 'session_controller.g.dart';

/// Ordered startup boundary currently being executed.
enum StartupStep {
  /// Environment configuration loading and validation.
  environmentConfiguration,

  /// Authentication restoration or initial sign-in.
  authenticationRestore,

  /// Initialization of required platform SDKs.
  requiredSdk,
}

/// Stable startup failure categories available to presentation.
enum StartupFailureKind {
  /// Required configuration is missing or invalid.
  invalidConfiguration,

  /// Authentication could not be restored or completed.
  authenticationUnavailable,

  /// A required SDK failed to initialize.
  requiredSdkUnavailable,

  /// An unexpected startup failure.
  unknown,
}

/// Typed startup failure with retry and sign-out capabilities for the loading view.
@freezed
abstract class StartupFailure with _$StartupFailure {
  /// Creates feedback for the failed startup boundary without retaining raw errors.
  const factory StartupFailure({
    required StartupStep step,
    required StartupFailureKind kind,
    required bool retryable,
    @Default(false) bool canSignOut,
  }) = _StartupFailure;
}

/// Reasons a login-session snapshot cannot be presented.
enum SessionLoadFailureKind {
  /// The loaded menu or route graph failed validation.
  invalidConfiguration,

  /// The snapshot could not be loaded.
  unavailable,
}

/// A read-only projection for routing and presentation, not a third state owner.
@freezed
sealed class SessionState with _$SessionState {
  const factory SessionState.bootstrap({AppConfig? appConfig, StartupStep? activeStep, StartupFailure? failure}) =
      SessionBootstrap;

  const factory SessionState.unauthenticated({
    required AppConfig appConfig,
    AuthenticationFailureKind? authenticationFailure,
  }) = SessionUnauthenticated;

  const factory SessionState.loading({required AppConfig appConfig}) = SessionLoading;

  const factory SessionState.ready({required AppConfig appConfig, required SessionConfiguration configuration}) =
      SessionReady;

  const factory SessionState.loadError({
    required AppConfig appConfig,
    required SessionLoadFailureKind kind,
    @Default([]) List<ConfigurationIssue> issues,
  }) = SessionLoadError;
}

/// Shared read-only projections used by routing and application composition.
extension SessionStateValues on SessionState {
  /// Loaded environment configuration, or null before startup loads it.
  AppConfig? get appConfig => switch (this) {
    SessionBootstrap(:final appConfig) => appConfig,
    SessionUnauthenticated(:final appConfig) => appConfig,
    SessionLoading(:final appConfig) => appConfig,
    SessionReady(:final appConfig) => appConfig,
    SessionLoadError(:final appConfig) => appConfig,
  };

  /// Validated menu and route snapshot, available only in the ready state.
  SessionConfiguration? get configuration => switch (this) {
    SessionReady(:final configuration) => configuration,
    _ => null,
  };
}

/// App-lifetime startup and authentication state, independent of session business data.
@freezed
sealed class BootstrapState with _$BootstrapState {
  const factory BootstrapState.bootstrap({AppConfig? appConfig, StartupStep? activeStep, StartupFailure? failure}) =
      BootstrapInProgress;

  const factory BootstrapState.unauthenticated({
    required AppConfig appConfig,
    AuthenticationFailureKind? authenticationFailure,
  }) = BootstrapUnauthenticated;

  const factory BootstrapState.authenticating({required AppConfig appConfig}) = BootstrapAuthenticating;

  const factory BootstrapState.authenticated({required AppConfig appConfig}) = BootstrapAuthenticated;
}

/// Login-session loading state invalidated on logout or authentication expiry.
@freezed
sealed class LoginSessionState with _$LoginSessionState {
  const factory LoginSessionState.inactive() = LoginSessionInactive;
  const factory LoginSessionState.ready(SessionConfiguration configuration) = LoginSessionReady;
  const factory LoginSessionState.loadError({
    required SessionLoadFailureKind kind,
    @Default([]) List<ConfigurationIssue> issues,
  }) = LoginSessionLoadError;
}

/// Combines bootstrap and session state into one read-only routing projection.
@Riverpod(keepAlive: true)
SessionState sessionView(Ref ref) {
  final bootstrap = ref.watch(bootstrapStoreProvider);
  return switch (bootstrap) {
    BootstrapInProgress(:final appConfig, :final activeStep, :final failure) => SessionState.bootstrap(
      appConfig: appConfig,
      activeStep: activeStep,
      failure: failure,
    ),
    BootstrapUnauthenticated(:final appConfig, :final authenticationFailure) => SessionState.unauthenticated(
      appConfig: appConfig,
      authenticationFailure: authenticationFailure,
    ),
    BootstrapAuthenticating(:final appConfig) => SessionState.loading(appConfig: appConfig),
    BootstrapAuthenticated(:final appConfig) => switch (ref.watch(loginSessionStoreProvider)) {
      AsyncData(value: LoginSessionReady(:final configuration)) => SessionState.ready(
        appConfig: appConfig,
        configuration: configuration,
      ),
      AsyncData(value: LoginSessionLoadError(:final kind, :final issues)) => SessionState.loadError(
        appConfig: appConfig,
        kind: kind,
        issues: issues,
      ),
      _ => SessionState.loading(appConfig: appConfig),
    },
  };
}

/// Captures the active validated snapshot for mounted session consumers.
///
/// Throws [StateError] after the authenticated session has ended.
@riverpod
SessionConfiguration loginSessionConfiguration(Ref ref) {
  // Capture the validated snapshot without watching teardown in a mounted route.
  final session = ref.read(loginSessionStoreProvider);
  if (ref.read(bootstrapStoreProvider) case BootstrapAuthenticated()) {
    if (session case AsyncData(value: LoginSessionReady(:final configuration))) return configuration;
  }
  throw StateError('Login session is no longer active.');
}

/// App-lifetime owner of startup and authentication.
@Riverpod(keepAlive: true)
final class BootstrapStore extends _$BootstrapStore {
  int _generation = 0;
  Future<void>? _bootstrapRun;
  Future<bool>? _logoutRun;
  Future<void>? _expiryRun;

  /// Changes whenever an authentication attempt or login session ends.
  int authenticationGeneration() => _generation;

  @override
  BootstrapState build() => const BootstrapState.bootstrap();

  AuthenticationService _authenticationService(AppConfig configuration) =>
      ref.read(startupAuthenticationServiceProvider(configuration));

  /// Runs startup once at a time, sharing completion with concurrent callers.
  Future<void> bootstrap() => _bootstrapRun ??= _runBootstrap().whenComplete(() => _bootstrapRun = null);

  /// Starts an explicit retry of startup after a reported failure.
  Future<void> retryBootstrap() => bootstrap();

  /// Clears recoverable authentication state and retries the failed bootstrap.
  Future<void> signOutAfterBootstrapFailure() async {
    if (state case BootstrapInProgress(
      failure: StartupFailure(step: StartupStep.authenticationRestore, canSignOut: true),
    )) {
      try {
        await _authenticationService(state.appConfig!).signOut();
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
    if (state is! BootstrapInProgress) return;
    final generation = ++_generation;
    AppConfig? configuration;
    var activeStep = StartupStep.environmentConfiguration;

    Future<T> execute<T>(StartupStep step, Future<T> Function() operation) async {
      activeStep = step;
      state = BootstrapState.bootstrap(appConfig: configuration, activeStep: step);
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
      // Make the loaded configuration available to other app dependencies.
      state = BootstrapState.bootstrap(appConfig: configuration);
      authentication = await execute(StartupStep.authenticationRestore, () async {
        final service = _authenticationService(configuration!);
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
      state = BootstrapState.bootstrap(appConfig: configuration, failure: failure);
      return;
    }

    if (authentication is AuthenticationSignedIn) {
      state = BootstrapState.authenticated(appConfig: configuration!);
    } else {
      state = BootstrapState.unauthenticated(appConfig: configuration!);
    }
  }

  /// Starts sign-in from the unauthenticated state and opens a session on success.
  Future<void> authenticate() async {
    if (state is! BootstrapUnauthenticated || _logoutRun != null || _expiryRun != null) return;
    final appConfig = (state as BootstrapUnauthenticated).appConfig;
    final generation = ++_generation;
    state = BootstrapState.authenticating(appConfig: appConfig);
    try {
      await _authenticationService(appConfig).signIn();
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
    if (generation == _generation) state = BootstrapState.authenticated(appConfig: appConfig);
  }

  /// Signs out and reports whether SDK logout completed; failure keeps the session active.
  Future<bool> logout() async {
    if (_expiryRun case final expiry?) {
      await expiry;
      return true;
    }
    return _logoutRun ??= _signOut().whenComplete(() => _logoutRun = null);
  }

  /// Clears SDK credentials and tears down an expired session.
  Future<void> authenticationExpired() => _expiryRun ??= _expireSession().whenComplete(() => _expiryRun = null);

  AppConfig? get _currentConfig => switch (state) {
    BootstrapAuthenticated(:final appConfig) ||
    BootstrapUnauthenticated(:final appConfig) ||
    BootstrapAuthenticating(:final appConfig) => appConfig,
    BootstrapInProgress(:final appConfig) => appConfig,
  };

  Future<bool> _signOut() async {
    final appConfig = _currentConfig;
    if (appConfig == null) return true;
    try {
      await _authenticationService(appConfig).signOut();
    } on Object catch (error, stackTrace) {
      ref.read(appLoggerProvider).error(AppLogEvent.authenticationAdapterFailed, error, stackTrace);
      return false;
    }
    _generation++;
    state = BootstrapState.unauthenticated(appConfig: appConfig);
    return true;
  }

  Future<void> _expireSession() async {
    if (_logoutRun case final logout?) await logout;
    if (state is BootstrapUnauthenticated) return;
    final appConfig = _currentConfig;
    if (appConfig == null) return;
    _generation++;
    state = BootstrapState.unauthenticated(appConfig: appConfig);
    try {
      await _authenticationService(appConfig).clearCredentials();
    } on Object catch (error, stackTrace) {
      ref.read(appLoggerProvider).error(AppLogEvent.authenticationAdapterFailed, error, stackTrace);
    }
  }
}

/// Login-session owner of the validated immutable route/menu snapshot.
@Riverpod(keepAlive: true)
final class LoginSessionStore extends _$LoginSessionStore {
  @override
  Future<LoginSessionState> build() async {
    final bootstrap = ref.watch(bootstrapStoreProvider);
    if (bootstrap is! BootstrapAuthenticated) {
      return const LoginSessionState.inactive();
    }
    try {
      final repository = ref.read(sessionRepositoryProvider(bootstrap.appConfig));
      final configuration = (await repository.loadConfiguration()).immutableCopy();
      final issues = SessionConfigurationValidator.validate(
        configuration,
        supportedScreenIds: {BusinessScreenIds.logisticsHub, BusinessScreenIds.logisticsWork},
        supportedWorkflowIdsByScreenId: {
          BusinessScreenIds.logisticsHub: {for (final workflow in LogisticsWorkflow.values) workflow.name},
          BusinessScreenIds.logisticsWork: {for (final workflow in LogisticsWorkflow.values) workflow.name},
        },
      );
      return issues.isEmpty
          ? LoginSessionState.ready(configuration)
          : LoginSessionState.loadError(kind: SessionLoadFailureKind.invalidConfiguration, issues: issues);
    } on Object catch (error, stackTrace) {
      if (ref.mounted) ref.read(appLoggerProvider).error(AppLogEvent.startupStepFailed, error, stackTrace);
      return const LoginSessionState.loadError(kind: SessionLoadFailureKind.unavailable);
    }
  }

  /// Starts an explicit reload of the current authenticated snapshot.
  void retrySessionLoad() => ref.invalidateSelf();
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
