import 'package:auth0_flutter_platform_interface/auth0_flutter_platform_interface.dart';
import 'package:fl_app/data/auth/auth0_credentials_mapper.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('maps SDK credentials to the SDK-independent snapshot', () {
    final credentials = Credentials(
      idToken: 'id-token',
      accessToken: 'access-token',
      expiresAt: DateTime.parse('2026-07-25T18:00:00+09:00'),
      user: const UserProfile(sub: 'auth0|user-1', preferredUsername: 'operator', email: 'operator@example.com'),
      tokenType: 'Bearer',
    );

    final snapshot = auth0CredentialSnapshotFrom(credentials);

    expect(snapshot.userId, 'auth0|user-1');
    expect(snapshot.displayName, 'operator');
    expect(snapshot.accessToken, 'access-token');
    expect(snapshot.expiresAt, DateTime.utc(2026, 7, 25, 9));
    expect(snapshot.expiresAt.isUtc, isTrue);
  });

  test('uses the subject when no display-name claim is available', () {
    final credentials = Credentials(
      idToken: 'id-token',
      accessToken: 'access-token',
      expiresAt: DateTime.utc(2026, 7, 25),
      user: const UserProfile(sub: 'auth0|user-1'),
      tokenType: 'Bearer',
    );

    expect(auth0CredentialSnapshotFrom(credentials).displayName, 'auth0|user-1');
  });
}
