import 'package:drift_flutter/drift_flutter.dart';
import 'package:fl_app/data/outbox/drift_outbox_repository.dart';
import 'package:fl_app/data/outbox/outbox_database.dart';
import 'package:fl_app/data/outbox/outbox_repository_handle.dart';

const _databaseName = 'fl_app_outbox';

OutboxRepositoryHandle createOutboxRepositoryHandle() {
  final database = OutboxDatabase(driftDatabase(name: _databaseName));
  return OutboxRepositoryHandle(repository: DriftOutboxRepository(database), dispose: database.close);
}
