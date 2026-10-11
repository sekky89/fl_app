import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/infrastructure/auth/auth0_authentication_service.dart';
import 'package:fl_app/infrastructure/auth/auth0_configuration.dart';

/// Composes authentication using this platform implementation.
Auth0AuthenticationService createPlatformAuth0AuthenticationService(
  Auth0Configuration configuration, {
  AppLogger? logger,
}) => Auth0AuthenticationService(
  restoreCredentials: _unavailable,
  signInCredentials: _unavailable,
  signOutSdk: _unavailable,
  clearCredentialsSdk: _unavailable,
  readCredentials: _unavailable,
  renewCredentials: _unavailable,
  logger: logger,
);

Future<T> _unavailable<T>() async => throw const AuthenticationException(AuthenticationFailureKind.unavailable);
