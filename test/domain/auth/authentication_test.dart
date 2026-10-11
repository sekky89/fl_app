import 'package:fl_app/domain/auth/authentication.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('authentication contract exposes normalized results without SDK types', () async {
    final service = _FakeAuthenticationService();

    expect(await service.restore(), isA<AuthenticationSignedOut>());
    expect((await service.signIn()).user.userId, 'user-1');
    expect(await service.accessToken(), 'fixture-token');
    await service.signOut();
    expect(await service.restore(), isA<AuthenticationSignedOut>());
  });
}

final class _FakeAuthenticationService implements AuthenticationService {
  AuthenticationState _state = const AuthenticationSignedOut();

  @override
  Future<AuthenticationState> restore() async => _state;

  @override
  Future<AuthenticationSignedIn> signIn() async {
    const next = AuthenticationSignedIn(AuthenticatedUser(userId: 'user-1', displayName: 'Test User'));
    _state = next;
    return next;
  }

  @override
  Future<void> signOut() async {
    _state = const AuthenticationSignedOut();
  }

  @override
  Future<String?> accessToken() async => 'fixture-token';

  @override
  Future<String?> refreshAccessToken() async => 'fixture-token';

  @override
  Future<void> clearCredentials() async {}
}
