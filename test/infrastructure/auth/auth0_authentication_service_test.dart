import 'dart:async';

import 'package:auth0_flutter_platform_interface/auth0_flutter_platform_interface.dart' show Credentials, UserProfile;
import 'package:clock/clock.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/infrastructure/auth/auth0_authentication_service.dart';
import 'package:fl_app/infrastructure/auth/auth0_authentication_service_factory.dart';
import 'package:fl_app/infrastructure/auth/auth0_configuration.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime.utc(2026, 7, 20, 12);
  late _FakeSdk sdk;
  late Auth0AuthenticationService service;

  setUp(() {
    sdk = _FakeSdk();
    service = Auth0AuthenticationService(
      restoreCredentials: sdk.restore,
      signInCredentials: sdk.signIn,
      signOutSdk: sdk.signOut,
      clearCredentialsSdk: sdk.clearCredentials,
      readCredentials: sdk.read,
      renewCredentials: sdk.renew,
      clock: Clock.fixed(now),
    );
  });

  test('restore maps SDK credentials to the app user', () async {
    sdk.restored = _credentials(expiresAt: now.add(const Duration(hours: 1)));
    final state = await service.restore();
    expect(state, isA<AuthenticationSignedIn>());
    expect((state as AuthenticationSignedIn).user.userId, 'auth0|user-1');
    expect(state.user.displayName, 'Test User');
  });

  test('missing and expired SDK credentials do not sign in', () async {
    expect(await service.restore(), isA<AuthenticationSignedOut>());
    sdk.restored = _credentials(expiresAt: now.add(const Duration(seconds: 20)));
    expect(await service.restore(), isA<AuthenticationExpired>());
    expect(await service.accessToken(), isNull);
  });

  test('reads the token from SDK on every authenticated request', () async {
    sdk.signedIn = _credentials(expiresAt: now.add(const Duration(hours: 1)));
    await service.signIn();
    sdk.current = _credentials(expiresAt: now.add(const Duration(hours: 1)), accessToken: 'first');
    expect(await service.accessToken(), 'first');
    sdk.current = _credentials(expiresAt: now.add(const Duration(hours: 1)), accessToken: 'refreshed');
    expect(await service.accessToken(), 'refreshed');
    expect(sdk.readCalls, 2);
  });

  test('forces SDK renewal after backend rejection', () async {
    sdk.signedIn = _credentials(expiresAt: now.add(const Duration(hours: 1)));
    await service.signIn();
    sdk.current = _credentials(expiresAt: now.add(const Duration(hours: 1)), accessToken: 'fresh-token');

    expect(await service.refreshAccessToken(), 'fresh-token');
    expect(sdk.renewCalls, 1);
  });

  test('concurrent backend rejections share one SDK renewal', () async {
    sdk.signedIn = _credentials(expiresAt: now.add(const Duration(hours: 1)));
    await service.signIn();
    final renewal = Completer<Credentials>();
    sdk.renewFuture = renewal.future;

    final first = service.refreshAccessToken();
    final second = service.refreshAccessToken();
    expect(sdk.renewCalls, 1);
    renewal.complete(_credentials(expiresAt: now.add(const Duration(hours: 1)), accessToken: 'fresh-token'));

    expect(await first, 'fresh-token');
    expect(await second, 'fresh-token');
    expect(sdk.renewCalls, 1);
  });

  test('expired or empty token from SDK is not exposed', () async {
    sdk.signedIn = _credentials(expiresAt: now.add(const Duration(hours: 1)));
    await service.signIn();
    sdk.current = _credentials(expiresAt: now.add(const Duration(seconds: 20)));
    expect(await service.accessToken(), isNull);
    expect(await service.accessToken(), isNull);
    expect(sdk.readCalls, 1);

    await service.signIn();
    sdk.current = _credentials(expiresAt: now.add(const Duration(hours: 1)), accessToken: '');
    expect(await service.accessToken(), isNull);
  });

  test('failed SDK logout preserves the signed-in guard', () async {
    sdk.signedIn = _credentials(expiresAt: now.add(const Duration(hours: 1)));
    sdk.current = sdk.signedIn;
    await service.signIn();
    sdk.signOutError = const AuthenticationException(AuthenticationFailureKind.network, code: 'network');
    await expectLater(
      service.signOut(),
      throwsA(isA<AuthenticationException>().having((error) => error.kind, 'kind', AuthenticationFailureKind.network)),
    );
    expect(await service.accessToken(), 'access-token');
    sdk.signOutError = null;
    await service.signOut();
    expect(await service.accessToken(), isNull);
  });

  test('authentication rejection clears SDK credentials without interactive logout', () async {
    sdk.signedIn = _credentials(expiresAt: now.add(const Duration(hours: 1)));
    await service.signIn();

    await service.clearCredentials();

    expect(sdk.clearCalls, 1);
    expect(sdk.signOutCalls, 0);
    expect(await service.accessToken(), isNull);
  });

  test('SDK expiry is represented as expired authentication', () async {
    sdk.restoreError = const AuthenticationException(AuthenticationFailureKind.expired);
    expect(await service.restore(), isA<AuthenticationExpired>());
  });

  test('invalid configuration fails before SDK access', () async {
    final invalidService = createAuth0AuthenticationService(Auth0Configuration(domain: '', clientId: '', audience: ''));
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

Credentials _credentials({required DateTime expiresAt, String accessToken = 'access-token'}) => Credentials(
  idToken: '',
  accessToken: accessToken,
  expiresAt: expiresAt,
  user: const UserProfile(sub: 'auth0|user-1', name: 'Test User'),
  tokenType: 'Bearer',
);

final class _FakeSdk {
  Credentials? restored;
  Credentials? signedIn;
  Credentials? current;
  AuthenticationException? restoreError;
  AuthenticationException? signOutError;
  int readCalls = 0;
  int renewCalls = 0;
  int clearCalls = 0;
  int signOutCalls = 0;

  Future<Credentials>? renewFuture;

  Future<Credentials> renew() async {
    renewCalls++;
    return await (renewFuture ?? current!);
  }

  Future<Credentials?> restore() async {
    if (restoreError case final error?) throw error;
    return restored;
  }

  Future<Credentials> signIn() async => signedIn!;

  Future<void> signOut() async {
    signOutCalls++;
    if (signOutError case final error?) throw error;
  }

  Future<void> clearCredentials() async {
    clearCalls++;
    current = null;
  }

  Future<Credentials?> read() async {
    readCalls++;
    return current;
  }
}
