import 'package:fl_app/domain/auth/authentication.dart';

/// Development-safe authentication boundary used until an Auth0 composition
/// is supplied by the application bootstrap.
final class SignedOutAuthenticationService implements AuthenticationService {
  const SignedOutAuthenticationService();

  @override
  AuthenticationState get currentState => const AuthenticationSignedOut();

  @override
  Stream<AuthenticationState> get stateChanges => const Stream.empty();

  @override
  Future<AuthenticationState> restore() async => const AuthenticationSignedOut();

  @override
  Future<AuthenticationSignedIn> signIn() async =>
      throw const AuthenticationException(AuthenticationFailureKind.unavailable, code: 'stub');

  @override
  Future<void> signOut() async {}
}
