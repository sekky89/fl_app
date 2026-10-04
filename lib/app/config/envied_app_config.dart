import 'package:envied/envied.dart';

part 'envied_app_config.g.dart';

/// Values supplied by the selected fnox profile when code is generated.
@Envied(path: 'lib/app/config/envied.keys', requireEnvFile: true, environment: true, obfuscate: true)
abstract final class EnviedAppConfig {
  /// API endpoint embedded for the selected build profile.
  @EnviedField(varName: 'API_BASE_URL')
  static final String apiBaseUrl = _EnviedAppConfig.apiBaseUrl;

  /// Auth0 tenant domain embedded for the selected build profile.
  @EnviedField(varName: 'AUTH0_DOMAIN')
  static final String auth0Domain = _EnviedAppConfig.auth0Domain;

  /// Auth0 public client identifier embedded for the selected build profile.
  @EnviedField(varName: 'AUTH0_CLIENT_ID')
  static final String auth0ClientId = _EnviedAppConfig.auth0ClientId;

  /// Auth0 audience registered for the Worker API.
  @EnviedField(varName: 'AUTH0_AUDIENCE')
  static final String auth0Audience = _EnviedAppConfig.auth0Audience;

  /// Organization selected for this build's sign-in flow.
  @EnviedField(varName: 'AUTH0_ORGANIZATION_ID')
  static final String auth0OrganizationId = _EnviedAppConfig.auth0OrganizationId;
}
