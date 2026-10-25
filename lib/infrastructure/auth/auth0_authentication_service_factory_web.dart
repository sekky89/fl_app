import 'package:auth0_flutter/auth0_flutter_web.dart';
import 'package:auth0_flutter_platform_interface/auth0_flutter_platform_interface.dart' show CacheMode, Credentials;
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/infrastructure/auth/auth0_authentication_service.dart';
import 'package:fl_app/infrastructure/auth/auth0_configuration.dart';

/// Composes authentication using this platform implementation.
Auth0AuthenticationService createPlatformAuth0AuthenticationService(
  Auth0Configuration configuration, {
  AppLogger? logger,
}) {
  final auth0 = Auth0Web(configuration.domain, configuration.clientId, redirectUrl: configuration.webRedirectUrl);
  Future<Credentials?>? initialization;

  Future<Credentials?> initialize() => initialization ??= auth0.onLoad(
    audience: configuration.audience,
    scopes: configuration.scopes,
    useRefreshTokens: true,
  );

  return Auth0AuthenticationService(
    restoreCredentials: () => _runSdk(() async {
      final initial = await initialize();
      if (initial != null) return initial;
      if (!await auth0.hasValidCredentials()) return null;
      return await auth0.credentials(audience: configuration.audience, scopes: configuration.scopes);
    }),
    signInCredentials: () => _runSdk(() async {
      await initialize();
      return await auth0.loginWithPopup(audience: configuration.audience, scopes: configuration.scopes);
    }),
    signOutSdk: () => _runSdk(() => auth0.logout(returnToUrl: configuration.webReturnToUrl)),
    // The Web SDK exposes logout as its cache-clearing operation.
    clearCredentialsSdk: () => _runSdk(() => auth0.logout(returnToUrl: configuration.webReturnToUrl)),
    readCredentials: () => _runSdk(() async {
      await initialize();
      if (!await auth0.hasValidCredentials()) return null;
      return await auth0.credentials(
        audience: configuration.audience,
        scopes: configuration.scopes,
        cacheMode: CacheMode.on,
      );
    }),
    renewCredentials: () => _runSdk(() async {
      await initialize();
      return await auth0.credentials(
        audience: configuration.audience,
        scopes: configuration.scopes,
        cacheMode: CacheMode.off,
      );
    }),
    logger: logger,
  );
}

Future<T> _runSdk<T>(Future<T> Function() operation) async {
  try {
    return await operation();
  } on WebException catch (error) {
    final kind = switch (error.code.toUpperCase()) {
      'POPUP_CLOSED' => AuthenticationFailureKind.cancelled,
      'TIMEOUT' || 'NETWORK_ERROR' => AuthenticationFailureKind.network,
      'LOGIN_REQUIRED' || 'MISSING_REFRESH_TOKEN' => AuthenticationFailureKind.expired,
      'INVALID_CONFIGURATION' => AuthenticationFailureKind.invalidConfiguration,
      _ => AuthenticationFailureKind.unknown,
    };
    throw AuthenticationException(kind, code: error.code);
  } on AuthenticationException {
    rethrow;
  } on Object {
    throw const AuthenticationException(AuthenticationFailureKind.unknown);
  }
}
