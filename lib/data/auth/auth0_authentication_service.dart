import 'dart:async';

import 'package:clock/clock.dart';
import 'package:fl_app/data/auth/auth0_client.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/observability/app_observability.dart';

/// Normalizes Auth0 lifecycle and credentials into the app authentication contract.
final class Auth0AuthenticationService implements AuthenticationService, AccessTokenProvider {
  Auth0AuthenticationService({
    required this.client,
    this.clock = const Clock(),
    this.expiryLeeway = const Duration(seconds: 30),
    this.logger,
  });

  final Auth0Client client;
  final Clock clock;
  final Duration expiryLeeway;
  final AppLogger? logger;
  final _stateChanges = StreamController<AuthenticationState>.broadcast();

  AuthenticationState _currentState = const AuthenticationSignedOut();

  @override
  AuthenticationState get currentState => _currentState;

  @override
  Stream<AuthenticationState> get stateChanges => _stateChanges.stream;

  @override
  Future<AuthenticationState> restore() async {
    logger?.info(AppLogEvent.authenticationRestoreStarted);
    try {
      final credentials = await client.restore();
      if (credentials == null) return _transition(const AuthenticationSignedOut());
      if (!_isUsable(credentials)) return _transition(const AuthenticationExpired());
      return _transition(_signedIn(credentials));
    } on Auth0ClientException catch (error, stackTrace) {
      if (error.kind == Auth0ClientFailureKind.noCredentials) {
        return _transition(const AuthenticationSignedOut());
      }
      if (error.kind == Auth0ClientFailureKind.expired) {
        return _transition(const AuthenticationExpired());
      }
      _logAdapterFailure(error, stackTrace);
      throw _normalize(error);
    }
  }

  @override
  Future<AuthenticationSignedIn> signIn() async {
    try {
      final credentials = await client.signIn();
      if (!_isUsable(credentials)) {
        _transition(const AuthenticationExpired());
        throw const AuthenticationException(AuthenticationFailureKind.unavailable, code: 'expired_credentials');
      }
      final state = _signedIn(credentials);
      _transition(state);
      return state;
    } on Auth0ClientException catch (error, stackTrace) {
      _logAdapterFailure(error, stackTrace);
      throw _normalize(error);
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await client.signOut();
    } on Auth0ClientException catch (error, stackTrace) {
      // Keep the current state: remote logout and local credential clearing did not complete.
      _logAdapterFailure(error, stackTrace);
      throw _normalize(error);
    }
    _transition(const AuthenticationSignedOut());
  }

  @override
  Future<String?> accessToken({bool forceRefresh = false}) async {
    if (_currentState is! AuthenticationSignedIn) return null;

    try {
      final credentials = await client.credentials(forceRefresh: forceRefresh);
      if (credentials == null || !_isUsable(credentials)) {
        _transition(const AuthenticationExpired());
        return null;
      }
      _transition(_signedIn(credentials));
      return credentials.accessToken;
    } on Auth0ClientException catch (error, stackTrace) {
      if (error.kind == Auth0ClientFailureKind.noCredentials || error.kind == Auth0ClientFailureKind.expired) {
        _transition(const AuthenticationExpired());
        return null;
      }
      _logAdapterFailure(error, stackTrace);
      throw _normalize(error);
    }
  }

  Future<void> dispose() => _stateChanges.close();

  bool _isUsable(Auth0CredentialSnapshot credentials) {
    if (credentials.userId.trim().isEmpty || credentials.accessToken.isEmpty) return false;
    return credentials.expiresAt.isAfter(clock.now().toUtc().add(expiryLeeway));
  }

  AuthenticationSignedIn _signedIn(Auth0CredentialSnapshot credentials) =>
      AuthenticationSignedIn(AuthenticatedUser(userId: credentials.userId, displayName: credentials.displayName));

  T _transition<T extends AuthenticationState>(T next) {
    _currentState = next;
    _stateChanges.add(next);
    logger?.info(switch (next) {
      AuthenticationSignedIn() => AppLogEvent.authenticationSignedIn,
      AuthenticationSignedOut() => AppLogEvent.authenticationSignedOut,
      AuthenticationExpired() => AppLogEvent.authenticationExpired,
    });
    return next;
  }

  void _logAdapterFailure(Auth0ClientException error, StackTrace stackTrace) {
    logger?.error(
      AppLogEvent.authenticationAdapterFailed,
      error,
      stackTrace,
      context: AppLogContext(
        attributes: {
          'failureKind': error.kind.name,
          ...?error.code == null ? null : {'code': error.code!},
        },
      ),
    );
  }

  AuthenticationException _normalize(Auth0ClientException error) => AuthenticationException(switch (error.kind) {
    Auth0ClientFailureKind.cancelled => AuthenticationFailureKind.cancelled,
    Auth0ClientFailureKind.network => AuthenticationFailureKind.network,
    Auth0ClientFailureKind.invalidConfiguration => AuthenticationFailureKind.invalidConfiguration,
    Auth0ClientFailureKind.unavailable => AuthenticationFailureKind.unavailable,
    Auth0ClientFailureKind.noCredentials || Auth0ClientFailureKind.expired => AuthenticationFailureKind.unavailable,
    Auth0ClientFailureKind.unknown => AuthenticationFailureKind.unknown,
  }, code: error.code);
}
