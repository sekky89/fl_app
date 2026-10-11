import 'package:auth0_flutter_platform_interface/auth0_flutter_platform_interface.dart' show Credentials;
import 'package:clock/clock.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/observability/app_observability.dart';

/// Adapts platform Auth0 operations to the application's authentication contract.
final class Auth0AuthenticationService implements AuthenticationService {
  /// Composes SDK credential operations with an injectable expiry clock.
  Auth0AuthenticationService({
    required this.restoreCredentials,
    required this.signInCredentials,
    required this.signOutSdk,
    required this.clearCredentialsSdk,
    required this.readCredentials,
    required this.renewCredentials,
    this.clock = const Clock(),
    this.expiryLeeway = const Duration(seconds: 30),
    this.logger,
  });

  /// SDK operation restoring persisted credentials when available.
  final Future<Credentials?> Function() restoreCredentials;

  /// SDK operation performing interactive sign-in.
  final Future<Credentials> Function() signInCredentials;

  /// SDK operation ending authentication.
  final Future<void> Function() signOutSdk;

  /// SDK operation removing cached credentials after authentication rejection.
  final Future<void> Function() clearCredentialsSdk;

  /// SDK operation reading current credentials without app-level token storage.
  final Future<Credentials?> Function() readCredentials;

  /// SDK operation that replaces cached credentials even before token expiry.
  final Future<Credentials> Function() renewCredentials;

  /// Time source used to evaluate credential expiry.
  final Clock clock;

  /// Minimum remaining credential lifetime required for a usable session.
  final Duration expiryLeeway;

  /// Optional application event logger.
  final AppLogger? logger;

  AuthenticationState _currentState = const AuthenticationSignedOut();
  Future<String?>? _refreshRun;

  @override
  Future<AuthenticationState> restore() async {
    logger?.info(AppLogEvent.authenticationRestoreStarted);
    try {
      final credentials = await restoreCredentials();
      if (credentials == null) return _transition(const AuthenticationSignedOut());
      if (!_isUsable(credentials)) return _transition(const AuthenticationExpired());
      return _transition(_signedIn(credentials));
    } on AuthenticationException catch (error, stackTrace) {
      if (error.kind == AuthenticationFailureKind.expired) {
        return _transition(const AuthenticationExpired());
      }
      _logAdapterFailure(error, stackTrace);
      rethrow;
    }
  }

  @override
  Future<AuthenticationSignedIn> signIn() async {
    try {
      final credentials = await signInCredentials();
      if (!_isUsable(credentials)) {
        _transition(const AuthenticationExpired());
        throw const AuthenticationException(AuthenticationFailureKind.unavailable, code: 'expired_credentials');
      }
      return _transition(_signedIn(credentials));
    } on AuthenticationException catch (error, stackTrace) {
      _logAdapterFailure(error, stackTrace);
      rethrow;
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await signOutSdk();
    } on AuthenticationException catch (error, stackTrace) {
      // A failed SDK logout may leave locally stored credentials intact.
      _logAdapterFailure(error, stackTrace);
      rethrow;
    }
    _transition(const AuthenticationSignedOut());
  }

  @override
  Future<void> clearCredentials() async {
    try {
      await clearCredentialsSdk();
      _transition(const AuthenticationSignedOut());
    } on AuthenticationException catch (error, stackTrace) {
      _logAdapterFailure(error, stackTrace);
      rethrow;
    }
  }

  @override
  Future<String?> accessToken() async {
    if (_currentState is! AuthenticationSignedIn) return null;
    try {
      final credentials = await readCredentials();
      if (credentials == null || !_isUsable(credentials)) {
        _transition(const AuthenticationExpired());
        return null;
      }
      _transition(_signedIn(credentials));
      return credentials.accessToken;
    } on AuthenticationException catch (error, stackTrace) {
      if (error.kind == AuthenticationFailureKind.expired) {
        _transition(const AuthenticationExpired());
        return null;
      }
      _logAdapterFailure(error, stackTrace);
      rethrow;
    }
  }

  @override
  Future<String?> refreshAccessToken() => _refreshRun ??= _renewAccessToken().whenComplete(() => _refreshRun = null);

  Future<String?> _renewAccessToken() async {
    if (_currentState is! AuthenticationSignedIn) return null;
    try {
      final credentials = await renewCredentials();
      if (!_isUsable(credentials)) {
        _transition(const AuthenticationExpired());
        return null;
      }
      _transition(_signedIn(credentials));
      return credentials.accessToken;
    } on AuthenticationException catch (error, stackTrace) {
      if (error.kind == AuthenticationFailureKind.expired) {
        _transition(const AuthenticationExpired());
        return null;
      }
      _logAdapterFailure(error, stackTrace);
      rethrow;
    }
  }

  bool _isUsable(Credentials credentials) =>
      credentials.user.sub.trim().isNotEmpty &&
      credentials.accessToken.isNotEmpty &&
      credentials.expiresAt.toUtc().isAfter(clock.now().toUtc().add(expiryLeeway));

  AuthenticationSignedIn _signedIn(Credentials credentials) {
    final user = credentials.user;
    return AuthenticationSignedIn(
      AuthenticatedUser(
        userId: user.sub,
        displayName: user.name ?? user.preferredUsername ?? user.nickname ?? user.email ?? user.sub,
      ),
    );
  }

  T _transition<T extends AuthenticationState>(T next) {
    _currentState = next;
    logger?.info(switch (next) {
      AuthenticationSignedIn() => AppLogEvent.authenticationSignedIn,
      AuthenticationSignedOut() => AppLogEvent.authenticationSignedOut,
      AuthenticationExpired() => AppLogEvent.authenticationExpired,
    });
    return next;
  }

  void _logAdapterFailure(AuthenticationException error, StackTrace stackTrace) {
    logger?.error(
      AppLogEvent.authenticationAdapterFailed,
      error,
      stackTrace,
      context: AppLogContext(attributes: {'failureKind': error.kind.name, if (error.code != null) 'code': error.code!}),
    );
  }
}
