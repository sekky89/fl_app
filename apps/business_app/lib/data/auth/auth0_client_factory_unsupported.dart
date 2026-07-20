import 'package:fl_app/data/auth/auth0_client.dart';
import 'package:fl_app/data/auth/auth0_configuration.dart';

Auth0Client createPlatformAuth0Client(Auth0Configuration configuration) => const _UnsupportedAuth0Client();

final class _UnsupportedAuth0Client implements Auth0Client {
  const _UnsupportedAuth0Client();

  Never _fail() => throw const Auth0ClientException(Auth0ClientFailureKind.unavailable);

  @override
  Future<Auth0CredentialSnapshot?> restore() async => _fail();

  @override
  Future<Auth0CredentialSnapshot> signIn() async => _fail();

  @override
  Future<void> signOut() async => _fail();

  @override
  Future<Auth0CredentialSnapshot?> credentials({bool forceRefresh = false}) async => _fail();
}
