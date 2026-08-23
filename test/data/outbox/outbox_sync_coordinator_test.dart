import 'dart:async';

import 'package:clock/clock.dart';
import 'package:drift/native.dart';
import 'package:fl_app/data/outbox/drift_outbox_repository.dart';
import 'package:fl_app/data/outbox/outbox_database.dart';
import 'package:fl_app/data/outbox/outbox_sync_coordinator.dart';
import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:fl_app/domain/outbox/outbox_retry_policy.dart';
import 'package:fl_app/domain/outbox/outbox_sender.dart';
import 'package:fl_app/domain/outbox/outbox_sync_trigger.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late OutboxDatabase database;
  late DriftOutboxRepository repository;
  late DateTime now;
  late FakeWakeScheduler scheduler;

  setUp(() {
    database = OutboxDatabase(NativeDatabase.memory());
    repository = DriftOutboxRepository(database);
    now = DateTime.utc(2026, 7, 20, 10);
    scheduler = FakeWakeScheduler();
  });

  tearDown(() => database.close());

  OutboxSyncCoordinator coordinator(
    OutboxSender sender, {
    Iterable<OutboxRetryPolicy>? policies,
    OutboxSyncTrigger trigger = const NoOpOutboxSyncTrigger(),
  }) => OutboxSyncCoordinator(
    userId: 'user-a',
    repository: repository,
    sender: sender,
    retryPolicies: FixedOutboxRetryPolicyRegistry(policies ?? [standardPolicy()]),
    trigger: trigger,
    clock: Clock(() => now),
    scheduler: scheduler,
    jitterSource: () => 0.5,
  );

  Future<OutboxEntry> loadEntry(String operationId) =>
      (database.select(database.outboxEntries)..where((row) => row.operationId.equals(operationId))).getSingle();

  test('start automatically sends due operations and deletes successes', () async {
    await repository.enqueue(operation(createdAt: now));
    final sender = SequenceSender([const OutboxSendResult.success()]);
    final sync = coordinator(sender);

    final summary = await sync.start();

    expect(summary.succeeded, 1);
    expect(sender.sent.map((item) => item.operationId), ['operation-1']);
    expect(sender.sent.single.state, OutboxOperationState.sending);
    expect(await repository.countForUser('user-a'), 0);
    await sync.dispose();
  });

  test('transient failure schedules exponential retry and scheduled wake sends it', () async {
    await repository.enqueue(operation(createdAt: now));
    final sender = SequenceSender([
      const OutboxSendResult.transientFailure(failureCode: 'network.timeout'),
      const OutboxSendResult.success(),
    ]);
    final sync = coordinator(sender);

    final first = await sync.start();

    expect(first.scheduledForRetry, 1);
    final pending = (await repository.loadPending(userId: 'user-a')).single;
    expect(pending.attempts, 1);
    expect(pending.nextAttemptAt?.isAtSameMomentAs(now.add(const Duration(seconds: 10))), isTrue);
    expect(scheduler.delay, const Duration(seconds: 10));

    now = now.add(const Duration(seconds: 10));
    scheduler.fire();
    final second = await sync.processDue();

    expect(second.succeeded, 1);
    expect(sender.sent, hasLength(2));
    expect(await repository.countForUser('user-a'), 0);
    await sync.dispose();
  });

  test('retry exhaustion retains failed operation', () async {
    await repository.enqueue(operation(createdAt: now, attempts: 2));
    final sync = coordinator(
      SequenceSender([const OutboxSendResult.transientFailure()]),
      policies: [standardPolicy(maxAttempts: 3)],
    );

    final summary = await sync.start();

    expect(summary.failed, 1);
    final row = await loadEntry('operation-1');
    expect(row.state, OutboxOperationState.failed.name);
    expect(row.attempts, 3);
    expect(row.failureClassification, OutboxFailureClassification.retryExhausted.name);
    expect(row.failureCause, OutboxFailureCause.transient.name);
    await sync.dispose();
  });

  test('permanent and data conflict failures are retained without automatic retry', () async {
    await repository.enqueue(operation(operationId: 'permanent', idempotencyKey: 'key-p', createdAt: now));
    await repository.enqueue(
      operation(operationId: 'conflict', idempotencyKey: 'key-c', createdAt: now.add(const Duration(seconds: 1))),
    );
    final sync = coordinator(
      SequenceSender([
        const OutboxSendResult.permanentFailure(failureCode: 'validation.invalid'),
        const OutboxSendResult.dataConflict(failureCode: 'version.mismatch'),
      ]),
    );

    final summary = await sync.start();

    expect(summary.failed, 2);
    expect(summary.conflicted, 1);
    final permanent = await loadEntry('permanent');
    final conflict = await loadEntry('conflict');
    expect(permanent.failureClassification, OutboxFailureClassification.permanent.name);
    expect(permanent.failureCause, OutboxFailureCause.permanent.name);
    expect(permanent.failureCode, 'validation.invalid');
    expect(conflict.failureClassification, OutboxFailureClassification.permanent.name);
    expect(conflict.failureCause, OutboxFailureCause.dataConflict.name);
    expect(conflict.failureCode, 'version.mismatch');
    expect(scheduler.delay, isNull);
    await sync.dispose();
  });

  test('operation-selected policy controls whether lock conflict retries', () async {
    await repository.enqueue(operation(operationId: 'standard', idempotencyKey: 'key-s', createdAt: now));
    await repository.enqueue(
      operation(operationId: 'locked', idempotencyKey: 'key-l', retryPolicyId: 'pessimistic-lock', createdAt: now),
    );
    final sync = coordinator(
      SequenceSender(const [OutboxSendResult.lockConflict(), OutboxSendResult.lockConflict()]),
      policies: [
        standardPolicy(),
        OutboxRetryPolicy(
          id: 'pessimistic-lock',
          maxAttempts: 4,
          initialBackoff: const Duration(seconds: 2),
          retryableOutcomes: const {OutboxSendOutcome.transientFailure, OutboxSendOutcome.lockConflict},
        ),
      ],
    );

    final summary = await sync.start();

    expect(summary.failed, 1);
    expect(summary.scheduledForRetry, 1);
    expect((await loadEntry('standard')).state, OutboxOperationState.failed.name);
    final locked = await loadEntry('locked');
    expect(locked.state, OutboxOperationState.pending.name);
    expect(locked.nextAttemptAt?.isAtSameMomentAs(now.add(const Duration(seconds: 2))), isTrue);
    await sync.dispose();
  });

  test('concurrent process requests share one send and do not duplicate an operation', () async {
    await repository.enqueue(operation(createdAt: now));
    final sender = BlockingSender();
    final sync = coordinator(sender);

    final first = sync.processDue();
    final second = sync.processDue();
    await sender.started.future;
    expect(sender.calls, 1);

    sender.complete(const OutboxSendResult.success());
    await Future.wait([first, second]);

    expect(sender.calls, 1);
    expect(await repository.countForUser('user-a'), 0);
    await sync.dispose();
  });

  test('startup recovers an operation left sending by a terminated session', () async {
    await repository.enqueue(operation(createdAt: now));
    await repository.claimNextPending(userId: 'user-a', dueAt: now.subtract(const Duration(minutes: 1)));
    final sender = SequenceSender([const OutboxSendResult.success()]);
    final sync = coordinator(sender);

    final summary = await sync.start();

    expect(summary.succeeded, 1);
    expect(sender.sent.single.state, OutboxOperationState.sending);
    expect(await repository.countForUser('user-a'), 0);
    await sync.dispose();
  });

  test('trigger notification processes newly queued work but is not treated as reachability proof', () async {
    final trigger = ManualSyncTrigger();
    final sender = SequenceSender([const OutboxSendResult.transientFailure()]);
    final sync = coordinator(sender, trigger: trigger);
    await sync.start();
    await repository.enqueue(operation(createdAt: now));

    trigger.notify();
    final summary = await sync.processDue();

    expect(summary.scheduledForRetry, 1);
    expect(sender.sent, hasLength(1));
    expect((await repository.loadPending(userId: 'user-a')).single.attempts, 1);
    await sync.dispose();
    await trigger.close();
  });

  test('retry policy uses capped exponential backoff', () {
    final policy = OutboxRetryPolicy(
      id: 'policy',
      maxAttempts: 10,
      initialBackoff: const Duration(seconds: 3),
      maximumBackoff: const Duration(seconds: 10),
    );

    expect(policy.backoffAfter(completedAttempt: 1, jitterUnit: 0.5), const Duration(seconds: 3));
    expect(policy.backoffAfter(completedAttempt: 2, jitterUnit: 0.5), const Duration(seconds: 6));
    expect(policy.backoffAfter(completedAttempt: 3, jitterUnit: 0.5), const Duration(seconds: 10));
    expect(policy.backoffAfter(completedAttempt: 8, jitterUnit: 0.5), const Duration(seconds: 10));
  });

  test('retry policy applies bounded jitter around exponential backoff', () {
    final policy = OutboxRetryPolicy(
      id: 'policy',
      maxAttempts: 3,
      initialBackoff: const Duration(seconds: 10),
      maximumBackoff: const Duration(minutes: 1),
      jitterRatio: 0.2,
    );

    expect(policy.backoffAfter(completedAttempt: 1, jitterUnit: 0), const Duration(seconds: 8));
    expect(policy.backoffAfter(completedAttempt: 1, jitterUnit: 0.5), const Duration(seconds: 10));
    expect(policy.backoffAfter(completedAttempt: 1, jitterUnit: 1), const Duration(seconds: 12));
  });

  test('send timeout cancels transport and schedules a retry', () async {
    await repository.enqueue(operation(createdAt: now));
    final sender = CancellationAwareSender();
    final sync = coordinator(
      sender,
      policies: [
        OutboxRetryPolicy(
          id: 'standard-update',
          maxAttempts: 3,
          initialBackoff: const Duration(seconds: 10),
          sendTimeout: const Duration(milliseconds: 1),
        ),
      ],
    );

    final summary = await sync.start();

    expect(summary.scheduledForRetry, 1);
    expect(sender.cancelled, isTrue);
    expect((await repository.loadPending(userId: 'user-a')).single.failureCode, 'sender.timeout');
    await sync.dispose();
  });

  test('dispose cancels an active send without persisting a false outcome', () async {
    await repository.enqueue(operation(createdAt: now));
    final sender = CancellationAwareSender();
    final sync = coordinator(sender);

    final processing = sync.processDue();
    await sender.started.future;
    await sync.dispose();
    await processing;

    expect(sender.cancelled, isTrue);
    expect((await loadEntry('operation-1')).state, OutboxOperationState.sending.name);
  });
}

OutboxRetryPolicy standardPolicy({int maxAttempts = 3}) => OutboxRetryPolicy(
  id: 'standard-update',
  maxAttempts: maxAttempts,
  initialBackoff: const Duration(seconds: 10),
  maximumBackoff: const Duration(minutes: 1),
);

OutboxOperation operation({
  String operationId = 'operation-1',
  String idempotencyKey = 'key-1',
  String retryPolicyId = 'standard-update',
  int attempts = 0,
  required DateTime createdAt,
}) => OutboxOperation(
  operationId: operationId,
  userId: 'user-a',
  type: 'inventory.submit',
  payloadJson: '{"quantity":1}',
  configVersion: 'config-1',
  idempotencyKey: idempotencyKey,
  retryPolicyId: retryPolicyId,
  state: OutboxOperationState.pending,
  attempts: attempts,
  createdAt: createdAt,
);

final class SequenceSender implements OutboxSender {
  SequenceSender(List<OutboxSendResult> results) : _results = List.of(results);

  final List<OutboxSendResult> _results;
  final List<OutboxOperation> sent = [];

  @override
  Future<OutboxSendResult> send(OutboxOperation operation, {OutboxSendCancellation? cancellation}) async {
    sent.add(operation);
    return _results.removeAt(0);
  }
}

final class BlockingSender implements OutboxSender {
  final Completer<void> started = Completer<void>();
  final Completer<OutboxSendResult> _result = Completer<OutboxSendResult>();
  int calls = 0;

  @override
  Future<OutboxSendResult> send(OutboxOperation operation, {OutboxSendCancellation? cancellation}) {
    calls++;
    if (!started.isCompleted) started.complete();
    return _result.future;
  }

  void complete(OutboxSendResult result) => _result.complete(result);
}

final class CancellationAwareSender implements OutboxSender {
  final Completer<void> started = Completer<void>();
  bool cancelled = false;

  @override
  Future<OutboxSendResult> send(OutboxOperation operation, {OutboxSendCancellation? cancellation}) {
    final result = Completer<OutboxSendResult>();
    cancellation?.addListener(() {
      cancelled = true;
      if (!result.isCompleted) {
        result.complete(const OutboxSendResult.transientFailure(failureCode: 'sender.cancelled'));
      }
    });
    started.complete();
    return result.future;
  }
}

final class ManualSyncTrigger implements OutboxSyncTrigger {
  final StreamController<void> _controller = StreamController<void>();

  @override
  Stream<void> get events => _controller.stream;

  void notify() => _controller.add(null);

  Future<void> close() => _controller.close();
}

final class FakeWakeScheduler implements OutboxWakeScheduler {
  Duration? delay;
  void Function()? _callback;

  @override
  OutboxScheduledWake schedule(Duration delay, void Function() callback) {
    this.delay = delay;
    _callback = callback;
    return _FakeScheduledWake(() {
      if (identical(_callback, callback)) _callback = null;
    });
  }

  void fire() {
    final callback = _callback;
    _callback = null;
    callback?.call();
  }
}

final class _FakeScheduledWake implements OutboxScheduledWake {
  _FakeScheduledWake(this._cancel);

  final void Function() _cancel;

  @override
  void cancel() => _cancel();
}
