import 'package:fl_app/domain/auth/authentication.dart';

/// Development-safe authentication boundary used until an Auth0 composition
/// is supplied by the application bootstrap.
final class SignedOutAuthenticationService implements AuthenticationService {
  /// Creates a development adapter that restores only signed-out state.
  const SignedOutAuthenticationService();

  @override
  Future<AuthenticationState> restore() async => const AuthenticationSignedOut();

  @override
  Future<AuthenticationSignedIn> signIn() async =>
      throw const AuthenticationException(AuthenticationFailureKind.cancelled, code: 'stub');

  @override
  Future<void> signOut() async {}

  @override
  Future<String?> accessToken() async => null;

  @override
  Future<String?> refreshAccessToken() async => null;

  @override
  Future<void> clearCredentials() async {}
}
