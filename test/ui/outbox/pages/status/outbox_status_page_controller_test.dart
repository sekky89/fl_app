import 'package:fl_app/app/composition/outbox/outbox_composition_providers.dart';
import 'package:fl_app/domain/outbox/outbox_status_repository.dart';
import 'package:fl_app/ui/outbox/pages/status/outbox_status_page_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/fake_outbox_status_repository.dart';

void main() {
  test('observes only the requested Login-session user and refreshes failures', () async {
    final repository = FakeOutboxStatusRepository();
    addTearDown(repository.dispose);
    final container = ProviderContainer(overrides: [outboxStatusRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);

    final subscription = container.listen(outboxStatusPageControllerProvider('user-a'), (_, _) {});
    addTearDown(subscription.close);
    await _flush();

    expect(repository.watchedUsers, ['user-a']);
    expect(repository.loadedUsers, ['user-a']);
    expect(
      container.read(outboxStatusPageControllerProvider('user-a')).failedOperations.single.operationId,
      'failed-1',
    );

    repository.emit(const OutboxQueueStatus(pendingCount: 4, failedCount: 1, isSynchronizing: true));
    await _flush();

    final state = container.read(outboxStatusPageControllerProvider('user-a'));
    expect(state.status?.pendingCount, 4);
    expect(state.status?.isSynchronizing, isTrue);
    expect(repository.loadedUsers, everyElement('user-a'));
  });

  test('retry and discard use the current user and update observable state', () async {
    final repository = FakeOutboxStatusRepository();
    addTearDown(repository.dispose);
    final container = ProviderContainer(overrides: [outboxStatusRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    final subscription = container.listen(outboxStatusPageControllerProvider('user-a'), (_, _) {});
    addTearDown(subscription.close);
    await _flush();

    var operation = container.read(outboxStatusPageControllerProvider('user-a')).failedOperations.single;
    await container.read(outboxStatusPageControllerProvider('user-a').notifier).retry(operation);
    await _flush();
    expect(repository.retried, [('user-a', 'failed-1')]);
    expect(container.read(outboxStatusPageControllerProvider('user-a')).failedOperations, isEmpty);

    repository.failed = [failedOutboxOperationFixture(operationId: 'failed-2', canRetry: false)];
    repository.emit(const OutboxQueueStatus(pendingCount: 1, failedCount: 1, isSynchronizing: false));
    await _flush();
    operation = container.read(outboxStatusPageControllerProvider('user-a')).failedOperations.single;
    await container.read(outboxStatusPageControllerProvider('user-a').notifier).discard(operation);
    await _flush();

    expect(repository.discarded, [('user-a', 'failed-2')]);
    expect(container.read(outboxStatusPageControllerProvider('user-a')).failedOperations, isEmpty);
  });

  test('reports typed action failure and permits a later refresh', () async {
    final repository = FakeOutboxStatusRepository()..retryError = true;
    addTearDown(repository.dispose);
    final container = ProviderContainer(overrides: [outboxStatusRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    final subscription = container.listen(outboxStatusPageControllerProvider('user-a'), (_, _) {});
    addTearDown(subscription.close);
    await _flush();

    final operation = container.read(outboxStatusPageControllerProvider('user-a')).failedOperations.single;
    await container.read(outboxStatusPageControllerProvider('user-a').notifier).retry(operation);

    expect(container.read(outboxStatusPageControllerProvider('user-a')).failure, OutboxStatusLoadFailure.retry);
    repository.retryError = false;
    await container.read(outboxStatusPageControllerProvider('user-a').notifier).refresh();
    expect(container.read(outboxStatusPageControllerProvider('user-a')).failure, isNull);
  });
}

Future<void> _flush() async {
  await Future<void>.delayed(Duration.zero);
  await Future<void>.delayed(Duration.zero);
}
