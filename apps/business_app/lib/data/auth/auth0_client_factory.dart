import 'package:fl_app/data/auth/auth0_client.dart';
import 'package:fl_app/data/auth/auth0_client_factory_unsupported.dart'
    if (dart.library.io) 'package:fl_app/data/auth/auth0_client_factory_native.dart'
    if (dart.library.js_interop) 'package:fl_app/data/auth/auth0_client_factory_web.dart'
    as platform;
import 'package:fl_app/data/auth/auth0_configuration.dart';

Auth0Client createAuth0Client(Auth0Configuration configuration) {
  if (!configuration.isValid) return const _InvalidConfigurationAuth0Client();
  return platform.createPlatformAuth0Client(configuration);
}

final class _InvalidConfigurationAuth0Client implements Auth0Client {
  const _InvalidConfigurationAuth0Client();

  Never _fail() => throw const Auth0ClientException(Auth0ClientFailureKind.invalidConfiguration);

  @override
  Future<Auth0CredentialSnapshot?> restore() async => _fail();

  @override
  Future<Auth0CredentialSnapshot> signIn() async => _fail();

  @override
  Future<void> signOut() async => _fail();

  @override
  Future<Auth0CredentialSnapshot?> credentials({bool forceRefresh = false}) async => _fail();
}
