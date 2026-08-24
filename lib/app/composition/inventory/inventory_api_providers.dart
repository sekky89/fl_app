import 'package:fl_app/data/api/api_client_connection.dart';
import 'package:fl_app/app/locale/app_locale_provider.dart';
import 'package:fl_app/ui/devtools/validation/view_models/validation_probe_config_provider.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/data/api/api_client_factory.dart';
import 'package:fl_app/data/inventory/fixture_inventory_submission_service.dart';
import 'package:fl_app/data/inventory/api_inventory_submission_service.dart';
import 'package:fl_app/data/inventory/offline_inventory_submission_gateway.dart';
import 'package:fl_app/domain/validation/validation_scenario.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_api_providers.g.dart';

/// Owns the generated client for one active validation session.
@Riverpod(keepAlive: true)
ApiClientConnection? inventoryApiClient(Ref ref) {
  final sessionStatus = ref.watch(sessionControllerProvider.select((state) => state.status));
  if (sessionStatus != SessionStatus.ready) return null;
  final source = ref.watch(validationProbeConfigControllerProvider.select((state) => state.activeDataSource));
  if (source == InventoryDataSource.fixture) return null;
  final baseUrl = ref.watch(validationProbeConfigControllerProvider.select((state) => state.activeApiBaseUrl));
  final authenticationService = ref.watch(startupAuthenticationServiceProvider);
  final AccessTokenProvider tokenProvider = switch (authenticationService) {
    final AccessTokenProvider provider => provider,
    _ => const _MockApiAccessTokenProvider(),
  };
  final client = ApiClientFactory(
    diagnostics: ref.watch(developmentDioDiagnosticsProvider),
    logger: ref.watch(appLoggerProvider),
    accessTokenProvider: tokenProvider,
  ).create(baseUrl);
  ref.onDispose(() => client.close(force: true));
  return client;
}

/// Development-only credential for the strict mock API. Production Auth0
/// composition supplies an [AccessTokenProvider] through the startup boundary.
final class _MockApiAccessTokenProvider implements AccessTokenProvider {
  const _MockApiAccessTokenProvider();

  @override
  Future<String> accessToken({bool forceRefresh = false}) async => 'mock-api-access-token';
}

@Riverpod(keepAlive: true)
String inventoryApiAcceptLanguage(Ref ref) =>
    ref.watch(appLocaleControllerProvider.select((locale) => locale.acceptLanguage));

@Riverpod(keepAlive: true)
Map<String, dynamic> inventoryApiReadHeaders(Ref ref) {
  final profile = ref.watch(validationProbeConfigControllerProvider.select((state) => state.activeDataProfile));
  final count = switch (profile) {
    InventoryDataProfile.small => 2,
    InventoryDataProfile.medium => 5000,
    InventoryDataProfile.large => 10000,
  };
  return {'X-Mock-Count': '$count', 'X-Mock-Gzip': 'true'};
}

@Riverpod(keepAlive: true)
Map<String, dynamic> inventoryApiSubmissionHeaders(Ref ref) {
  final outcome = ref.watch(validationProbeConfigControllerProvider.select((state) => state.activeSendOutcome));
  final error = switch (outcome) {
    SendOutcomeFixture.onlineSuccess => null,
    SendOutcomeFixture.offline || SendOutcomeFixture.transientFailure => 'unavailable',
    SendOutcomeFixture.pessimisticLockConflict => 'pessimistic_lock',
    SendOutcomeFixture.dataConflict => 'conflict',
    SendOutcomeFixture.serverValidation => 'validation',
  };
  return {'X-Mock-Error': ?error};
}

@Riverpod(keepAlive: true)
InventoryRemoteSubmissionService inventoryRemoteSubmissionService(Ref ref) {
  final client = ref.watch(inventoryApiClientProvider);
  if (client == null) {
    final outcome = ref.watch(validationProbeConfigControllerProvider.select((state) => state.activeSendOutcome));
    return FixtureInventorySubmissionService(outcome);
  }
  return ApiInventorySubmissionService(
    api: client.workflows,
    operationsApi: client.operations,
    acceptLanguage: ref.watch(inventoryApiAcceptLanguageProvider),
    additionalHeaders: ref.watch(inventoryApiSubmissionHeadersProvider),
  );
}
