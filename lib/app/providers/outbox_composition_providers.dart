import 'package:fl_app/app/providers/outbox_session_sync_adapter.dart';
import 'package:fl_app/app/logging/app_logging.dart';
import 'package:fl_app/app/logging/development_trace_logging.dart';
import 'package:fl_app/app/providers/inventory_api_providers.dart';
import 'package:fl_app/app/providers/validation_probe_config_provider.dart';
import 'package:fl_app/domain/validation/validation_scenario.dart';
import 'package:fl_app/data/outbox/connectivity_outbox_sync_trigger.dart';
import 'package:fl_app/data/outbox/app_lifecycle_outbox_sync_trigger.dart';
import 'package:fl_app/data/outbox/outbox_repository_factory.dart';
import 'package:fl_app/data/outbox/outbox_repository_handle.dart';
import 'package:fl_app/data/outbox/outbox_sync_coordinator.dart';
import 'package:fl_app/data/inventory/inventory_submission_command_codec.dart';
import 'package:fl_app/data/inventory/offline_inventory_submission_gateway.dart';
import 'package:fl_app/domain/outbox/outbox_retry_policy.dart';
import 'package:fl_app/domain/outbox/outbox_sender.dart';
import 'package:fl_app/domain/outbox/outbox_status_repository.dart';
import 'package:fl_app/application/outbox/use_cases/outbox_status_use_cases.dart';
import 'package:fl_app/application/outbox/outbox_session_sync_service.dart';
import 'package:fl_app/domain/outbox/outbox_sync_trigger.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'outbox_composition_providers.g.dart';

@Riverpod(keepAlive: true)
OutboxRepositoryHandle outboxRepositoryHandle(Ref ref) {
  final handle = createOutboxRepositoryHandle();
  ref.onDispose(handle.dispose);
  return handle;
}

/// Exposes the status capability of the platform-selected outbox without
/// leaking Drift into Login-session UI.
@Riverpod(keepAlive: true)
OutboxStatusRepository outboxStatusRepository(Ref ref) {
  final repository = ref.watch(outboxRepositoryHandleProvider).repository;
  if (repository is OutboxStatusRepository) {
    if (!kDebugMode) return repository as OutboxStatusRepository;
    final runtime = ref.watch(developmentTraceRuntimeProvider);
    return runtime == null
        ? repository as OutboxStatusRepository
        : OutboxStatusRepositoryDevelopmentTraceProxy(repository as OutboxStatusRepository, runtime);
  }
  throw StateError('The selected outbox repository does not expose status');
}

@riverpod
OutboxStatusUseCases outboxStatusUseCases(Ref ref) {
  final useCases = OutboxStatusUseCases(ref.watch(outboxStatusRepositoryProvider));
  if (!kDebugMode) return useCases;
  final runtime = ref.watch(developmentTraceRuntimeProvider);
  return runtime == null ? useCases : OutboxStatusUseCasesDevelopmentTraceProxy(useCases, runtime);
}

@Riverpod(keepAlive: true)
OutboxSender outboxSender(Ref ref) {
  final outcome = ref.watch(validationProbeConfigControllerProvider.select((state) => state.activeSendOutcome));
  const codec = InventorySubmissionCommandCodec();
  return _OperationRoutingOutboxSender(
    inventoryOperationType: codec.operationType,
    inventory: InventorySubmissionOutboxSender(
      remote: ref.watch(inventoryRemoteSubmissionServiceProvider),
      codec: codec,
    ),
    fallback: _FixtureOutboxSender(outcome),
  );
}

@Riverpod(keepAlive: true)
OutboxRetryPolicyRegistry outboxRetryPolicies(Ref ref) => FixedOutboxRetryPolicyRegistry([
  OutboxRetryPolicy(
    id: 'standard',
    maxAttempts: 5,
    initialBackoff: const Duration(seconds: 2),
    retryableOutcomes: const {OutboxSendOutcome.transientFailure},
  ),
  OutboxRetryPolicy(
    id: 'lock-retry',
    maxAttempts: 5,
    initialBackoff: const Duration(seconds: 1),
    retryableOutcomes: const {OutboxSendOutcome.transientFailure, OutboxSendOutcome.lockConflict},
  ),
]);

OutboxSessionSyncService createOutboxSessionSyncService(Ref ref, String userId) {
  final handle = ref.watch(outboxRepositoryHandleProvider);
  final repository = handle.repository;
  final coordinator = OutboxSyncCoordinator(
    userId: userId,
    repository: repository,
    sender: ref.watch(outboxSenderProvider),
    retryPolicies: ref.watch(outboxRetryPoliciesProvider),
    trigger: MergedOutboxSyncTrigger([ConnectivityOutboxSyncTrigger(), AppLifecycleOutboxSyncTrigger()]),
    logger: ref.watch(appLoggerProvider),
    performanceLogger: ref.watch(appPerformanceLoggerProvider),
  );
  return CoordinatorOutboxSessionSyncService(coordinator, repository, verifyIntegrity: handle.verifyIntegrity);
}

final class _OperationRoutingOutboxSender implements OutboxSender {
  const _OperationRoutingOutboxSender({
    required this.inventoryOperationType,
    required this.inventory,
    required this.fallback,
  });

  final String inventoryOperationType;
  final OutboxSender inventory;
  final OutboxSender fallback;

  @override
  Future<OutboxSendResult> send(operation, {OutboxSendCancellation? cancellation}) =>
      operation.type == inventoryOperationType
      ? inventory.send(operation, cancellation: cancellation)
      : fallback.send(operation, cancellation: cancellation);
}

final class _FixtureOutboxSender implements OutboxSender {
  const _FixtureOutboxSender(this.outcome);

  final SendOutcomeFixture outcome;

  @override
  Future<OutboxSendResult> send(operation, {OutboxSendCancellation? cancellation}) async => switch (outcome) {
    SendOutcomeFixture.onlineSuccess => const OutboxSendResult.success(),
    SendOutcomeFixture.offline => const OutboxSendResult.transientFailure(failureCode: 'fixture.offline'),
    SendOutcomeFixture.transientFailure => const OutboxSendResult.transientFailure(failureCode: 'fixture.transient'),
    SendOutcomeFixture.pessimisticLockConflict => const OutboxSendResult.lockConflict(failureCode: 'fixture.lock'),
    SendOutcomeFixture.dataConflict => const OutboxSendResult.dataConflict(failureCode: 'fixture.conflict'),
    SendOutcomeFixture.serverValidation => const OutboxSendResult.permanentFailure(failureCode: 'fixture.validation'),
  };
}
