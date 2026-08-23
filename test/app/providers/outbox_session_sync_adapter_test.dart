import 'dart:async';

import 'package:fl_app/data/outbox/coordinator_outbox_session_sync_service.dart';
import 'package:fl_app/data/outbox/in_memory_outbox_repository.dart';
import 'package:fl_app/data/outbox/outbox_sync_coordinator.dart';
import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:fl_app/domain/outbox/outbox_retry_policy.dart';
import 'package:fl_app/domain/outbox/outbox_sender.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('startup fails closed before replay when database integrity cannot be verified', () async {
    final storage = InMemoryOutboxStorage();
    final repository = InMemoryOutboxRepository(storage);
    addTearDown(storage.dispose);
    await repository.enqueue(_operation(operationId: 'operation-a', userId: 'user-a', idempotencyKey: 'key-a'));
    final coordinator = OutboxSyncCoordinator(
      userId: 'user-a',
      repository: repository,
      sender: const _SuccessSender(),
      retryPolicies: FixedOutboxRetryPolicyRegistry(const []),
    );
    final service = CoordinatorOutboxSessionSyncService(
      coordinator,
      repository,
      verifyIntegrity: () async => throw StateError('integrity check failed'),
    );

    await expectLater(service.start(), throwsStateError);

    expect(await repository.countForUser('user-a'), 1);
  });

  test('session count and confirmed discard affect only the authenticated user', () async {
    final storage = InMemoryOutboxStorage();
    final repository = InMemoryOutboxRepository(storage);
    addTearDown(storage.dispose);
    await repository.enqueue(_operation(operationId: 'operation-a', userId: 'user-a', idempotencyKey: 'key-a'));
    await repository.enqueue(_operation(operationId: 'operation-b', userId: 'user-b', idempotencyKey: 'key-b'));
    final coordinator = OutboxSyncCoordinator(
      userId: 'user-a',
      repository: repository,
      sender: const _SuccessSender(),
      retryPolicies: FixedOutboxRetryPolicyRegistry(const []),
    );
    final service = CoordinatorOutboxSessionSyncService(coordinator, repository);

    expect(await service.pendingCount(), 1);
    expect(await service.discardPending(), 1);

    expect(await repository.countForUser('user-a'), 0);
    expect(await repository.countForUser('user-b'), 1);
    expect(coordinator.processDue, throwsStateError);
  });

  test('confirmed discard waits for in-flight sync and leaves no retry wakeup or user record', () async {
    final storage = InMemoryOutboxStorage();
    final repository = InMemoryOutboxRepository(storage);
    addTearDown(storage.dispose);
    await repository.enqueue(_operation(operationId: 'operation-a', userId: 'user-a', idempotencyKey: 'key-a'));
    await repository.enqueue(_operation(operationId: 'operation-b', userId: 'user-b', idempotencyKey: 'key-b'));
    final sender = _BlockingSender();
    final scheduler = _RecordingWakeScheduler();
    final coordinator = OutboxSyncCoordinator(
      userId: 'user-a',
      repository: repository,
      sender: sender,
      retryPolicies: FixedOutboxRetryPolicyRegistry([
        OutboxRetryPolicy(id: 'standard', maxAttempts: 3, initialBackoff: const Duration(seconds: 1)),
      ]),
      scheduler: scheduler,
    );
    final service = CoordinatorOutboxSessionSyncService(coordinator, repository);

    final sync = service.start();
    await sender.started.future;
    var discardCompleted = false;
    final discard = service.discardPending().then((count) {
      discardCompleted = true;
      return count;
    });
    await Future<void>.delayed(Duration.zero);

    expect(discardCompleted, isFalse);
    sender.result.complete(const OutboxSendResult.transientFailure());
    final summary = await sync;

    expect(summary.scheduledForRetry, 0);
    expect(await discard, 1);
    expect(await repository.countForUser('user-a'), 0);
    expect(await repository.countForUser('user-b'), 1);
    expect(scheduler.scheduleCalls, 0);
    expect(coordinator.processDue, throwsStateError);
  });
}

OutboxOperation _operation({required String operationId, required String userId, required String idempotencyKey}) =>
    OutboxOperation(
      operationId: operationId,
      userId: userId,
      type: 'inventory.submission.v2',
      payloadJson: '{}',
      configVersion: 'config-1',
      idempotencyKey: idempotencyKey,
      retryPolicyId: 'standard',
      state: OutboxOperationState.pending,
      attempts: 0,
      createdAt: DateTime.utc(2026),
    );

final class _SuccessSender implements OutboxSender {
  const _SuccessSender();

  @override
  Future<OutboxSendResult> send(OutboxOperation operation, {OutboxSendCancellation? cancellation}) async =>
      const OutboxSendResult.success();
}

final class _BlockingSender implements OutboxSender {
  final Completer<void> started = Completer<void>();
  final Completer<OutboxSendResult> result = Completer<OutboxSendResult>();

  @override
  Future<OutboxSendResult> send(OutboxOperation operation, {OutboxSendCancellation? cancellation}) {
    started.complete();
    return result.future;
  }
}

final class _RecordingWakeScheduler implements OutboxWakeScheduler {
  int scheduleCalls = 0;

  @override
  OutboxScheduledWake schedule(Duration delay, void Function() callback) {
    scheduleCalls++;
    return const _NoOpScheduledWake();
  }
}

final class _NoOpScheduledWake implements OutboxScheduledWake {
  const _NoOpScheduledWake();

  @override
  void cancel() {}
}
