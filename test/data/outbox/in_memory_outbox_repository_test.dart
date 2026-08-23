import 'package:fl_app/data/outbox/in_memory_outbox_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/outbox_repository_contract.dart';

void main() {
  late InMemoryOutboxRepository repository;
  late InMemoryOutboxStorage storage;

  setUp(() {
    storage = InMemoryOutboxStorage();
    repository = InMemoryOutboxRepository(storage);
  });
  tearDown(() => storage.dispose());

  outboxRepositoryContract(
    'InMemory',
    repository: () => repository,
    resetWithCapacity: (capacity) async {
      await storage.dispose();
      storage = InMemoryOutboxStorage(capacity: capacity);
      repository = InMemoryOutboxRepository(storage);
    },
  );

  test('reports synchronization and releases memory on dispose', () async {
    final now = DateTime.utc(2026, 1, 1, 12);
    await repository.enqueue(testOutboxOperation(createdAt: now));
    await repository.claimNextPending(userId: 'user-a', dueAt: now);

    expect((await repository.watchStatus('user-a').first).isSynchronizing, isTrue);

    await storage.dispose();
    await expectLater(repository.countForUser('user-a'), throwsStateError);
  });
}
