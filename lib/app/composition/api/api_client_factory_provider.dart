import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/config/app_config.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/infrastructure/api/api_client_factory.dart';
import 'package:fl_app/infrastructure/api/api_runtime.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'api_client_factory_provider.g.dart';

/// Supplies the common API transport policy for one app configuration.
@Riverpod(keepAlive: true)
ApiClientFactory apiClientFactory(Ref ref, AppConfig configuration) {
  final authentication = ref.read(startupAuthenticationServiceProvider(configuration));
  final session = ref.read(bootstrapStoreProvider.notifier);
  final coordinator = InMemoryApiRequestCoordinator();
  var generation = session.authenticationGeneration();
  ref
    ..listen(bootstrapStoreProvider, (_, _) {
      final nextGeneration = session.authenticationGeneration();
      if (nextGeneration != generation) {
        coordinator.cancelGeneration(generation);
        generation = nextGeneration;
      }
    })
    ..onDispose(coordinator.dispose);
  return ApiClientFactory(
    coordinator: coordinator,
    diagnostics: ref.read(developmentDioDiagnosticsProvider),
    logger: ref.read(appLoggerProvider),
    accessToken: authentication.accessToken,
    refreshAccessToken: authentication.refreshAccessToken,
    onUnauthorized: session.authenticationExpired,
    currentAuthenticationGeneration: session.authenticationGeneration,
  );
}
