import 'package:fl_app/app/config/app_config.dart';
import 'package:fl_app/app/config/envied_app_config.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Startup boundary for loading the selected environment configuration.
abstract interface class AppConfigLoader {
  /// Loads configuration or fails before authenticated services are composed.
  Future<AppConfig> load();
}

/// Loads the Flutter flavor and build-time configuration selected by mise.
final class PlatformAppConfigLoader implements AppConfigLoader {
  /// Creates the native build-value loader with development-host defaults.
  const PlatformAppConfigLoader();

  @override
  Future<AppConfig> load() async {
    if (kIsWeb || (defaultTargetPlatform != TargetPlatform.android && defaultTargetPlatform != TargetPlatform.iOS)) {
      return AppConfig(
        flavor: AppFlavor.dev,
        apiBaseUrl: Uri(scheme: 'http', host: 'localhost', port: 18082),
        auth0Domain: 'web-development.invalid',
        auth0ClientId: 'web-development',
      );
    }
    return AppConfig.fromBuildValues(
      flavor: appFlavor,
      apiBaseUrl: EnviedAppConfig.apiBaseUrl,
      auth0Domain: EnviedAppConfig.auth0Domain,
      auth0ClientId: EnviedAppConfig.auth0ClientId,
      auth0Audience: EnviedAppConfig.auth0Audience,
      auth0OrganizationId: EnviedAppConfig.auth0OrganizationId,
    );
  }
}
