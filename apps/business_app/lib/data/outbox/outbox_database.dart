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
  TextColumn get failureClassification => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {operationId};
}

@DriftDatabase(tables: [OutboxEntries])
class OutboxDatabase extends _$OutboxDatabase {
  OutboxDatabase(super.executor);

  @override
  int get schemaVersion => 1;
}
