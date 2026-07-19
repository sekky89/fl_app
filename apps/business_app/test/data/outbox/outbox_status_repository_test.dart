import 'dart:io';

import 'package:drift/native.dart';
import 'package:fl_app/data/outbox/drift_outbox_repository.dart';
import 'package:fl_app/data/outbox/in_memory_outbox_repository.dart';
import 'package:fl_app/data/outbox/outbox_database.dart';
import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:fl_app/domain/outbox/outbox_repository.dart';
import 'package:fl_app/domain/outbox/outbox_status_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final implementation in ['memory', 'drift']) {
    group('$implementation status repository', () {
      late _Repositories repositories;

      setUp(() {
        if (implementation == 'memory') {
          final repository = InMemoryOutboxRepository();
          repositories = (queue: repository, status: repository, close: repository.dispose);
        } else {
          final database = OutboxDatabase(NativeDatabase.memory());
          final repository = DriftOutboxRepository(database);
          repositories = (queue: repository, status: repository, close: database.close);
        }
      });

      tearDown(() => repositories.close());

      test('watches pending and failed counts for one user', () async {
        final statuses = repositories.status.watchStatus('user-a').take(3).toList();
        await Future<void>.delayed(Duration.zero);

        await repositories.queue.enqueue(operation());
        await repositories.queue.markFailed(
          userId: 'user-a',
          operationId: 'operation-1',
          classification: OutboxFailureClassification.retryExhausted,
          cause: OutboxFailureCause.transient,
          failureCode: 'network.timeout',
        );

        expect(await statuses, hasLength(3));
        final values = await repositories.status.watchStatus('user-a').first;
        expect(values.pendingCount, 0);
        expect(values.failedCount, 1);
        expect(values.isSynchronizing, isFalse);
      });

      test('loads typed failure details with ordering, limit, and user isolation', () async {
        await repositories.queue.enqueue(operation(operationId: 'operation-b', idempotencyKey: 'key-b'));
        await repositories.queue.enqueue(operation(operationId: 'operation-a', idempotencyKey: 'key-a'));
        await repositories.queue.enqueue(
          operation(operationId: 'operation-other', userId: 'user-b', idempotencyKey: 'key-other'),
        );
        for (final operationId in ['operation-b', 'operation-a']) {
          await repositories.queue.markFailed(
            userId: 'user-a',
            operationId: operationId,
            classification: OutboxFailureClassification.retryExhausted,
            cause: OutboxFailureCause.pessimisticLock,
            failureCode: 'lock.exhausted',
          );
        }
        await repositories.queue.markFailed(
          userId: 'user-b',
          operationId: 'operation-other',
          classification: OutboxFailureClassification.permanent,
          cause: OutboxFailureCause.dataConflict,
          failureCode: 'version.mismatch',
        );

        final failed = await repositories.status.loadFailed(userId: 'user-a', limit: 1);

        expect(failed, hasLength(1));
        expect(failed.single.operationId, 'operation-a');
        expect(failed.single.failureKind, OutboxFailureKind.pessimisticLockExhausted);
        expect(failed.single.failureCode, 'lock.exhausted');
        expect(failed.single.canRetry, isTrue);
      });

      test('manual retry resets exhausted attempts but not permanent failures', () async {
        await repositories.queue.enqueue(operation());
        await repositories.queue.markFailed(
          userId: 'user-a',
          operationId: 'operation-1',
          classification: OutboxFailureClassification.retryExhausted,
          cause: OutboxFailureCause.transient,
        );

        await repositories.status.retryFailed(userId: 'user-b', operationId: 'operation-1');
        expect(await repositories.status.loadFailed(userId: 'user-a'), hasLength(1));

        await repositories.status.retryFailed(userId: 'user-a', operationId: 'operation-1');
        final pending = await repositories.queue.loadPending(userId: 'user-a');
        expect(pending.single.attempts, 0);
        expect(pending.single.failureClassification, isNull);
        expect(pending.single.failureCause, isNull);

        await repositories.queue.markFailed(
          userId: 'user-a',
          operationId: 'operation-1',
          classification: OutboxFailureClassification.permanent,
          cause: OutboxFailureCause.permanent,
          failureCode: 'validation.invalid',
        );
        await repositories.status.retryFailed(userId: 'user-a', operationId: 'operation-1');
        final failed = await repositories.status.loadFailed(userId: 'user-a');
        expect(failed.single.failureKind, OutboxFailureKind.validation);
        expect(failed.single.canRetry, isFalse);
      });

      test('discard only removes a failed operation owned by the user', () async {
        await repositories.queue.enqueue(operation());
        await repositories.queue.markFailed(
          userId: 'user-a',
          operationId: 'operation-1',
          classification: OutboxFailureClassification.permanent,
          cause: OutboxFailureCause.dataConflict,
        );

        await repositories.status.discardFailed(userId: 'user-b', operationId: 'operation-1');
        expect(await repositories.queue.countForUser('user-a'), 1);
        await repositories.status.discardFailed(userId: 'user-a', operationId: 'operation-1');
        expect(await repositories.queue.countForUser('user-a'), 0);
      });
    });
  }

  test('Drift migrates v1 data and restores it after opening', () async {
    final database = OutboxDatabase(
      NativeDatabase.memory(
        setup: (database) {
          database.execute('''
            CREATE TABLE outbox_entries (
              operation_id TEXT NOT NULL PRIMARY KEY,
              user_id TEXT NOT NULL,
              type TEXT NOT NULL,
              payload_json TEXT NOT NULL,
              config_version TEXT NOT NULL,
              idempotency_key TEXT NOT NULL UNIQUE,
              retry_policy_id TEXT NOT NULL,
              state TEXT NOT NULL,
              attempts INTEGER NOT NULL DEFAULT 0,
              created_at INTEGER NOT NULL,
              next_attempt_at INTEGER NULL,
              failure_classification TEXT NULL
            )
          ''');
          database.execute('''
            INSERT INTO outbox_entries VALUES (
              'legacy-operation', 'user-a', 'inventory.submit', '{}', 'config-1', 'legacy-key',
              'standard-update', 'failed', 3, 1767225600, NULL, 'retryExhausted'
            )
          ''');
          database.execute('PRAGMA user_version = 1');
        },
      ),
    );
    addTearDown(database.close);
    final repository = DriftOutboxRepository(database);

    final failed = await repository.loadFailed(userId: 'user-a');

    expect(failed.single.operationId, 'legacy-operation');
    expect(failed.single.classification, OutboxFailureClassification.retryExhausted);
    expect(failed.single.failureKind, OutboxFailureKind.unknown);
    expect(failed.single.canRetry, isTrue);
  });

  test('Drift restores typed failure details after database restart', () async {
    final directory = await Directory.systemTemp.createTemp('outbox-status-test-');
    addTearDown(() => directory.delete(recursive: true));
    final file = File('${directory.path}/outbox.sqlite');

    final firstDatabase = OutboxDatabase(NativeDatabase(file));
    final firstRepository = DriftOutboxRepository(firstDatabase);
    await firstRepository.enqueue(operation());
    await firstRepository.markFailed(
      userId: 'user-a',
      operationId: 'operation-1',
      classification: OutboxFailureClassification.retryExhausted,
      cause: OutboxFailureCause.pessimisticLock,
      failureCode: 'lock.version-conflict',
    );
    await firstDatabase.close();

    final secondDatabase = OutboxDatabase(NativeDatabase(file));
    addTearDown(secondDatabase.close);
    final failed = await DriftOutboxRepository(secondDatabase).loadFailed(userId: 'user-a');

    expect(failed.single.failureKind, OutboxFailureKind.pessimisticLockExhausted);
    expect(failed.single.failureCode, 'lock.version-conflict');
    expect(failed.single.canRetry, isTrue);
  });
}

typedef _Repositories = ({OutboxRepository queue, OutboxStatusRepository status, Future<void> Function() close});

OutboxOperation operation({
  String operationId = 'operation-1',
  String userId = 'user-a',
  String idempotencyKey = 'key-1',
}) => OutboxOperation(
  operationId: operationId,
  userId: userId,
  type: 'inventory.submit',
  payloadJson: '{"quantity":1}',
  configVersion: 'config-1',
  idempotencyKey: idempotencyKey,
  retryPolicyId: 'standard-update',
  state: OutboxOperationState.pending,
  attempts: 0,
  createdAt: DateTime.utc(2026),
);
