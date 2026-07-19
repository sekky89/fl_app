/// Auth0 SDK-independent credential snapshot used by the authentication adapter.
final class Auth0CredentialSnapshot {
  const Auth0CredentialSnapshot({
    required this.userId,
    required this.displayName,
    required this.accessToken,
    required this.expiresAt,
  });

  final String userId;
  final String displayName;
  final String accessToken;
  final DateTime expiresAt;
}

enum Auth0ClientFailureKind { cancelled, network, invalidConfiguration, unavailable, noCredentials, expired, unknown }

/// Deliberately excludes SDK messages and details, which may contain sensitive data.
final class Auth0ClientException implements Exception {
  const Auth0ClientException(this.kind, {this.code});

  final Auth0ClientFailureKind kind;
  final String? code;
}

/// Testable boundary around the platform-specific Auth0 SDKs.
abstract interface class Auth0Client {
  Future<Auth0CredentialSnapshot?> restore();

  Future<Auth0CredentialSnapshot> signIn();

  Future<void> signOut();

  Future<Auth0CredentialSnapshot?> credentials({bool forceRefresh = false});
}
