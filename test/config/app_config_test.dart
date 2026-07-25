import 'package:fl_app/config/app_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parses a complete native configuration', () {
    final config = AppConfig.fromPlatformMap({
      'flavor': 'stg',
      'apiBaseUrl': 'https://stg-api.example.invalid',
      'auth0Domain': 'stg-auth.example.invalid',
      'auth0ClientId': 'stg-client',
    });

    expect(config.flavor, AppFlavor.stg);
    expect(config.apiBaseUrl, Uri.parse('https://stg-api.example.invalid'));
  });

  test('rejects incomplete and unknown configurations', () {
    expect(
      () => AppConfig.fromPlatformMap({
        'flavor': 'qa',
        'apiBaseUrl': 'https://api.example.invalid',
        'auth0Domain': 'auth.example.invalid',
        'auth0ClientId': 'client',
      }),
      throwsFormatException,
    );
    expect(
      () => AppConfig.fromPlatformMap({
        'flavor': 'dev',
        'apiBaseUrl': 'relative',
        'auth0Domain': 'auth.example.invalid',
        'auth0ClientId': 'client',
      }),
      throwsFormatException,
    );
  });
}
