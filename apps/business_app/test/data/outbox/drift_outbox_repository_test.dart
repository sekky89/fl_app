import 'package:drift/native.dart';
import 'package:fl_app/data/outbox/drift_outbox_repository.dart';
import 'package:fl_app/data/outbox/outbox_database.dart';
import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:fl_app/domain/outbox/outbox_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late OutboxDatabase database;
  late DriftOutboxRepository repository;

  setUp(() {
    database = OutboxDatabase(NativeDatabase.memory());
    repository = DriftOutboxRepository(database);
  });

  tearDown(() => database.close());

  test('successful operation is deleted from the outbox', () async {
    await repository.enqueue(operation());
    await repository.claimNextPending(userId: 'user-a', dueAt: DateTime.utc(2026));

    await repository.deleteSucceeded(userId: 'user-a', operationId: 'operation-1');

    expect(await repository.countForUser('user-a'), 0);
  });

  test('failed operation is retained with its failure classification', () async {
    await repository.enqueue(operation());
    await repository.claimNextPending(userId: 'user-a', dueAt: DateTime.utc(2026));

    await repository.markFailed(
      userId: 'user-a',
      operationId: 'operation-1',
      classification: OutboxFailureClassification.permanent,
    );

    expect(await repository.countForUser('user-a'), 1);
    final row = await (database.select(
      database.outboxEntries,
    )..where((entry) => entry.operationId.equals('operation-1'))).getSingle();
    expect(row.state, OutboxOperationState.failed.name);
    expect(row.attempts, 1);
    expect(row.failureClassification, OutboxFailureClassification.permanent.name);
    expect(await repository.loadPending(userId: 'user-a'), isEmpty);
  });

  test('queries and deletion are isolated by user', () async {
    await repository.enqueue(operation());
    await repository.enqueue(operation(operationId: 'operation-2', userId: 'user-b', idempotencyKey: 'key-2'));

    expect(await repository.countForUser('user-a'), 1);
    expect(await repository.countForUser('user-b'), 1);
    expect(await repository.deleteForUser('user-a'), 1);
    expect(await repository.countForUser('user-a'), 0);
    expect(await repository.countForUser('user-b'), 1);
  });

  test('duplicate operation and idempotency identifiers are rejected', () async {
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
    expect(await repository.countForUser('user-a'), 1);
  });

  test('pending returns only due operations and retry increments attempts', () async {
    final now = DateTime.utc(2026, 1, 1, 12);
    await repository.enqueue(operation(createdAt: now));
    await repository.claimNextPending(userId: 'user-a', dueAt: now);
    await repository.markForRetry(
      userId: 'user-a',
      operationId: 'operation-1',
      nextAttemptAt: now.add(const Duration(minutes: 5)),
    );

    expect(await repository.loadPending(userId: 'user-a', dueAt: now), isEmpty);
    expect(await repository.loadPending(userId: 'user-a'), hasLength(1));
    final due = await repository.loadPending(userId: 'user-a', dueAt: now.add(const Duration(minutes: 5)));
    expect(due, hasLength(1));
    expect(due.single.attempts, 1);
    expect(due.single.failureClassification, OutboxFailureClassification.retryable);
  });

  test('invalid JSON payload is rejected without persistence', () async {
    await expectLater(
      repository.enqueue(operation(payloadJson: '{invalid')),
      throwsA(
        isA<OutboxEnqueueException>().having((error) => error.failure, 'failure', OutboxEnqueueFailure.invalidPayload),
      ),
    );
    expect(await repository.countForUser('user-a'), 0);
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

  test('capacity limits reject enqueue without changing existing records', () async {
    repository = DriftOutboxRepository(database, capacity: const OutboxCapacity(maxOperations: 2, maxPayloadBytes: 40));
    await repository.enqueue(operation(payloadJson: '{"value":"12345"}'));
    await repository.enqueue(
      operation(operationId: 'operation-2', idempotencyKey: 'key-2', payloadJson: '{"value":"67890"}'),
    );

    await expectLater(
      repository.enqueue(operation(operationId: 'operation-3', idempotencyKey: 'key-3', payloadJson: '{}')),
      throwsA(
        isA<OutboxEnqueueException>().having(
          (error) => error.failure,
          'failure',
          OutboxEnqueueFailure.capacityExceeded,
        ),
      ),
    );
    expect(await repository.countForUser('user-a'), 2);
  });

  test('payload byte capacity rejects a single oversized request', () async {
    repository = DriftOutboxRepository(database, capacity: const OutboxCapacity(maxOperations: 10, maxPayloadBytes: 3));

    await expectLater(
      repository.enqueue(operation(payloadJson: '{"value":"large"}')),
      throwsA(
        isA<OutboxEnqueueException>().having(
          (error) => error.failure,
          'failure',
          OutboxEnqueueFailure.capacityExceeded,
        ),
      ),
    );
    expect(await repository.countForUser('user-a'), 0);
  });

  test('atomically claims one pending operation across concurrent workers', () async {
    final now = DateTime.utc(2026, 1, 1, 12);
    await repository.enqueue(operation(createdAt: now));

    final claims = await Future.wait([
      repository.claimNextPending(userId: 'user-a', dueAt: now),
      repository.claimNextPending(userId: 'user-a', dueAt: now),
    ]);

    expect(claims.whereType<OutboxOperation>(), hasLength(1));
    expect(claims.whereType<OutboxOperation>().single.state, OutboxOperationState.sending);
    expect(await repository.loadPending(userId: 'user-a'), isEmpty);
  });

  test('recovers only stale sending claims without incrementing attempts', () async {
    final now = DateTime.utc(2026, 1, 1, 12);
    await repository.enqueue(operation(createdAt: now));
    await repository.claimNextPending(userId: 'user-a', dueAt: now);

    expect(
      await repository.recoverStaleSending(userId: 'user-a', staleBefore: now.subtract(const Duration(seconds: 1))),
      0,
    );
    expect(await repository.recoverStaleSending(userId: 'user-a', staleBefore: now), 1);

    final recovered = (await repository.loadPending(userId: 'user-a')).single;
    expect(recovered.attempts, 0);
    expect(recovered.sendingStartedAt, isNull);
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
