import 'package:fl_app/data/outbox/in_memory_outbox_repository.dart';
import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:fl_app/domain/outbox/outbox_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late InMemoryOutboxRepository repository;

  setUp(() => repository = InMemoryOutboxRepository());
  tearDown(() => repository.dispose());

  test('orders and limits due pending operations consistently with Drift', () async {
    final now = DateTime.utc(2026, 1, 1, 12);
    await repository.enqueue(
      operation(
        operationId: 'operation-later',
        idempotencyKey: 'key-later',
        createdAt: now.add(const Duration(seconds: 1)),
      ),
    );
    await repository.claimNextPending(userId: 'user-a', dueAt: now.add(const Duration(minutes: 2)));
    await repository.markForRetry(
      userId: 'user-a',
      operationId: 'operation-later',
      nextAttemptAt: now.add(const Duration(minutes: 1)),
    );
    await repository.enqueue(operation(operationId: 'operation-b', idempotencyKey: 'key-b', createdAt: now));
    await repository.enqueue(operation(operationId: 'operation-a', idempotencyKey: 'key-a', createdAt: now));

    final due = await repository.loadPending(userId: 'user-a', dueAt: now, limit: 2);

    expect(due.map((operation) => operation.operationId), ['operation-a', 'operation-b']);
    expect(due, isA<List<OutboxOperation>>());
  });

  test('keeps retry and permanent failures observable until deletion', () async {
    final now = DateTime.utc(2026, 1, 1, 12);
    await repository.enqueue(operation(createdAt: now));
    await repository.claimNextPending(userId: 'user-a', dueAt: now);
    await repository.markForRetry(
      userId: 'user-a',
      operationId: 'operation-1',
      nextAttemptAt: now.add(const Duration(minutes: 1)),
    );

    final retry = (await repository.loadPending(userId: 'user-a')).single;
    expect(retry.attempts, 1);
    expect(retry.failureClassification, OutboxFailureClassification.retryable);

    await repository.claimNextPending(userId: 'user-a', dueAt: now.add(const Duration(minutes: 1)));
    await repository.markFailed(
      userId: 'user-a',
      operationId: 'operation-1',
      classification: OutboxFailureClassification.permanent,
    );

    expect(await repository.loadPending(userId: 'user-a'), isEmpty);
    expect(await repository.countForUser('user-a'), 1);
    expect(await repository.deleteForUser('user-a'), 1);
  });

  test('rejects duplicate identifiers and invalid payloads', () async {
    await repository.enqueue(operation());

    await expectLater(
      repository.enqueue(operation(idempotencyKey: 'another-key')),
      throwsA(
        isA<OutboxEnqueueException>().having(
          (error) => error.failure,
          'failure',
          OutboxEnqueueFailure.duplicateOperation,
        ),
      ),
    );
    await expectLater(
      repository.enqueue(operation(operationId: 'operation-2')),
      throwsA(
        isA<OutboxEnqueueException>().having(
          (error) => error.failure,
          'failure',
          OutboxEnqueueFailure.duplicateIdempotencyKey,
        ),
      ),
    );
    await expectLater(
      repository.enqueue(operation(operationId: 'operation-3', idempotencyKey: 'key-3', payloadJson: '{invalid')),
      throwsA(
        isA<OutboxEnqueueException>().having((error) => error.failure, 'failure', OutboxEnqueueFailure.invalidPayload),
      ),
    );
  });

  test('isolates records by user and releases memory on dispose', () async {
    await repository.enqueue(operation());
    await repository.enqueue(operation(operationId: 'operation-2', userId: 'user-b', idempotencyKey: 'key-2'));

    await repository.deleteSucceeded(userId: 'user-b', operationId: 'operation-1');
    expect(await repository.countForUser('user-a'), 1);
    expect(await repository.deleteForUser('user-b'), 1);

    await repository.dispose();
    await expectLater(repository.countForUser('user-a'), throwsStateError);
  });

  test('transaction rolls enqueue back when a related local write fails', () async {
    await expectLater(
      repository.transaction(() async {
        await repository.enqueue(operation());
        throw StateError('related local write failed');
      }),
      throwsStateError,
    );

    expect(await repository.countForUser('user-a'), 0);
  });

  test('enforces queue count and payload byte capacity', () async {
    await repository.dispose();
    repository = InMemoryOutboxRepository(capacity: const OutboxCapacity(maxOperations: 1, maxPayloadBytes: 100));
    await repository.enqueue(operation());

    await expectLater(
      repository.enqueue(operation(operationId: 'operation-2', idempotencyKey: 'key-2')),
      throwsA(
        isA<OutboxEnqueueException>().having(
          (error) => error.failure,
          'failure',
          OutboxEnqueueFailure.capacityExceeded,
        ),
      ),
    );
    expect(await repository.countForUser('user-a'), 1);
  });

  test('claim makes sending observable and stale recovery restores pending', () async {
    final now = DateTime.utc(2026, 1, 1, 12);
    await repository.enqueue(operation(createdAt: now));

    final claimed = await repository.claimNextPending(userId: 'user-a', dueAt: now);

    expect(claimed?.state, OutboxOperationState.sending);
    expect((await repository.watchStatus('user-a').first).isSynchronizing, isTrue);
    expect(await repository.claimNextPending(userId: 'user-a', dueAt: now), isNull);
    expect(await repository.recoverStaleSending(userId: 'user-a', staleBefore: now), 1);
    expect((await repository.loadPending(userId: 'user-a')).single.attempts, 0);
  });
}

OutboxOperation operation({
  String operationId = 'operation-1',
  String userId = 'user-a',
  String idempotencyKey = 'key-1',
  String payloadJson = '{"quantity":1}',
  DateTime? createdAt,
}) => OutboxOperation(
  operationId: operationId,
  userId: userId,
  type: 'inventory.submit',
  payloadJson: payloadJson,
  configVersion: 'config-1',
  idempotencyKey: idempotencyKey,
  retryPolicyId: 'standard-update',
  state: OutboxOperationState.pending,
  attempts: 0,
  createdAt: createdAt ?? DateTime.utc(2026),
);
