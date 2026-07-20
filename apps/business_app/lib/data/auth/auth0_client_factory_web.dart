import 'package:auth0_flutter/auth0_flutter_web.dart';
import 'package:auth0_flutter_platform_interface/auth0_flutter_platform_interface.dart' show CacheMode, Credentials;
import 'package:fl_app/data/auth/auth0_client.dart';
import 'package:fl_app/data/auth/auth0_configuration.dart';

Auth0Client createPlatformAuth0Client(Auth0Configuration configuration) => WebAuth0Client(configuration);

final class WebAuth0Client implements Auth0Client {
  WebAuth0Client(this._configuration)
    : _auth0 = Auth0Web(_configuration.domain, _configuration.clientId, redirectUrl: _configuration.webRedirectUrl);

  final Auth0Configuration _configuration;
  final Auth0Web _auth0;
  Future<Credentials?>? _initialization;

  @override
  Future<Auth0CredentialSnapshot?> restore() async {
    try {
      final initial = await (_initialization ??= _auth0.onLoad(
        audience: _configuration.audience,
        scopes: _configuration.scopes,
        useRefreshTokens: true,
      ));
      if (initial != null) return _snapshot(initial);
      if (!await _auth0.hasValidCredentials()) return null;
      return _snapshot(await _auth0.credentials(audience: _configuration.audience, scopes: _configuration.scopes));
    } on WebException catch (error) {
      throw _failure(error);
    } on Auth0ClientException {
      rethrow;
    } on Object {
      throw const Auth0ClientException(Auth0ClientFailureKind.unknown);
    }
  }

  @override
  Future<Auth0CredentialSnapshot> signIn() async {
    try {
      await (_initialization ??= _auth0.onLoad(
        audience: _configuration.audience,
        scopes: _configuration.scopes,
        useRefreshTokens: true,
      ));
      final credentials = await _auth0.loginWithPopup(audience: _configuration.audience, scopes: _configuration.scopes);
      return _snapshot(credentials);
    } on WebException catch (error) {
      throw _failure(error);
    } on Auth0ClientException {
      rethrow;
    } on Object {
      throw const Auth0ClientException(Auth0ClientFailureKind.unknown);
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _auth0.logout(returnToUrl: _configuration.webReturnToUrl);
    } on WebException catch (error) {
      throw _failure(error);
    } on Auth0ClientException {
      rethrow;
    } on Object {
      throw const Auth0ClientException(Auth0ClientFailureKind.unknown);
    }
  }

  @override
  Future<Auth0CredentialSnapshot?> credentials({bool forceRefresh = false}) async {
    try {
      await (_initialization ??= _auth0.onLoad(
        audience: _configuration.audience,
        scopes: _configuration.scopes,
        useRefreshTokens: true,
      ));
      if (!await _auth0.hasValidCredentials()) return null;
      return _snapshot(
        await _auth0.credentials(
          audience: _configuration.audience,
          scopes: _configuration.scopes,
          cacheMode: forceRefresh ? CacheMode.off : CacheMode.on,
        ),
      );
    } on WebException catch (error) {
      throw _failure(error);
    } on Auth0ClientException {
      rethrow;
    } on Object {
      throw const Auth0ClientException(Auth0ClientFailureKind.unknown);
    }
  }

  Auth0CredentialSnapshot _snapshot(Credentials credentials) {
    final user = credentials.user;
    return Auth0CredentialSnapshot(
      userId: user.sub,
      displayName: user.name ?? user.preferredUsername ?? user.nickname ?? user.email ?? user.sub,
      accessToken: credentials.accessToken,
      expiresAt: credentials.expiresAt.toUtc(),
    );
  }

  Auth0ClientException _failure(WebException error) {
    final code = error.code.toUpperCase();
    final kind = switch (code) {
      'POPUP_CLOSED' => Auth0ClientFailureKind.cancelled,
      'TIMEOUT' || 'NETWORK_ERROR' => Auth0ClientFailureKind.network,
      'LOGIN_REQUIRED' || 'MISSING_REFRESH_TOKEN' => Auth0ClientFailureKind.expired,
      'INVALID_CONFIGURATION' => Auth0ClientFailureKind.invalidConfiguration,
      _ => Auth0ClientFailureKind.unknown,
    };
    return Auth0ClientException(kind, code: error.code);
  }
}
