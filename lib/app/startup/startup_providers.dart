import 'package:fl_app/app/config/app_config.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/infrastructure/auth/signed_out_authentication_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'startup_providers.g.dart';

/// Loads app configuration before authentication restoration begins.
typedef StartupConfigurationLoader = Future<AppConfig> Function();

/// Initializes required platform SDKs before startup can finish.
typedef StartupRequiredSdkInitializer = Future<void> Function();

/// Safe local default for widget tests and development hosts. Application
/// bootstrap overrides this with the flavor-aware platform loader.
@Riverpod(keepAlive: true)
StartupConfigurationLoader startupConfigurationLoader(Ref ref) =>
    () async => AppConfig(
      flavor: AppFlavor.dev,
      apiBaseUrl: Uri(scheme: 'http', host: 'localhost', port: 18082),
      auth0Domain: 'development.invalid',
      auth0ClientId: 'development',
    );

/// Selects the app-owned authentication service from the loaded configuration.
@Riverpod(keepAlive: true)
AuthenticationService startupAuthenticationService(Ref ref, AppConfig configuration) =>
    const SignedOutAuthenticationService();

/// Required native SDK initialization is supplied by bootstrap. Tests can
/// inject deterministic completion and failure behavior.
@Riverpod(keepAlive: true)
StartupRequiredSdkInitializer startupRequiredSdkInitializer(Ref ref) => () async {};
