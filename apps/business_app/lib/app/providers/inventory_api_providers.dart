import 'dart:ui';

import 'package:api_client/api_client.dart';
import 'package:fl_app/app/providers/validation_lab_providers.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/core/logging/app_logging.dart';
import 'package:fl_app/data/api/measured_api_client.dart';
import 'package:fl_app/data/inventory/fixture_inventory_dataset.dart';
import 'package:fl_app/data/inventory/fixture_inventory_submission_service.dart';
import 'package:fl_app/data/inventory/api_inventory_submission_service.dart';
import 'package:fl_app/data/inventory/offline_inventory_submission_gateway.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Owns the generated client for one active validation session.
final inventoryApiClientProvider = Provider<ApiClient?>((ref) {
  final sessionStatus = ref.watch(sessionControllerProvider.select((state) => state.status));
  if (sessionStatus != SessionStatus.ready) return null;
  final source = ref.watch(validationLabControllerProvider.select((state) => state.activeDataSource));
  if (source == InventoryDataSource.fixture) return null;
  final baseUrl = ref.watch(validationLabControllerProvider.select((state) => state.activeApiBaseUrl));
  final client = MeasuredApiClientFactory(diagnostics: ref.watch(developmentDioDiagnosticsProvider)).create(baseUrl);
  ref.onDispose(() => client.dio.close(force: true));
  return client;
});

final inventoryApiAcceptLanguageProvider = Provider<String>((ref) {
  final languageCode = PlatformDispatcher.instance.locale.languageCode;
  return languageCode == 'ja' ? 'ja' : 'en';
});

final inventoryApiReadHeadersProvider = Provider<Map<String, dynamic>>((ref) {
  final profile = ref.watch(validationLabControllerProvider.select((state) => state.activeDataProfile));
  final count = switch (profile) {
    InventoryDataProfile.small => 2,
    InventoryDataProfile.medium => 5000,
    InventoryDataProfile.large => 10000,
  };
  return {'X-Mock-Count': '$count', 'X-Mock-Gzip': 'true'};
});

final inventoryApiSubmissionHeadersProvider = Provider<Map<String, dynamic>>((ref) {
  final outcome = ref.watch(validationLabControllerProvider.select((state) => state.activeSendOutcome));
  final error = switch (outcome) {
    SendOutcomeFixture.onlineSuccess => null,
    SendOutcomeFixture.offline || SendOutcomeFixture.transientFailure => 'unavailable',
    SendOutcomeFixture.pessimisticLockConflict => 'pessimistic_lock',
    SendOutcomeFixture.dataConflict => 'conflict',
    SendOutcomeFixture.serverValidation => 'validation',
  };
  return {'X-Mock-Error': ?error};
});

final inventoryRemoteSubmissionServiceProvider = Provider<InventoryRemoteSubmissionService>((ref) {
  final client = ref.watch(inventoryApiClientProvider);
  if (client == null) {
    final outcome = ref.watch(validationLabControllerProvider.select((state) => state.activeSendOutcome));
    return FixtureInventorySubmissionService(outcome);
  }
  return ApiInventorySubmissionService(
    api: client.getWorkflowsApi(),
    operationsApi: client.getOperationsApi(),
    acceptLanguage: ref.watch(inventoryApiAcceptLanguageProvider),
    additionalHeaders: ref.watch(inventoryApiSubmissionHeadersProvider),
  );
});
