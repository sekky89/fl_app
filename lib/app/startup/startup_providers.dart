import 'package:fl_app/app/config/app_config.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/infrastructure/auth/signed_out_authentication_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'startup_providers.g.dart';

/// Loads app configuration before authentication restoration begins.
typedef StartupConfigurationLoader = Future<AppConfig> Function();

/// Initializes required platform SDKs before startup can finish.
typedef StartupRequiredSdkInitializer = Future<void> Function();

/// Resolves the app-owned authentication service from the loaded configuration.
typedef StartupAuthenticationServiceResolver = AuthenticationService Function(AppConfig configuration);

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

/// Auth0 composition can replace this boundary without changing startup state.
@Riverpod(keepAlive: true)
AuthenticationService startupAuthenticationService(Ref ref) => const SignedOutAuthenticationService();

/// Keeps startup independent of providers derived from its own state.
@Riverpod(keepAlive: true)
StartupAuthenticationServiceResolver startupAuthenticationServiceResolver(Ref ref) =>
    (_) => ref.read(startupAuthenticationServiceProvider);

/// Required native SDK initialization is supplied by bootstrap. Tests can
/// inject deterministic completion and failure behavior.
@Riverpod(keepAlive: true)
StartupRequiredSdkInitializer startupRequiredSdkInitializer(Ref ref) => () async {};
