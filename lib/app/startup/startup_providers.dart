import 'package:fl_app/config/app_config.dart';
import 'package:fl_app/data/auth/signed_out_authentication_service.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'startup_providers.g.dart';

typedef StartupConfigurationLoader = Future<AppConfig> Function();
typedef StartupOutboxInitializer = Future<void> Function();
typedef StartupRequiredSdkInitializer = Future<void> Function();

/// Safe local default for widget tests and development hosts. Application
/// bootstrap overrides this with the flavor-aware platform loader.
@Riverpod(keepAlive: true)
StartupConfigurationLoader startupConfigurationLoader(Ref ref) => () async => AppConfig(
  flavor: AppFlavor.dev,
  apiBaseUrl: Uri(scheme: 'http', host: 'localhost', port: 18082),
  auth0Domain: 'development.invalid',
  auth0ClientId: 'development',
);

/// Persistent mobile storage verification is supplied by bootstrap. Web and
/// isolated widget tests intentionally use this no-op implementation.
@Riverpod(keepAlive: true)
StartupOutboxInitializer startupOutboxInitializer(Ref ref) => () async {};

/// Auth0 composition can replace this boundary without changing startup state.
@Riverpod(keepAlive: true)
AuthenticationService startupAuthenticationService(Ref ref) => const SignedOutAuthenticationService();

/// Required native SDK initialization is supplied by bootstrap. Tests can
/// inject deterministic completion and failure behavior.
@Riverpod(keepAlive: true)
StartupRequiredSdkInitializer startupRequiredSdkInitializer(Ref ref) => () async {};
