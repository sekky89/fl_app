import 'package:fl_app/data/outbox/in_memory_outbox_repository.dart';
import 'package:fl_app/data/outbox/outbox_repository_handle.dart';
import 'package:flutter_test/flutter_test.dart';

OutboxRepositoryHandle createFakeOutboxRepositoryHandle() {
  final storage = InMemoryOutboxStorage();
  final repository = InMemoryOutboxRepository(storage);
  addTearDown(storage.dispose);
  return OutboxRepositoryHandle(repository: repository, dispose: storage.dispose);
}
