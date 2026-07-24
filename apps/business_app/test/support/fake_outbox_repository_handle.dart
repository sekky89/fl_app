import 'package:fl_app/data/outbox/in_memory_outbox_repository.dart';
import 'package:fl_app/data/outbox/outbox_repository_handle.dart';
import 'package:flutter_test/flutter_test.dart';

OutboxRepositoryHandle createFakeOutboxRepositoryHandle() {
  final repository = InMemoryOutboxRepository();
  addTearDown(repository.dispose);
  return OutboxRepositoryHandle(repository: repository, dispose: repository.dispose);
}
