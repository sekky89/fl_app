import 'package:fl_app/app/providers/outbox_session_sync_adapter.dart';
import 'package:fl_app/app/providers/validation_lab_providers.dart';
import 'package:fl_app/data/outbox/connectivity_outbox_sync_trigger.dart';
import 'package:fl_app/data/outbox/outbox_repository_factory.dart';
import 'package:fl_app/data/outbox/outbox_repository_handle.dart';
import 'package:fl_app/data/outbox/outbox_sync_coordinator.dart';
import 'package:fl_app/domain/outbox/outbox_retry_policy.dart';
import 'package:fl_app/domain/outbox/outbox_sender.dart';
import 'package:fl_app/ui/outbox/view_models/outbox_session_sync_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final outboxRepositoryHandleProvider = Provider<OutboxRepositoryHandle>((ref) {
  final handle = createOutboxRepositoryHandle();
  ref.onDispose(handle.dispose);
  return handle;
});

final outboxSenderProvider = Provider<OutboxSender>((ref) {
  final outcome = ref.watch(validationLabControllerProvider.select((state) => state.activeSendOutcome));
  return _FixtureOutboxSender(outcome);
});

final outboxRetryPoliciesProvider = Provider<OutboxRetryPolicyRegistry>(
  (ref) => FixedOutboxRetryPolicyRegistry([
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
  ]),
);

OutboxSessionSyncService createOutboxSessionSyncService(Ref ref, String userId) {
  final repository = ref.watch(outboxRepositoryHandleProvider).repository;
  final coordinator = OutboxSyncCoordinator(
    userId: userId,
    repository: repository,
    sender: ref.watch(outboxSenderProvider),
    retryPolicies: ref.watch(outboxRetryPoliciesProvider),
    trigger: ConnectivityOutboxSyncTrigger(),
  );
  return CoordinatorOutboxSessionSyncService(coordinator, repository);
}

final class _FixtureOutboxSender implements OutboxSender {
  const _FixtureOutboxSender(this.outcome);

  final SendOutcomeFixture outcome;

  @override
  Future<OutboxSendResult> send(operation) async => switch (outcome) {
    SendOutcomeFixture.onlineSuccess => const OutboxSendResult.success(),
    SendOutcomeFixture.offline => const OutboxSendResult.transientFailure(failureCode: 'fixture.offline'),
    SendOutcomeFixture.transientFailure => const OutboxSendResult.transientFailure(failureCode: 'fixture.transient'),
    SendOutcomeFixture.pessimisticLockConflict => const OutboxSendResult.lockConflict(failureCode: 'fixture.lock'),
    SendOutcomeFixture.dataConflict => const OutboxSendResult.dataConflict(failureCode: 'fixture.conflict'),
  };
}
