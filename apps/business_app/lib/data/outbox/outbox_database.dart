import 'package:drift/drift.dart';

part 'outbox_database.g.dart';

class OutboxEntries extends Table {
  TextColumn get operationId => text()();
  TextColumn get userId => text()();
  TextColumn get type => text()();
  TextColumn get payloadJson => text()();
  TextColumn get configVersion => text()();
  TextColumn get idempotencyKey => text().unique()();
  TextColumn get retryPolicyId => text()();
  TextColumn get state => text()();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get nextAttemptAt => dateTime().nullable()();
  DateTimeColumn get sendingStartedAt => dateTime().nullable()();
  TextColumn get failureClassification => text().nullable()();
  TextColumn get failureCause => text().nullable()();
  TextColumn get failureCode => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {operationId};
}

class OutboxSyncStatuses extends Table {
  TextColumn get userId => text()();
  DateTimeColumn get lastCompletedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {userId};
}

@DriftDatabase(tables: [OutboxEntries, OutboxSyncStatuses])
class OutboxDatabase extends _$OutboxDatabase {
  OutboxDatabase(super.executor);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) => migrator.createAll(),
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.addColumn(outboxEntries, outboxEntries.failureCause);
        await migrator.addColumn(outboxEntries, outboxEntries.failureCode);
      }
      if (from < 3) {
        await migrator.addColumn(outboxEntries, outboxEntries.sendingStartedAt);
        await migrator.createTable(outboxSyncStatuses);
      }
    },
  );
}
