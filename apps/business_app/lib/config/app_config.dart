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

  factory AppConfig.fromPlatformMap(Map<Object?, Object?> values) {
    String requiredString(String key) {
      final value = values[key];
      if (value is! String || value.trim().isEmpty) {
        throw FormatException('Missing required app configuration: $key');
      }
      return value.trim();
    }

    final apiBaseUrl = Uri.parse(requiredString('apiBaseUrl'));
    if (!apiBaseUrl.hasScheme || !apiBaseUrl.hasAuthority) {
      throw const FormatException('apiBaseUrl must be an absolute URL');
    }

    return AppConfig(
      flavor: AppFlavor.parse(requiredString('flavor')),
      apiBaseUrl: apiBaseUrl,
      auth0Domain: requiredString('auth0Domain'),
      auth0ClientId: requiredString('auth0ClientId'),
    );
  }

  final AppFlavor flavor;
  final Uri apiBaseUrl;
  final String auth0Domain;
  final String auth0ClientId;
}
