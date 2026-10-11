import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/infrastructure/auth/auth0_authentication_service.dart';
import 'package:fl_app/infrastructure/auth/auth0_authentication_service_factory_unsupported.dart'
    if (dart.library.io) 'package:fl_app/infrastructure/auth/auth0_authentication_service_factory_native.dart'
    if (dart.library.js_interop) 'package:fl_app/infrastructure/auth/auth0_authentication_service_factory_web.dart'
    as platform;
import 'package:fl_app/infrastructure/auth/auth0_configuration.dart';

/// Composes the platform adapter or an invalid-configuration failure adapter.
Auth0AuthenticationService createAuth0AuthenticationService(Auth0Configuration configuration, {AppLogger? logger}) {
  if (configuration.isValid) {
    return platform.createPlatformAuth0AuthenticationService(configuration, logger: logger);
  }
  return Auth0AuthenticationService(
    restoreCredentials: _invalidConfiguration,
    signInCredentials: _invalidConfiguration,
    signOutSdk: _invalidConfiguration,
    clearCredentialsSdk: _invalidConfiguration,
    readCredentials: _invalidConfiguration,
    renewCredentials: _invalidConfiguration,
    logger: logger,
  );
}

Future<T> _invalidConfiguration<T>() async =>
    throw const AuthenticationException(AuthenticationFailureKind.invalidConfiguration);
