import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/locale/app_locale_provider.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/infrastructure/api/api_client_connection.dart';
import 'package:fl_app/infrastructure/api/api_client_factory.dart';
import 'package:fl_app/infrastructure/inventory/api_inventory_submission_service.dart';
import 'package:fl_app/infrastructure/inventory/inventory_remote_submission_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_api_providers.g.dart';

/// Owns the generated API client for the active application configuration.
@Riverpod(keepAlive: true)
ApiClientConnection inventoryApiClient(Ref ref) {
  final configuration = ref.watch(sessionViewProvider.select((state) => state.appConfig));
  if (configuration == null) throw StateError('AppConfig is unavailable before startup completes');
  final authenticationService = ref.watch(startupAuthenticationServiceProvider(configuration));

  final client = ApiClientFactory(
    diagnostics: ref.watch(developmentDioDiagnosticsProvider),
    logger: ref.watch(appLoggerProvider),
    accessToken: authenticationService.accessToken,
  ).create(configuration.apiBaseUrl.toString());
  ref.onDispose(() => client.close(force: true));
  return client;
}

/// Keeps inventory HTTP requests aligned with the resolved application language.
@Riverpod(keepAlive: true)
String inventoryApiAcceptLanguage(Ref ref) =>
    ref.watch(appLocaleControllerProvider.select((locale) => locale.acceptLanguage));

/// Composes remote inventory updates from the configured client and language.
@Riverpod(keepAlive: true)
InventoryRemoteSubmissionService inventoryRemoteSubmissionService(Ref ref) {
  final client = ref.watch(inventoryApiClientProvider);
  return ApiInventorySubmissionService(
    api: client.workflows,
    operationsApi: client.operations,
    acceptLanguage: ref.watch(inventoryApiAcceptLanguageProvider),
  );
}
