enum AppFlavor {
  dev,
  stg,
  prod;

  static AppFlavor parse(String value) => switch (value) {
    'dev' => dev,
    'stg' => stg,
    'prod' => prod,
    _ => throw FormatException('Unsupported app flavor: $value'),
  };
}

final class AppConfig {
  const AppConfig({
    required this.flavor,
    required this.apiBaseUrl,
    required this.auth0Domain,
    required this.auth0ClientId,
  });

  factory AppConfig.fromBuildValues({
    required String? flavor,
    required String apiBaseUrl,
    required String auth0Domain,
    required String auth0ClientId,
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
    );
  }

  final AppFlavor flavor;
  final Uri apiBaseUrl;
  final String auth0Domain;
  final String auth0ClientId;
}
