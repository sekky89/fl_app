import 'package:fl_app/app/composition/core/app_config_provider.dart';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/locale/app_locale_provider.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/data/api/api_client_connection.dart';
import 'package:fl_app/data/api/api_client_factory.dart';
import 'package:fl_app/data/inventory/api_inventory_submission_service.dart';
import 'package:fl_app/data/inventory/inventory_remote_submission_service.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_api_providers.g.dart';

/// Owns the generated API client for the active application configuration.
@Riverpod(keepAlive: true)
ApiClientConnection inventoryApiClient(Ref ref) {
  final authenticationService = ref.watch(startupAuthenticationServiceProvider);
  final tokenProvider = switch (authenticationService) {
    final AccessTokenProvider provider => provider,
    _ => throw StateError('The configured authentication service does not provide access tokens.'),
  };

  final client = ApiClientFactory(
    diagnostics: ref.watch(developmentDioDiagnosticsProvider),
    logger: ref.watch(appLoggerProvider),
    accessTokenProvider: tokenProvider,
  ).create(ref.watch(appConfigProvider).apiBaseUrl.toString());
  ref.onDispose(() => client.close(force: true));
  return client;
}

@Riverpod(keepAlive: true)
String inventoryApiAcceptLanguage(Ref ref) =>
    ref.watch(appLocaleControllerProvider.select((locale) => locale.acceptLanguage));

@Riverpod(keepAlive: true)
InventoryRemoteSubmissionService inventoryRemoteSubmissionService(Ref ref) {
  final client = ref.watch(inventoryApiClientProvider);
  return ApiInventorySubmissionService(
    api: client.workflows,
    operationsApi: client.operations,
    acceptLanguage: ref.watch(inventoryApiAcceptLanguageProvider),
  );
}
