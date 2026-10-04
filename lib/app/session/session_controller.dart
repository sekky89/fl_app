import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/config/app_config.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/domain/auth/authentication.dart';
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

/// Typed startup failure with retry and sign-out capabilities for the splash view.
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

/// Presentation and routing status projected from the two state owners.
enum SessionStatus {
  /// Startup is pending or failed before login.
  splash,

  /// Configuration is available and sign-in is required.
  unauthenticated,

  /// Authentication or session loading is in progress.
  loading,

  /// The validated session snapshot is available.
  ready,

  /// Session loading or snapshot validation failed.
  configurationError,
}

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
  /// Presentation status corresponding to this session projection.
  SessionStatus get status => switch (this) {
    SessionSplash() => SessionStatus.splash,
    SessionUnauthenticated() => SessionStatus.unauthenticated,
    SessionLoading() => SessionStatus.loading,
    SessionReady() => SessionStatus.ready,
    SessionLoadError() => SessionStatus.configurationError,
  };

  /// Loaded environment configuration, or null before startup loads it.
  AppConfig? get appConfig => switch (this) {
    SessionSplash(:final appConfig) => appConfig,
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
  const factory BootstrapState.splash({AppConfig? appConfig, StartupStep? activeStep, StartupFailure? failure}) =
      BootstrapSplash;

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
  const factory LoginSessionState.loading() = LoginSessionLoading;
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
    BootstrapAuthenticated(:final appConfig) => switch (ref.watch(loginSessionStoreProvider)) {
      LoginSessionLoading() => SessionState.loading(appConfig: appConfig),
      LoginSessionReady(:final configuration) => SessionState.ready(appConfig: appConfig, configuration: configuration),
      LoginSessionLoadError(:final kind, :final issues) => SessionState.loadError(
        appConfig: appConfig,
        kind: kind,
        issues: issues,
      ),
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
    if (session case LoginSessionReady(:final configuration)) return configuration;
  }
  throw StateError('Login session is no longer active.');
}

/// App-lifetime owner of startup and authentication.
@Riverpod(keepAlive: true)
final class BootstrapStore extends _$BootstrapStore {
  int _generation = 0;
  bool _bootstrapAttempted = false;
  Future<void>? _bootstrapRun;
  Future<void>? _terminationRun;

  @override
  BootstrapState build() => const BootstrapState.splash();

  AuthenticationService _authenticationService(AppConfig configuration) =>
      ref.read(startupAuthenticationServiceResolverProvider)(configuration);

  /// Runs startup once at a time, sharing completion with concurrent callers.
  Future<void> bootstrap() => _bootstrapRun ??= _runBootstrap().whenComplete(() => _bootstrapRun = null);

  /// Starts an explicit retry of startup after a reported failure.
  Future<void> retryBootstrap() => bootstrap();

  /// Clears recoverable authentication state and retries the failed bootstrap.
  Future<void> signOutAfterBootstrapFailure() async {
    if (state case BootstrapSplash(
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
      // Make the loaded configuration available to other app dependencies.
      state = BootstrapState.splash(appConfig: configuration);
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
      state = BootstrapState.splash(appConfig: configuration, failure: failure);
      return;
    }

    if (authentication is AuthenticationSignedIn) {
      await _openSession(configuration!, generation);
    } else {
      state = BootstrapState.unauthenticated(appConfig: configuration!);
    }
  }

  /// Starts sign-in from the unauthenticated state and opens a session on success.
  Future<void> authenticate() async {
    if (state is! BootstrapUnauthenticated || _terminationRun != null) return;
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
    if (generation == _generation) await _openSession(appConfig, generation);
  }

  Future<void> _openSession(AppConfig appConfig, int generation) async {
    state = BootstrapState.authenticated(appConfig: appConfig);
    await ref.read(loginSessionStoreProvider.notifier).load();
    if (generation != _generation) return;
  }

  /// Signs out and tears down the current session, coalescing concurrent requests.
  Future<void> logout() => _terminationRun ??= _endSession(signOut: true).whenComplete(() => _terminationRun = null);

  /// Tears down expired session state without issuing an additional sign-out.
  Future<void> authenticationExpired() =>
      _terminationRun ??= _endSession(signOut: false).whenComplete(() => _terminationRun = null);

  Future<void> _endSession({required bool signOut}) async {
    _generation++;
    final ending = state;
    if (ending case BootstrapAuthenticated(:final appConfig)) {
      final current = ref.read(loginSessionStoreProvider);
      state = BootstrapState.unauthenticated(appConfig: appConfig);
      try {
        if (signOut) await _authenticationService(appConfig).signOut();
        if (current case LoginSessionReady(:final configuration)) {
          await ref.read(sessionTerminationProvider)(configuration.currentUser.userId);
        }
      } finally {
        ref.invalidate(loginSessionStoreProvider);
      }
    } else if (ending case BootstrapUnauthenticated(:final appConfig)) {
      if (signOut) await _authenticationService(appConfig).signOut();
      state = BootstrapState.unauthenticated(appConfig: appConfig);
    } else if (ending case BootstrapAuthenticating(:final appConfig)) {
      if (signOut) await _authenticationService(appConfig).signOut();
      state = BootstrapState.unauthenticated(appConfig: appConfig);
    } else if (ending case BootstrapSplash(:final appConfig) when appConfig != null) {
      if (signOut) await _authenticationService(appConfig).signOut();
      state = BootstrapState.unauthenticated(appConfig: appConfig);
    }
  }
}

/// Login-session owner of the validated immutable route/menu snapshot.
@Riverpod(keepAlive: true)
final class LoginSessionStore extends _$LoginSessionStore {
  Future<void>? _loadRun;
  int _generation = 0;

  @override
  LoginSessionState build() {
    // Riverpod can rebuild a retained Notifier on invalidate. Its pending work
    // belongs to the previous session even when the Notifier object is reused.
    _generation++;
    _loadRun = null;
    ref.onDispose(() => _generation++);
    return const LoginSessionState.loading();
  }

  /// Loads and validates one immutable session snapshot, sharing concurrent work.
  Future<void> load() {
    final generation = _generation;
    return _loadRun ??= _runLoad(generation).whenComplete(() {
      if (generation == _generation) _loadRun = null;
    });
  }

  /// Starts an explicit retry of loading the active session snapshot.
  Future<void> retrySessionLoad() => load();

  Future<void> _runLoad(int generation) async {
    state = const LoginSessionState.loading();
    try {
      final bootstrap = ref.read(bootstrapStoreProvider);
      if (bootstrap is! BootstrapAuthenticated) return;
      final repository = ref.read(sessionRepositoryResolverProvider)(bootstrap.appConfig);
      final configuration = (await repository.loadConfiguration()).immutableCopy();
      if (!ref.mounted || generation != _generation || !_isActive) return;
      final issues = SessionConfigurationValidator.validate(
        configuration,
        supportedScreenIds: WorkflowScreen.values.map((screen) => screen.screenId).toSet(),
      );
      state = issues.isEmpty
          ? LoginSessionState.ready(configuration)
          : LoginSessionState.loadError(kind: SessionLoadFailureKind.invalidConfiguration, issues: issues);
    } on Object catch (error, stackTrace) {
      if (!ref.mounted || generation != _generation || !_isActive) return;
      ref.read(appLoggerProvider).error(AppLogEvent.startupStepFailed, error, stackTrace);
      state = const LoginSessionState.loadError(kind: SessionLoadFailureKind.unavailable);
    }
  }

  bool get _isActive => switch (ref.read(bootstrapStoreProvider)) {
    BootstrapAuthenticated() => true,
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
