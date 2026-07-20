import 'package:api_client/api_client.dart';
import 'package:fl_app/app/providers/app_locale_provider.dart';
import 'package:fl_app/app/providers/validation_probe_config_provider.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/app/logging/app_logging.dart';
import 'package:fl_app/data/api/measured_api_client.dart';
import 'package:fl_app/data/inventory/fixture_inventory_submission_service.dart';
import 'package:fl_app/data/inventory/api_inventory_submission_service.dart';
import 'package:fl_app/data/inventory/offline_inventory_submission_gateway.dart';
import 'package:fl_app/domain/validation/validation_scenario.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_api_providers.g.dart';

/// Owns the generated client for one active validation session.
@Riverpod(keepAlive: true)
ApiClient? inventoryApiClient(Ref ref) {
  final sessionStatus = ref.watch(sessionControllerProvider.select((state) => state.status));
  if (sessionStatus != SessionStatus.ready) return null;
  final source = ref.watch(validationProbeConfigControllerProvider.select((state) => state.activeDataSource));
  if (source == InventoryDataSource.fixture) return null;
  final baseUrl = ref.watch(validationProbeConfigControllerProvider.select((state) => state.activeApiBaseUrl));
  final client = MeasuredApiClientFactory(
    diagnostics: ref.watch(developmentDioDiagnosticsProvider),
    logger: ref.watch(appLoggerProvider),
    performanceLogger: ref.watch(appPerformanceLoggerProvider),
  ).create(baseUrl);
  ref.onDispose(() => client.dio.close(force: true));
  return client;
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
    api: client.getWorkflowsApi(),
    operationsApi: client.getOperationsApi(),
    acceptLanguage: ref.watch(inventoryApiAcceptLanguageProvider),
    additionalHeaders: ref.watch(inventoryApiSubmissionHeadersProvider),
  );
}
