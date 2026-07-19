import 'in_memory_outbox_repository.dart';
import 'outbox_repository_handle.dart';

OutboxRepositoryHandle createOutboxRepositoryHandle() {
  final repository = InMemoryOutboxRepository();
  return OutboxRepositoryHandle(repository: repository, dispose: repository.dispose);
}
