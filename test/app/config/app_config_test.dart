import 'package:fl_app/app/config/app_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parses complete build values', () {
    final config = AppConfig.fromBuildValues(
      flavor: 'stg',
      apiBaseUrl: 'https://stg-api.example.invalid',
      auth0Domain: 'stg-auth.example.invalid',
      auth0ClientId: 'stg-client',
      auth0Audience: 'urn:example:api',
      auth0OrganizationId: 'org_example',
    );

    expect(config.flavor, AppFlavor.stg);
    expect(config.apiBaseUrl, Uri.parse('https://stg-api.example.invalid'));
  });

  test('rejects incomplete and unknown build values', () {
    expect(
      () => AppConfig.fromBuildValues(
        flavor: 'qa',
        apiBaseUrl: 'https://api.example.invalid',
        auth0Domain: 'auth.example.invalid',
        auth0ClientId: 'client',
        auth0Audience: 'urn:example:api',
        auth0OrganizationId: 'org_example',
      ),
      throwsFormatException,
    );
    expect(
      () => AppConfig.fromBuildValues(
        flavor: 'dev',
        apiBaseUrl: 'relative',
        auth0Domain: 'auth.example.invalid',
        auth0ClientId: 'client',
        auth0Audience: 'urn:example:api',
        auth0OrganizationId: 'org_example',
      ),
      throwsFormatException,
    );
    expect(
      () => AppConfig.fromBuildValues(
        flavor: null,
        apiBaseUrl: 'https://api.example.invalid',
        auth0Domain: 'auth.example.invalid',
        auth0ClientId: 'client',
        auth0Audience: 'urn:example:api',
        auth0OrganizationId: 'org_example',
      ),
      throwsFormatException,
    );
  });
}
