import 'package:auth0_flutter_platform_interface/auth0_flutter_platform_interface.dart' show Credentials;
import 'package:fl_app/data/auth/auth0_client.dart';

Auth0CredentialSnapshot auth0CredentialSnapshotFrom(Credentials credentials) {
  final user = credentials.user;
  return Auth0CredentialSnapshot(
    userId: user.sub,
    displayName: user.name ?? user.preferredUsername ?? user.nickname ?? user.email ?? user.sub,
    accessToken: credentials.accessToken,
    expiresAt: credentials.expiresAt.toUtc(),
  );
}
