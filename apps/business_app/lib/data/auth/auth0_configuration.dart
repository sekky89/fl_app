final class Auth0Configuration {
  const Auth0Configuration({
    required this.domain,
    required this.clientId,
    this.audience,
    this.webRedirectUrl,
    this.webReturnToUrl,
    this.useHttpsCallback = true,
    this.scopes = const {'openid', 'profile', 'email', 'offline_access'},
  });

  final String domain;
  final String clientId;
  final String? audience;
  final String? webRedirectUrl;
  final String? webReturnToUrl;
  final bool useHttpsCallback;
  final Set<String> scopes;

  bool get isValid => domain.trim().isNotEmpty && clientId.trim().isNotEmpty;
}
