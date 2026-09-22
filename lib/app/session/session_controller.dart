import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/session/login_session_id.dart';
import 'package:fl_app/app/startup/startup_controller.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/session/business_screen_id.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/domain/session/session_configuration_validator.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session_controller.freezed.dart';
part 'session_controller.g.dart';

enum SessionStatus { splash, unauthenticated, loading, ready, configurationError }

@freezed
sealed class SessionState with _$SessionState {
  const factory SessionState.splash({
    @Default(SessionStatus.splash) SessionStatus status,
    LoginSessionId? sessionId,
    SessionConfiguration? configuration,
    @Default([]) List<ConfigurationIssue> issues,
  }) = SessionSplash;

  const factory SessionState.unauthenticated({
    @Default(SessionStatus.unauthenticated) SessionStatus status,
    LoginSessionId? sessionId,
    SessionConfiguration? configuration,
    @Default([]) List<ConfigurationIssue> issues,
  }) = SessionUnauthenticated;

  const factory SessionState.loading({
    @Default(SessionStatus.loading) SessionStatus status,
    LoginSessionId? sessionId,
    SessionConfiguration? configuration,
    @Default([]) List<ConfigurationIssue> issues,
  }) = SessionLoading;

  const factory SessionState.ready(
    LoginSessionId sessionId,
    SessionConfiguration configuration, {
    @Default(SessionStatus.ready) SessionStatus status,
    @Default([]) List<ConfigurationIssue> issues,
  }) = SessionReady;

  const factory SessionState.configurationError(
    List<ConfigurationIssue> issues, {
    @Default(SessionStatus.configurationError) SessionStatus status,
    LoginSessionId? sessionId,
    SessionConfiguration? configuration,
  }) = SessionConfigurationError;
}

@riverpod
SessionConfiguration loginSessionConfiguration(Ref ref, LoginSessionId id) {
  // Capture the immutable session snapshot once. Watching the app-session
  // provider here would rebuild this still-mounted route subtree during logout
  // before GoRouter has removed it.
  final state = ref.read(sessionControllerProvider);
  if (state.status != SessionStatus.ready || state.sessionId != id || state.configuration == null) {
    throw StateError('Login session ${id.value} is no longer active.');
  }
  return state.configuration!;
}

@Riverpod(keepAlive: true)
final class SessionController extends _$SessionController {
  int _generation = 0;
  Future<void>? _bootstrapRun;
  Future<void>? _terminationRun;

  @override
  SessionState build() => const SessionState.splash();

  Future<void> bootstrap() => _bootstrapRun ??= _runBootstrap().whenComplete(() => _bootstrapRun = null);

  Future<void> retryBootstrap() => bootstrap();

  Future<void> signOutAfterBootstrapFailure() async {
    if (state.status != SessionStatus.splash) return;
    final signedOut = await ref.read(startupControllerProvider.notifier).signOutAfterAuthenticationFailure();
    if (signedOut) await bootstrap();
  }

  Future<void> login() async {
    if (state.status == SessionStatus.loading) return;
    final generation = ++_generation;
    state = const SessionState.loading();
    try {
      ref.read(sessionActivationProvider)();
      final configuration = (await ref.read(loadSessionConfigurationUseCaseProvider).execute()).immutableCopy();
      if (generation != _generation) return;
      final issues = SessionConfigurationValidator.validate(
        configuration,
        supportedScreenIds: BusinessScreenIds.values,
      );
      state = issues.isEmpty
          ? SessionState.ready(LoginSessionId(ref.read(uuidProvider).v4()), configuration)
          : SessionState.configurationError(issues);
    } on Object {
      if (generation != _generation) return;
      state = const SessionState.configurationError([]);
    }
  }

  /// Opens Auth0 Universal Login, then builds the login-session snapshot.
  Future<void> authenticate() async {
    if (state.status == SessionStatus.loading) return;
    state = const SessionState.loading();
    try {
      await ref.read(startupAuthenticationServiceProvider).signIn();
    } on AuthenticationException {
      state = const SessionState.unauthenticated();
      return;
    }
    state = const SessionState.unauthenticated();
    await login();
  }

  Future<void> _runBootstrap() async {
    if (state.status != SessionStatus.splash) return;
    final startup = ref.read(startupControllerProvider.notifier);
    if (ref.read(startupControllerProvider).phase == StartupPhase.idle) {
      await Future<void>.delayed(ref.read(splashDelayProvider));
    }
    await startup.start();
    if (state.status != SessionStatus.splash) return;
    final startupState = ref.read(startupControllerProvider);
    if (startupState.phase != StartupPhase.succeeded) return;
    switch (startupState.authentication) {
      case AuthenticationSignedIn():
        await login();
      case AuthenticationSignedOut() || AuthenticationExpired() || null:
        state = const SessionState.unauthenticated();
    }
  }

  Future<void> logout() => _terminationRun ??= _endSession(signOut: true).whenComplete(() => _terminationRun = null);

  /// Forced session teardown bypasses page-level dirty guards.
  Future<void> authenticationExpired() =>
      _terminationRun ??= _endSession(signOut: false).whenComplete(() => _terminationRun = null);

  Future<void> _endSession({required bool signOut}) async {
    _generation++;
    final ending = state;
    if (signOut) await ref.read(startupAuthenticationServiceProvider).signOut();
    if (ending.status == SessionStatus.ready) {
      await ref.read(sessionTerminationProvider)(ending.sessionId!, ending.configuration!.currentUser.userId);
    }
    state = const SessionState.unauthenticated();
  }
}
