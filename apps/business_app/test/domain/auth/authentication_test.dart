import 'dart:async';

import 'package:fl_app/domain/auth/authentication.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('authentication contract exposes normalized state without provider SDK types', () async {
    final service = _FakeAuthenticationService();
    addTearDown(service.dispose);
    final states = <AuthenticationState>[];
    final subscription = service.stateChanges.listen(states.add);
    addTearDown(subscription.cancel);

    final signedIn = await service.signIn();
    expect(signedIn.user.userId, 'user-1');
    expect(await service.accessToken(), 'fixture-token');
    await service.signOut();
    await pumpEventQueue();

    expect(states, [isA<AuthenticationSignedIn>(), isA<AuthenticationSignedOut>()]);
  });
}

final class _FakeAuthenticationService implements AuthenticationService, AccessTokenProvider {
  final _states = StreamController<AuthenticationState>.broadcast();
  AuthenticationState _state = const AuthenticationSignedOut();

  @override
  AuthenticationState get currentState => _state;

  @override
  Stream<AuthenticationState> get stateChanges => _states.stream;

  @override
  Future<AuthenticationState> restore() async => _state;

  @override
  Future<AuthenticationSignedIn> signIn() async {
    final next = AuthenticationSignedIn(const AuthenticatedUser(userId: 'user-1', displayName: 'Test User'));
    _state = next;
    _states.add(next);
    return next;
  }

  @override
  Future<void> signOut() async {
    const next = AuthenticationSignedOut();
    _state = next;
    _states.add(next);
  }

  @override
  Future<String?> accessToken({bool forceRefresh = false}) async => 'fixture-token';

  Future<void> dispose() => _states.close();
}
