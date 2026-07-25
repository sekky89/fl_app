import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:fl_app/domain/outbox/outbox_repository.dart';
import 'package:flutter_test/flutter_test.dart';

typedef OutboxRepositoryAccessor = TransactionalOutboxRepository Function();
typedef OutboxRepositoryCapacityReset = Future<void> Function(OutboxCapacity capacity);

void outboxRepositoryContract(
  String adapterName, {
  required OutboxRepositoryAccessor repository,
  required OutboxRepositoryCapacityReset resetWithCapacity,
}) {
  group('$adapterName OutboxRepository contract', () {
    test('orders and limits due pending operations', () async {
      final now = DateTime.utc(2026, 1, 1, 12);
      await repository().enqueue(
        testOutboxOperation(
          operationId: 'operation-later',
          idempotencyKey: 'key-later',
          createdAt: now.add(const Duration(seconds: 1)),
        ),
      );
      await repository().claimNextPending(userId: 'user-a', dueAt: now.add(const Duration(minutes: 2)));
      await repository().markForRetry(
        userId: 'user-a',
        operationId: 'operation-later',
        nextAttemptAt: now.add(const Duration(minutes: 1)),
      );
      await repository().enqueue(
        testOutboxOperation(operationId: 'operation-b', idempotencyKey: 'key-b', createdAt: now),
      );
      await repository().enqueue(
        testOutboxOperation(operationId: 'operation-a', idempotencyKey: 'key-a', createdAt: now),
      );

      final due = await repository().loadPending(userId: 'user-a', dueAt: now, limit: 2);

      expect(due.map((operation) => operation.operationId), ['operation-a', 'operation-b']);
      expect(due, isA<List<OutboxOperation>>());
    });

    test('keeps retry and permanent failures observable until deletion', () async {
      final now = DateTime.utc(2026, 1, 1, 12);
      await repository().enqueue(testOutboxOperation(createdAt: now));
      await repository().claimNextPending(userId: 'user-a', dueAt: now);
      await repository().markForRetry(
        userId: 'user-a',
        operationId: 'operation-1',
        nextAttemptAt: now.add(const Duration(minutes: 1)),
      );

      final retry = (await repository().loadPending(userId: 'user-a')).single;
      expect(retry.attempts, 1);
      expect(retry.failureClassification, OutboxFailureClassification.retryable);

      await repository().claimNextPending(userId: 'user-a', dueAt: now.add(const Duration(minutes: 1)));
      await repository().markFailed(
        userId: 'user-a',
        operationId: 'operation-1',
        classification: OutboxFailureClassification.permanent,
      );

      expect(await repository().loadPending(userId: 'user-a'), isEmpty);
      expect(await repository().countForUser('user-a'), 1);
      expect(await repository().deleteForUser('user-a'), 1);
    });

    test('rejects duplicate identifiers and invalid payloads', () async {
      await repository().enqueue(testOutboxOperation());

      await expectLater(
        repository().enqueue(testOutboxOperation(idempotencyKey: 'another-key')),
        throwsA(
          isA<OutboxEnqueueException>().having(
            (error) => error.failure,
            'failure',
            OutboxEnqueueFailure.duplicateOperation,
          ),
        ),
      );
      await expectLater(
        repository().enqueue(testOutboxOperation(operationId: 'operation-2')),
        throwsA(
          isA<OutboxEnqueueException>().having(
            (error) => error.failure,
            'failure',
            OutboxEnqueueFailure.duplicateIdempotencyKey,
          ),
        ),
      );
      await expectLater(
        repository().enqueue(
          testOutboxOperation(operationId: 'operation-3', idempotencyKey: 'key-3', payloadJson: '{invalid'),
        ),
        throwsA(
          isA<OutboxEnqueueException>().having(
            (error) => error.failure,
            'failure',
            OutboxEnqueueFailure.invalidPayload,
          ),
        ),
      );
      expect(await repository().countForUser('user-a'), 1);
    });

    test('isolates records and deletion by user', () async {
      await repository().enqueue(testOutboxOperation());
      await repository().enqueue(
        testOutboxOperation(operationId: 'operation-2', userId: 'user-b', idempotencyKey: 'key-2'),
      );

      await repository().deleteSucceeded(userId: 'user-b', operationId: 'operation-1');
      expect(await repository().countForUser('user-a'), 1);
      expect(await repository().countForUser('user-b'), 1);
      expect(await repository().deleteForUser('user-b'), 1);
      expect(await repository().countForUser('user-a'), 1);
    });

    test('deletes a successful operation', () async {
      await repository().enqueue(testOutboxOperation());
      await repository().claimNextPending(userId: 'user-a', dueAt: DateTime.utc(2026));

      await repository().deleteSucceeded(userId: 'user-a', operationId: 'operation-1');

      expect(await repository().countForUser('user-a'), 0);
    });

    test('rolls enqueue back when a related local write fails', () async {
      await expectLater(
        repository().transaction(() async {
          await repository().enqueue(testOutboxOperation());
          throw StateError('related local write failed');
        }),
        throwsStateError,
      );

      expect(await repository().countForUser('user-a'), 0);
    });

    test('enforces queue count capacity without changing existing records', () async {
      await resetWithCapacity(const OutboxCapacity(maxOperations: 1, maxPayloadBytes: 100));
      await repository().enqueue(testOutboxOperation());

      await expectLater(
        repository().enqueue(testOutboxOperation(operationId: 'operation-2', idempotencyKey: 'key-2')),
        throwsA(
          isA<OutboxEnqueueException>().having(
            (error) => error.failure,
            'failure',
            OutboxEnqueueFailure.capacityExceeded,
          ),
        ),
      );
      expect(await repository().countForUser('user-a'), 1);
    });

    test('rejects a payload larger than byte capacity', () async {
      await resetWithCapacity(const OutboxCapacity(maxOperations: 10, maxPayloadBytes: 3));

      await expectLater(
        repository().enqueue(testOutboxOperation(payloadJson: '{"value":"large"}')),
        throwsA(
          isA<OutboxEnqueueException>().having(
            (error) => error.failure,
            'failure',
            OutboxEnqueueFailure.capacityExceeded,
          ),
        ),
      );
      expect(await repository().countForUser('user-a'), 0);
    });

    test('claims due work and recovers only stale sending operations', () async {
      final now = DateTime.utc(2026, 1, 1, 12);
      await repository().enqueue(testOutboxOperation(createdAt: now));

      final claimed = await repository().claimNextPending(userId: 'user-a', dueAt: now);

      expect(claimed?.state, OutboxOperationState.sending);
      expect(await repository().claimNextPending(userId: 'user-a', dueAt: now), isNull);
      expect(
        await repository().recoverStaleSending(userId: 'user-a', staleBefore: now.subtract(const Duration(seconds: 1))),
        0,
      );
      expect(await repository().recoverStaleSending(userId: 'user-a', staleBefore: now), 1);
      final recovered = (await repository().loadPending(userId: 'user-a')).single;
      expect(recovered.attempts, 0);
      expect(recovered.sendingStartedAt, isNull);
    });
  });
}

OutboxOperation testOutboxOperation({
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
