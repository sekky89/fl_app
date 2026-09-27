import 'package:fl_app/app/config/app_config.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

abstract interface class AppConfigLoader {
  Future<AppConfig> load();
}

/// Loads the Flutter flavor and build-time configuration selected by mise.
final class PlatformAppConfigLoader implements AppConfigLoader {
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
      apiBaseUrl: const String.fromEnvironment('API_BASE_URL'),
      auth0Domain: const String.fromEnvironment('AUTH0_DOMAIN'),
      auth0ClientId: const String.fromEnvironment('AUTH0_CLIENT_ID'),
    );
  }
}
