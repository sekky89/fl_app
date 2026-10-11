import 'dart:io';

import 'package:auth0_flutter/auth0_flutter.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/infrastructure/auth/auth0_authentication_service.dart';
import 'package:fl_app/infrastructure/auth/auth0_configuration.dart';
import 'package:flutter/services.dart';

/// Composes authentication using this platform implementation.
Auth0AuthenticationService createPlatformAuth0AuthenticationService(
  Auth0Configuration configuration, {
  AppLogger? logger,
}) {
  if (!Platform.isAndroid && !Platform.isIOS) {
    return Auth0AuthenticationService(
      restoreCredentials: _unavailable,
      signInCredentials: _unavailable,
      signOutSdk: _unavailable,
      clearCredentialsSdk: _unavailable,
      readCredentials: _unavailable,
      renewCredentials: _unavailable,
      logger: logger,
    );
  }

  final auth0 = Auth0(configuration.domain, configuration.clientId);
  const minimumTtlSeconds = 30;

  return Auth0AuthenticationService(
    restoreCredentials: () => _runSdk(() async {
      final manager = auth0.credentialsManager;
      try {
        if (!await manager.hasValidCredentials(minTtl: minimumTtlSeconds)) return null;
        return await manager.credentials(minTtl: minimumTtlSeconds);
      } on CredentialsManagerException catch (error) {
        if (error.isNoCredentialsFound) return null;
        rethrow;
      }
    }),
    signInCredentials: () => _runSdk(
      () => auth0.webAuthentication().login(
        audience: configuration.audience,
        organizationId: configuration.organizationId,
        scopes: configuration.scopes,
        useHTTPS: configuration.useHttpsCallback,
      ),
    ),
    signOutSdk: () => _runSdk(() => auth0.webAuthentication().logout(useHTTPS: configuration.useHttpsCallback)),
    clearCredentialsSdk: () => _runSdk(() async {
      await auth0.credentialsManager.clearCredentials();
    }),
    readCredentials: () => _runSdk(() async {
      final manager = auth0.credentialsManager;
      try {
        return await manager.credentials(minTtl: minimumTtlSeconds);
      } on CredentialsManagerException catch (error) {
        if (error.isNoCredentialsFound) return null;
        rethrow;
      }
    }),
    renewCredentials: () => _runSdk(auth0.credentialsManager.renewCredentials),
    logger: logger,
  );
}

Future<T> _unavailable<T>() async => throw const AuthenticationException(AuthenticationFailureKind.unavailable);

Future<T> _runSdk<T>(Future<T> Function() operation) async {
  try {
    return await operation();
  } on CredentialsManagerException catch (error) {
    final kind =
        error.isSessionExpired || error.isNoRefreshTokenFound || (error.isTokenRenewFailed && !error.isRetryable)
        ? AuthenticationFailureKind.expired
        : error.isRetryable
        ? AuthenticationFailureKind.network
        : AuthenticationFailureKind.unknown;
    throw AuthenticationException(kind, code: error.code);
  } on WebAuthenticationException catch (error) {
    final kind = error.isUserCancelledException
        ? AuthenticationFailureKind.cancelled
        : error.isRetryable
        ? AuthenticationFailureKind.network
        : AuthenticationFailureKind.unknown;
    throw AuthenticationException(kind, code: error.code);
  } on MissingPluginException {
    throw const AuthenticationException(AuthenticationFailureKind.unavailable, code: 'missing_plugin');
  } on PlatformException catch (error) {
    throw AuthenticationException(AuthenticationFailureKind.unavailable, code: error.code);
  } on AuthenticationException {
    rethrow;
  } on Object {
    throw const AuthenticationException(AuthenticationFailureKind.unknown);
  }
}
