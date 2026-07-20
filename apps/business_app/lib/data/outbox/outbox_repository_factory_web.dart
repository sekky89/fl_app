import 'package:fl_app/data/outbox/in_memory_outbox_repository.dart';
import 'package:fl_app/data/outbox/outbox_repository_handle.dart';

OutboxRepositoryHandle createOutboxRepositoryHandle() {
  final repository = InMemoryOutboxRepository();
  return OutboxRepositoryHandle(repository: repository, dispose: repository.dispose);
}
