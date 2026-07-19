final class AuthenticatedUser {
  const AuthenticatedUser({required this.userId, required this.displayName});

  final String userId;
  final String displayName;
}

sealed class AuthenticationState {
  const AuthenticationState();
}

final class AuthenticationSignedOut extends AuthenticationState {
  const AuthenticationSignedOut();
}

final class AuthenticationSignedIn extends AuthenticationState {
  const AuthenticationSignedIn(this.user);

  final AuthenticatedUser user;
}

final class AuthenticationExpired extends AuthenticationState {
  const AuthenticationExpired();
}

enum AuthenticationFailureKind { cancelled, network, invalidConfiguration, unavailable, unknown }

final class AuthenticationException implements Exception {
  const AuthenticationException(this.kind, {this.code});

  final AuthenticationFailureKind kind;
  final String? code;
}

/// Login-session owner. Implementations hide Auth0 and platform WebView types.
abstract interface class AuthenticationService {
  AuthenticationState get currentState;

  Stream<AuthenticationState> get stateChanges;

  Future<AuthenticationState> restore();

  Future<AuthenticationSignedIn> signIn();

  Future<void> signOut();
}

/// Supplies API credentials without exposing their persistence mechanism.
abstract interface class AccessTokenProvider {
  Future<String?> accessToken({bool forceRefresh = false});
}
