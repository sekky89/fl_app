import 'package:drift_flutter/drift_flutter.dart';

import 'drift_outbox_repository.dart';
import 'outbox_database.dart';
import 'outbox_repository_handle.dart';

const _databaseName = 'fl_app_outbox';

OutboxRepositoryHandle createOutboxRepositoryHandle() {
  final database = OutboxDatabase(driftDatabase(name: _databaseName));
  return OutboxRepositoryHandle(repository: DriftOutboxRepository(database), dispose: database.close);
}
