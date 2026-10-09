import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_config.freezed.dart';

/// Build environment selected by the flavor configuration.
enum AppFlavor {
  /// Development environment.
  dev,

  /// Staging environment.
  stg,

  /// Production environment.
  prod;

  /// Parses a configured flavor name, throwing [FormatException] for unknown values.
  static AppFlavor parse(String value) => switch (value) {
    'dev' => dev,
    'stg' => stg,
    'prod' => prod,
    _ => throw FormatException('Unsupported app flavor: $value'),
  };
}

/// Immutable environment values consumed by app composition and startup.
@freezed
abstract class AppConfig with _$AppConfig {
  /// Creates a configuration from already validated environment values.
  const factory AppConfig({
    required AppFlavor flavor,
    required Uri apiBaseUrl,
    required String auth0Domain,
    required String auth0ClientId,
    @Default('') String auth0Audience,
    @Default('') String auth0OrganizationId,
  }) = _AppConfig;

  /// Validates build values and rejects missing values or a non-absolute API URL.
  factory AppConfig.fromBuildValues({
    required String? flavor,
    required String apiBaseUrl,
    required String auth0Domain,
    required String auth0ClientId,
    required String auth0Audience,
    required String auth0OrganizationId,
  }) {
    String requiredString(String? value, String name) {
      if (value == null || value.trim().isEmpty) {
        throw FormatException('Missing required app configuration: $name');
      }
      return value.trim();
    }

    final parsedApiBaseUrl = Uri.parse(requiredString(apiBaseUrl, 'apiBaseUrl'));
    if (!parsedApiBaseUrl.hasScheme || !parsedApiBaseUrl.hasAuthority) {
      throw const FormatException('apiBaseUrl must be an absolute URL');
    }

    return AppConfig(
      flavor: AppFlavor.parse(requiredString(flavor, 'flavor')),
      apiBaseUrl: parsedApiBaseUrl,
      auth0Domain: requiredString(auth0Domain, 'auth0Domain'),
      auth0ClientId: requiredString(auth0ClientId, 'auth0ClientId'),
      auth0Audience: requiredString(auth0Audience, 'auth0Audience'),
      auth0OrganizationId: requiredString(auth0OrganizationId, 'auth0OrganizationId'),
    );
  }
}
