import 'dart:io';

import 'package:drift/native.dart';
import 'package:fl_app/data/outbox/drift_outbox_repository.dart';
import 'package:fl_app/data/outbox/outbox_database.dart';
import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Directory directory;
  late File databaseFile;
  late OutboxDatabase database;
  late DriftOutboxRepository repository;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('outbox-transaction-integration-');
    databaseFile = File('${directory.path}/outbox.sqlite');
    database = OutboxDatabase(NativeDatabase(databaseFile));
    repository = DriftOutboxRepository(database);
    await database.customStatement('''
      CREATE TABLE related_local_updates (
        entity_id TEXT PRIMARY KEY NOT NULL,
        local_value TEXT NOT NULL
      )
    ''');
  });

  tearDown(() async {
    await database.close();
    await directory.delete(recursive: true);
  });

  test('enqueue and a related local update commit in the same database transaction', () async {
    await repository.transaction(() async {
      await database.customStatement('INSERT INTO related_local_updates (entity_id, local_value) VALUES (?, ?)', [
        'entity-1',
        'updated',
      ]);
      await repository.enqueue(operation());
    });

    expect(await repository.countForUser('user-a'), 1);
    expect(await _relatedUpdateCount(database), 1);

    await database.close();
    database = OutboxDatabase(NativeDatabase(databaseFile));
    repository = DriftOutboxRepository(database);
    expect(await repository.countForUser('user-a'), 1);
    expect(await _relatedUpdateCount(database), 1);
  });

  test('enqueue and a related local update both roll back when the transaction fails', () async {
    await expectLater(
      repository.transaction(() async {
        await database.customStatement('INSERT INTO related_local_updates (entity_id, local_value) VALUES (?, ?)', [
          'entity-1',
          'updated',
        ]);
        await repository.enqueue(operation());
        throw StateError('later local persistence failed');
      }),
      throwsStateError,
    );

    expect(await repository.countForUser('user-a'), 0);
    expect(await _relatedUpdateCount(database), 0);

    await database.close();
    database = OutboxDatabase(NativeDatabase(databaseFile));
    repository = DriftOutboxRepository(database);
    expect(await repository.countForUser('user-a'), 0);
    expect(await _relatedUpdateCount(database), 0);
  });
}

Future<int> _relatedUpdateCount(OutboxDatabase database) async {
  final row = await database.customSelect('SELECT COUNT(*) AS count FROM related_local_updates').getSingle();
  return row.read<int>('count');
}

OutboxOperation operation() => OutboxOperation(
  operationId: 'operation-1',
  userId: 'user-a',
  type: 'inventory.submit',
  payloadJson: '{"quantity":1}',
  configVersion: 'config-1',
  idempotencyKey: 'key-1',
  retryPolicyId: 'standard-update',
  state: OutboxOperationState.pending,
  attempts: 0,
  createdAt: DateTime.utc(2026),
);
