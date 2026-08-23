import 'package:fl_app/data/auth/auth0_authentication_service.dart';
import 'package:fl_app/data/auth/auth0_client_factory.dart';
import 'package:fl_app/data/auth/auth0_configuration.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth0_composition_providers.g.dart';

/// Creates one app-owned authentication service for an injected environment configuration.
@Riverpod(keepAlive: true)
Auth0AuthenticationService auth0AuthenticationService(Ref ref, Auth0Configuration configuration) {
  final service = Auth0AuthenticationService(
    client: createAuth0Client(configuration),
    logger: ref.watch(appLoggerProvider),
  );
  ref.onDispose(service.dispose);
  return service;
}

@Riverpod(keepAlive: true)
AuthenticationService authenticationService(Ref ref, Auth0Configuration configuration) =>
    ref.watch(auth0AuthenticationServiceProvider(configuration));

@Riverpod(keepAlive: true)
AccessTokenProvider accessTokenProvider(Ref ref, Auth0Configuration configuration) =>
    ref.watch(auth0AuthenticationServiceProvider(configuration));
