import 'package:fl_app/infrastructure/auth/auth0_authentication_service.dart';
import 'package:fl_app/infrastructure/auth/auth0_authentication_service_factory.dart';
import 'package:fl_app/infrastructure/auth/auth0_configuration.dart';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth0_composition_providers.g.dart';

/// Creates one app-owned authentication service for an injected environment configuration.
@Riverpod(keepAlive: true)
Auth0AuthenticationService auth0AuthenticationService(Ref ref, Auth0Configuration configuration) {
  return createAuth0AuthenticationService(configuration, logger: ref.watch(appLoggerProvider));
}
