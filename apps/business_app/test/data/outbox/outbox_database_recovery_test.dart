import 'dart:io';

import 'package:clock/clock.dart';
import 'package:drift/native.dart';
import 'package:fl_app/data/outbox/drift_outbox_repository.dart';
import 'package:fl_app/data/outbox/outbox_database.dart';
import 'package:fl_app/data/outbox/outbox_database_recovery.dart';
import 'package:fl_app/domain/outbox/outbox_storage_integrity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Directory directory;
  late File databaseFile;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('outbox-recovery-');
    databaseFile = File('${directory.path}/outbox.sqlite');
  });

  tearDown(() async {
    if (await directory.exists()) await directory.delete(recursive: true);
  });

  test('integrity check accepts a healthy outbox database', () async {
    final database = OutboxDatabase(NativeDatabase(databaseFile));
    addTearDown(database.close);

    await expectLater(verifyOutboxDatabaseIntegrity(database), completes);
  });

  test('integrity check classifies a non-database file as corrupt', () async {
    await databaseFile.writeAsString('not a sqlite database');
    final database = OutboxDatabase(NativeDatabase(databaseFile));
    addTearDown(() async {
      try {
        await database.close();
      } on Exception {
        // Opening failed before Drift acquired resources.
      }
    });

    await expectLater(
      verifyOutboxDatabaseIntegrity(database),
      throwsA(
        isA<OutboxStorageIntegrityException>().having(
          (error) => error.failure,
          'failure',
          OutboxStorageIntegrityFailure.corrupt,
        ),
      ),
    );
  });

  test('explicit reset preserves a corrupt database and permits a fresh database', () async {
    await databaseFile.writeAsString('damaged');
    final damagedDatabase = OutboxDatabase(NativeDatabase(databaseFile));
    await expectLater(verifyOutboxDatabaseIntegrity(damagedDatabase), throwsA(isA<OutboxStorageIntegrityException>()));
    var closed = false;

    final quarantine = await quarantineOutboxDatabaseForReset(
      databaseFile: databaseFile,
      closeDatabase: () async {
        await damagedDatabase.close();
        closed = true;
      },
      dataLossConfirmed: true,
      clock: Clock.fixed(DateTime.utc(2026, 7, 20, 12)),
    );

    expect(closed, isTrue);
    expect(quarantine.artifacts.map((file) => file.uri.pathSegments.last), ['outbox.sqlite']);
    expect(await databaseFile.exists(), isFalse);

    final freshDatabase = OutboxDatabase(NativeDatabase(databaseFile));
    addTearDown(freshDatabase.close);
    expect(await DriftOutboxRepository(freshDatabase).countForUser('user-a'), 0);
    await expectLater(verifyOutboxDatabaseIntegrity(freshDatabase), completes);
  });

  test('explicit reset quarantines SQLite sidecars that remain after close', () async {
    await databaseFile.writeAsString('damaged');
    await File('${databaseFile.path}-wal').writeAsString('wal');
    await File('${databaseFile.path}-shm').writeAsString('shm');

    final quarantine = await quarantineOutboxDatabaseForReset(
      databaseFile: databaseFile,
      closeDatabase: () async {},
      dataLossConfirmed: true,
      clock: Clock.fixed(DateTime.utc(2026, 7, 20, 12)),
    );

    expect(quarantine.artifacts.map((file) => file.uri.pathSegments.last), {
      'outbox.sqlite',
      'outbox.sqlite-wal',
      'outbox.sqlite-shm',
    });
  });

  test('reset without data-loss confirmation leaves every artifact untouched', () async {
    await databaseFile.writeAsString('damaged');
    var closed = false;

    await expectLater(
      quarantineOutboxDatabaseForReset(
        databaseFile: databaseFile,
        closeDatabase: () async => closed = true,
        dataLossConfirmed: false,
      ),
      throwsStateError,
    );

    expect(closed, isFalse);
    expect(await databaseFile.readAsString(), 'damaged');
  });
}
