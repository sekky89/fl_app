import 'dart:io';

import 'package:auth0_flutter/auth0_flutter.dart';
import 'package:fl_app/data/auth/auth0_client.dart';
import 'package:fl_app/data/auth/auth0_configuration.dart';
import 'package:flutter/services.dart';

Auth0Client createPlatformAuth0Client(Auth0Configuration configuration) {
  if (!Platform.isAndroid && !Platform.isIOS && !Platform.isMacOS) return const _UnsupportedIoAuth0Client();
  return NativeAuth0Client(configuration);
}

final class NativeAuth0Client implements Auth0Client {
  NativeAuth0Client(this._configuration) : _auth0 = Auth0(_configuration.domain, _configuration.clientId);

  static const _minimumTtlSeconds = 30;

  final Auth0Configuration _configuration;
  final Auth0 _auth0;

  @override
  Future<Auth0CredentialSnapshot?> restore() async {
    try {
      final manager = _auth0.credentialsManager;
      if (!await manager.hasValidCredentials(minTtl: _minimumTtlSeconds)) return null;
      return _snapshot(await manager.credentials(minTtl: _minimumTtlSeconds));
    } on CredentialsManagerException catch (error) {
      if (error.isNoCredentialsFound) return null;
      throw _credentialsFailure(error);
    } on MissingPluginException {
      throw const Auth0ClientException(Auth0ClientFailureKind.unavailable, code: 'missing_plugin');
    } on PlatformException catch (error) {
      throw Auth0ClientException(Auth0ClientFailureKind.unavailable, code: error.code);
    } on Auth0ClientException {
      rethrow;
    } on Object {
      throw const Auth0ClientException(Auth0ClientFailureKind.unknown);
    }
  }

  @override
  Future<Auth0CredentialSnapshot> signIn() async {
    try {
      final credentials = await _auth0.webAuthentication().login(
        audience: _configuration.audience,
        scopes: _configuration.scopes,
        useHTTPS: _configuration.useHttpsCallback,
      );
      return _snapshot(credentials);
    } on WebAuthenticationException catch (error) {
      throw _webAuthenticationFailure(error);
    } on MissingPluginException {
      throw const Auth0ClientException(Auth0ClientFailureKind.unavailable, code: 'missing_plugin');
    } on PlatformException catch (error) {
      throw Auth0ClientException(Auth0ClientFailureKind.unavailable, code: error.code);
    } on Auth0ClientException {
      rethrow;
    } on Object {
      throw const Auth0ClientException(Auth0ClientFailureKind.unknown);
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _auth0.webAuthentication().logout(useHTTPS: _configuration.useHttpsCallback);
    } on WebAuthenticationException catch (error) {
      throw _webAuthenticationFailure(error);
    } on MissingPluginException {
      throw const Auth0ClientException(Auth0ClientFailureKind.unavailable, code: 'missing_plugin');
    } on PlatformException catch (error) {
      throw Auth0ClientException(Auth0ClientFailureKind.unavailable, code: error.code);
    } on Auth0ClientException {
      rethrow;
    } on Object {
      throw const Auth0ClientException(Auth0ClientFailureKind.unknown);
    }
  }

  @override
  Future<Auth0CredentialSnapshot?> credentials({bool forceRefresh = false}) async {
    try {
      final manager = _auth0.credentialsManager;
      final credentials = forceRefresh
          ? await manager.renewCredentials()
          : await manager.credentials(minTtl: _minimumTtlSeconds);
      return _snapshot(credentials);
    } on CredentialsManagerException catch (error) {
      if (error.isNoCredentialsFound) return null;
      throw _credentialsFailure(error);
    } on MissingPluginException {
      throw const Auth0ClientException(Auth0ClientFailureKind.unavailable, code: 'missing_plugin');
    } on PlatformException catch (error) {
      throw Auth0ClientException(Auth0ClientFailureKind.unavailable, code: error.code);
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

  Auth0ClientException _credentialsFailure(CredentialsManagerException error) {
    if (error.isNoRefreshTokenFound || (error.isTokenRenewFailed && !error.isRetryable)) {
      return Auth0ClientException(Auth0ClientFailureKind.expired, code: error.code);
    }
    return Auth0ClientException(
      error.isRetryable ? Auth0ClientFailureKind.network : Auth0ClientFailureKind.unknown,
      code: error.code,
    );
  }

  Auth0ClientException _webAuthenticationFailure(WebAuthenticationException error) {
    if (error.isUserCancelledException) {
      return Auth0ClientException(Auth0ClientFailureKind.cancelled, code: error.code);
    }
    return Auth0ClientException(
      error.isRetryable ? Auth0ClientFailureKind.network : Auth0ClientFailureKind.unknown,
      code: error.code,
    );
  }
}

final class _UnsupportedIoAuth0Client implements Auth0Client {
  const _UnsupportedIoAuth0Client();

  Never _fail() => throw const Auth0ClientException(Auth0ClientFailureKind.unavailable);

  @override
  Future<Auth0CredentialSnapshot?> restore() async => _fail();

  @override
  Future<Auth0CredentialSnapshot> signIn() async => _fail();

  @override
  Future<void> signOut() async => _fail();

  @override
  Future<Auth0CredentialSnapshot?> credentials({bool forceRefresh = false}) async => _fail();
}
