import 'package:fl_app/config/app_config.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

abstract interface class AppConfigLoader {
  Future<AppConfig> load();
}

/// Loads flavor-dependent values injected into each native build.
final class PlatformAppConfigLoader implements AppConfigLoader {
  const PlatformAppConfigLoader();

  static const _channel = MethodChannel('fl_app/configuration');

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
    final values = await _channel.invokeMapMethod<Object?, Object?>('load');
    if (values == null) throw const FormatException('Native app configuration was not provided');
    return AppConfig.fromPlatformMap(values);
  }
}
