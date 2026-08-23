import 'package:fl_app/data/outbox/in_memory_outbox_repository.dart';
import 'package:fl_app/data/outbox/outbox_repository_handle.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('dispose is idempotent when session teardown races', () async {
    final storage = InMemoryOutboxStorage();
    final repository = InMemoryOutboxRepository(storage);
    var disposalCount = 0;
    final handle = OutboxRepositoryHandle(
      repository: repository,
      dispose: () async {
        disposalCount += 1;
        await storage.dispose();
      },
    );

    await Future.wait([handle.dispose(), handle.dispose()]);

    expect(disposalCount, 1);
  });
}
