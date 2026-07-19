import 'package:clock/clock.dart';
import 'package:fl_app/data/auth/auth0_authentication_service.dart';
import 'package:fl_app/data/auth/auth0_client.dart';
import 'package:fl_app/data/auth/auth0_client_factory.dart';
import 'package:fl_app/data/auth/auth0_configuration.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime.utc(2026, 7, 20, 12);
  late _FakeAuth0Client client;
  late Auth0AuthenticationService service;

  setUp(() {
    client = _FakeAuth0Client();
    service = Auth0AuthenticationService(client: client, clock: Clock.fixed(now));
  });

  tearDown(() => service.dispose());

  test('restore normalizes a valid Auth0 credential into a signed-in user', () async {
    client.restored = _credentials(expiresAt: now.add(const Duration(hours: 1)));

    final state = await service.restore();

    expect(state, isA<AuthenticationSignedIn>());
    expect((state as AuthenticationSignedIn).user.userId, 'auth0|user-1');
    expect(state.user.displayName, 'Test User');
    expect(service.currentState, same(state));
  });

  test('restore maps missing credentials to signed out', () async {
    expect(await service.restore(), isA<AuthenticationSignedOut>());
  });

  test('signIn publishes normalized state', () async {
    client.signedIn = _credentials(expiresAt: now.add(const Duration(hours: 1)));
    final states = <AuthenticationState>[];
    final subscription = service.stateChanges.listen(states.add);
    addTearDown(subscription.cancel);

    final state = await service.signIn();
    await pumpEventQueue();

    expect(state.user.userId, 'auth0|user-1');
    expect(states, [same(state)]);
  });

  test('expired credentials never escape through accessToken', () async {
    client.restored = _credentials(expiresAt: now.add(const Duration(hours: 1)));
    await service.restore();
    client.current = _credentials(expiresAt: now.add(const Duration(seconds: 10)));

    expect(await service.accessToken(), isNull);
    expect(service.currentState, isA<AuthenticationExpired>());
  });

  test('accessToken forwards force refresh and returns a valid token', () async {
    client.restored = _credentials(expiresAt: now.add(const Duration(hours: 1)));
    client.current = _credentials(expiresAt: now.add(const Duration(hours: 2)), accessToken: 'refreshed');
    await service.restore();

    expect(await service.accessToken(forceRefresh: true), 'refreshed');
    expect(client.forceRefresh, isTrue);
  });

  test('logout failure is normalized and keeps the signed-in state', () async {
    client.signedIn = _credentials(expiresAt: now.add(const Duration(hours: 1)));
    await service.signIn();
    client.signOutError = const Auth0ClientException(Auth0ClientFailureKind.network, code: 'network_error');

    await expectLater(
      service.signOut(),
      throwsA(
        isA<AuthenticationException>()
            .having((error) => error.kind, 'kind', AuthenticationFailureKind.network)
            .having((error) => error.code, 'code', 'network_error'),
      ),
    );
    expect(service.currentState, isA<AuthenticationSignedIn>());
  });

  test('successful logout publishes signed out', () async {
    client.signedIn = _credentials(expiresAt: now.add(const Duration(hours: 1)));
    await service.signIn();

    await service.signOut();

    expect(service.currentState, isA<AuthenticationSignedOut>());
  });

  test('SDK failure is normalized without exposing SDK exception objects', () async {
    client.restoreError = const Auth0ClientException(
      Auth0ClientFailureKind.invalidConfiguration,
      code: 'invalid_client',
    );

    await expectLater(
      service.restore(),
      throwsA(
        isA<AuthenticationException>()
            .having((error) => error.kind, 'kind', AuthenticationFailureKind.invalidConfiguration)
            .having((error) => error.code, 'code', 'invalid_client'),
      ),
    );
  });

  test('invalid configuration yields a normalized configuration failure', () async {
    final invalidService = Auth0AuthenticationService(
      client: createAuth0Client(const Auth0Configuration(domain: '', clientId: '')),
      clock: Clock.fixed(now),
    );
    addTearDown(invalidService.dispose);

    await expectLater(
      invalidService.restore(),
      throwsA(
        isA<AuthenticationException>().having(
          (error) => error.kind,
          'kind',
          AuthenticationFailureKind.invalidConfiguration,
        ),
      ),
    );
  });
}

Auth0CredentialSnapshot _credentials({required DateTime expiresAt, String accessToken = 'access-token'}) =>
    Auth0CredentialSnapshot(
      userId: 'auth0|user-1',
      displayName: 'Test User',
      accessToken: accessToken,
      expiresAt: expiresAt,
    );

final class _FakeAuth0Client implements Auth0Client {
  Auth0CredentialSnapshot? restored;
  Auth0CredentialSnapshot? signedIn;
  Auth0CredentialSnapshot? current;
  Auth0ClientException? restoreError;
  Auth0ClientException? signOutError;
  bool forceRefresh = false;

  @override
  Future<Auth0CredentialSnapshot?> restore() async {
    if (restoreError case final error?) throw error;
    return restored;
  }

  @override
  Future<Auth0CredentialSnapshot> signIn() async => signedIn!;

  @override
  Future<void> signOut() async {
    if (signOutError case final error?) throw error;
  }

  @override
  Future<Auth0CredentialSnapshot?> credentials({bool forceRefresh = false}) async {
    this.forceRefresh = forceRefresh;
    return current;
  }
}
