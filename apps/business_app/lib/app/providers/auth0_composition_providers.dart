import 'package:fl_app/data/auth/auth0_authentication_service.dart';
import 'package:fl_app/data/auth/auth0_client_factory.dart';
import 'package:fl_app/data/auth/auth0_configuration.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Creates one app-owned authentication service for an injected environment configuration.
final auth0AuthenticationServiceProvider = Provider.family<Auth0AuthenticationService, Auth0Configuration>((
  ref,
  configuration,
) {
  final service = Auth0AuthenticationService(client: createAuth0Client(configuration));
  ref.onDispose(service.dispose);
  return service;
});

AuthenticationService authenticationService(Ref ref, Auth0Configuration configuration) =>
    ref.watch(auth0AuthenticationServiceProvider(configuration));

AccessTokenProvider accessTokenProvider(Ref ref, Auth0Configuration configuration) =>
    ref.watch(auth0AuthenticationServiceProvider(configuration));
