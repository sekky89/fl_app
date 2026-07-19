import 'dart:async';

import 'package:fl_app/app/providers/outbox_composition_providers.dart';
import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:fl_app/domain/outbox/outbox_status_repository.dart';
import 'package:fl_app/ui/outbox/view_models/outbox_status_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('observes only the requested Login-session user and refreshes failures', () async {
    final repository = _FakeStatusRepository();
    final container = ProviderContainer(overrides: [outboxStatusRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);

    final subscription = container.listen(outboxStatusViewModelProvider('user-a'), (_, _) {});
    addTearDown(subscription.close);
    await _flush();

    expect(repository.watchedUsers, ['user-a']);
    expect(repository.loadedUsers, ['user-a']);
    expect(container.read(outboxStatusViewModelProvider('user-a')).failedOperations.single.operationId, 'failed-1');

    repository.emit(const OutboxQueueStatus(pendingCount: 4, failedCount: 1, isSynchronizing: true));
    await _flush();

    final state = container.read(outboxStatusViewModelProvider('user-a'));
    expect(state.status?.pendingCount, 4);
    expect(state.status?.isSynchronizing, isTrue);
    expect(repository.loadedUsers, everyElement('user-a'));
  });

  test('retry and discard use the current user and update observable state', () async {
    final repository = _FakeStatusRepository();
    final container = ProviderContainer(overrides: [outboxStatusRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    final subscription = container.listen(outboxStatusViewModelProvider('user-a'), (_, _) {});
    addTearDown(subscription.close);
    await _flush();

    var operation = container.read(outboxStatusViewModelProvider('user-a')).failedOperations.single;
    await container.read(outboxStatusViewModelProvider('user-a').notifier).retry(operation);
    await _flush();
    expect(repository.retried, [('user-a', 'failed-1')]);
    expect(container.read(outboxStatusViewModelProvider('user-a')).failedOperations, isEmpty);

    repository.failed = [_failed(operationId: 'failed-2', canRetry: false)];
    repository.emit(const OutboxQueueStatus(pendingCount: 1, failedCount: 1, isSynchronizing: false));
    await _flush();
    operation = container.read(outboxStatusViewModelProvider('user-a')).failedOperations.single;
    await container.read(outboxStatusViewModelProvider('user-a').notifier).discard(operation);
    await _flush();

    expect(repository.discarded, [('user-a', 'failed-2')]);
    expect(container.read(outboxStatusViewModelProvider('user-a')).failedOperations, isEmpty);
  });

  test('reports typed action failure and permits a later refresh', () async {
    final repository = _FakeStatusRepository()..retryError = true;
    final container = ProviderContainer(overrides: [outboxStatusRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    final subscription = container.listen(outboxStatusViewModelProvider('user-a'), (_, _) {});
    addTearDown(subscription.close);
    await _flush();

    final operation = container.read(outboxStatusViewModelProvider('user-a')).failedOperations.single;
    await container.read(outboxStatusViewModelProvider('user-a').notifier).retry(operation);

    expect(container.read(outboxStatusViewModelProvider('user-a')).failure, OutboxStatusLoadFailure.retry);
    repository.retryError = false;
    await container.read(outboxStatusViewModelProvider('user-a').notifier).refresh();
    expect(container.read(outboxStatusViewModelProvider('user-a')).failure, isNull);
  });
}

Future<void> _flush() async {
  await Future<void>.delayed(Duration.zero);
  await Future<void>.delayed(Duration.zero);
}

final class _FakeStatusRepository implements OutboxStatusRepository {
  final _controller = StreamController<OutboxQueueStatus>.broadcast(sync: true);
  var status = const OutboxQueueStatus(pendingCount: 2, failedCount: 1, isSynchronizing: false);
  var failed = [_failed()];
  var retryError = false;
  final watchedUsers = <String>[];
  final loadedUsers = <String>[];
  final retried = <(String, String)>[];
  final discarded = <(String, String)>[];

  void emit(OutboxQueueStatus value) {
    status = value;
    _controller.add(value);
  }

  @override
  Stream<OutboxQueueStatus> watchStatus(String userId) async* {
    watchedUsers.add(userId);
    yield status;
    yield* _controller.stream;
  }

  @override
  Future<List<FailedOutboxOperation>> loadFailed({required String userId, int? limit}) async {
    loadedUsers.add(userId);
    return List.unmodifiable(failed);
  }

  @override
  Future<void> retryFailed({required String userId, required String operationId}) async {
    if (retryError) throw StateError('fixture retry failure');
    retried.add((userId, operationId));
    failed = failed.where((operation) => operation.operationId != operationId).toList();
    emit(OutboxQueueStatus(pendingCount: status.pendingCount + 1, failedCount: failed.length, isSynchronizing: false));
  }

  @override
  Future<void> discardFailed({required String userId, required String operationId}) async {
    discarded.add((userId, operationId));
    failed = failed.where((operation) => operation.operationId != operationId).toList();
    emit(OutboxQueueStatus(pendingCount: status.pendingCount, failedCount: failed.length, isSynchronizing: false));
  }
}

FailedOutboxOperation _failed({String operationId = 'failed-1', bool canRetry = true}) => FailedOutboxOperation(
  operationId: operationId,
  type: 'inventory.submit',
  attempts: 5,
  createdAt: DateTime.utc(2026),
  classification: canRetry ? OutboxFailureClassification.retryExhausted : OutboxFailureClassification.permanent,
  failureKind: canRetry ? OutboxFailureKind.transientExhausted : OutboxFailureKind.validation,
  canRetry: canRetry,
  failureCode: canRetry ? 'network.timeout' : 'validation.invalid',
);
