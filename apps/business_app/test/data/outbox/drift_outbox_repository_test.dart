import 'package:drift/native.dart';
import 'package:fl_app/data/outbox/drift_outbox_repository.dart';
import 'package:fl_app/data/outbox/outbox_database.dart';
import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/outbox_repository_contract.dart';

void main() {
  late OutboxDatabase database;
  late DriftOutboxRepository repository;

  setUp(() {
    database = OutboxDatabase(NativeDatabase.memory());
    repository = DriftOutboxRepository(database);
  });

  tearDown(() => database.close());

  outboxRepositoryContract(
    'Drift',
    repository: () => repository,
    resetWithCapacity: (capacity) async {
      repository = DriftOutboxRepository(database, capacity: capacity);
    },
  );

  test('persists a failed operation and its classification', () async {
    await repository.enqueue(testOutboxOperation());
    await repository.claimNextPending(userId: 'user-a', dueAt: DateTime.utc(2026));

    await repository.markFailed(
      userId: 'user-a',
      operationId: 'operation-1',
      classification: OutboxFailureClassification.permanent,
    );

    final row = await (database.select(
      database.outboxEntries,
    )..where((entry) => entry.operationId.equals('operation-1'))).getSingle();
    expect(row.state, OutboxOperationState.failed.name);
    expect(row.attempts, 1);
    expect(row.failureClassification, OutboxFailureClassification.permanent.name);
  });

  test('atomically claims one pending operation across concurrent workers', () async {
    final now = DateTime.utc(2026, 1, 1, 12);
    await repository.enqueue(testOutboxOperation(createdAt: now));

    final claims = await Future.wait([
      repository.claimNextPending(userId: 'user-a', dueAt: now),
      repository.claimNextPending(userId: 'user-a', dueAt: now),
    ]);

    expect(claims.whereType<OutboxOperation>(), hasLength(1));
    expect(claims.whereType<OutboxOperation>().single.state, OutboxOperationState.sending);
    expect(await repository.loadPending(userId: 'user-a'), isEmpty);
  });
}
