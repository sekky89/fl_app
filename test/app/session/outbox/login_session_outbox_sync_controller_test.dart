import 'dart:async';

import 'package:fl_app/app/composition/outbox/outbox_composition_providers.dart';
import 'package:fl_app/app/session/login_session_id.dart';
import 'package:fl_app/app/session/outbox/login_session_outbox_sync_id.dart';
import 'package:fl_app/domain/outbox/outbox_session_sync_service.dart';
import 'package:fl_app/app/session/outbox/login_session_outbox_sync_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _syncId = LoginSessionOutboxSyncId(sessionId: LoginSessionId('session-1'), userId: 'user-1');

void main() {
  test('resource registry isolates separate login sessions for the same user', () async {
    const secondId = LoginSessionOutboxSyncId(sessionId: LoginSessionId('session-2'), userId: 'user-1');
    final first = FakeOutboxSessionSyncService();
    final second = FakeOutboxSessionSyncService();
    final registry = OutboxSessionSyncResourceRegistry();

    expect(registry.obtain(_syncId, () => first), same(first));
    expect(registry.obtain(secondId, () => second), same(second));

    await registry.dispose(_syncId);

    expect(first.disposeCalls, 1);
    expect(second.disposeCalls, 0);
    await registry.disposeAll();
    expect(second.disposeCalls, 1);
  });

  test('start exposes syncing then summary with the current pending count', () async {
    final startResult = Completer<OutboxSessionSyncSummary>();
    final service = FakeOutboxSessionSyncService(startResult: startResult.future, pendingCountValue: 4);
    final container = createContainer(service);
    final subscription = container.listen(loginSessionOutboxSyncControllerProvider(_syncId), (_, _) {});
    addTearDown(subscription.close);
    addTearDown(container.dispose);

    final future = container.read(loginSessionOutboxSyncControllerProvider(_syncId).notifier).start();

    expect(container.read(loginSessionOutboxSyncControllerProvider(_syncId)), isA<OutboxSessionSyncing>());
    startResult.complete(const OutboxSessionSyncSummary(succeeded: 3, scheduledForRetry: 1));
    await future;

    final state = container.read(loginSessionOutboxSyncControllerProvider(_syncId)) as OutboxSessionSyncCompleted;
    expect(state.pendingCount, 4);
    expect(state.summary.succeeded, 3);
    expect(state.summary.scheduledForRetry, 1);
    expect(service.startCalls, 1);
    expect(service.countCalls, 1);
  });

  test('start and processDue suppress duplicate work while synchronization is active', () async {
    final startResult = Completer<OutboxSessionSyncSummary>();
    final service = FakeOutboxSessionSyncService(startResult: startResult.future);
    final container = createContainer(service);
    final subscription = container.listen(loginSessionOutboxSyncControllerProvider(_syncId), (_, _) {});
    addTearDown(subscription.close);
    addTearDown(container.dispose);
    final notifier = container.read(loginSessionOutboxSyncControllerProvider(_syncId).notifier);

    final first = notifier.start();
    final second = notifier.start();
    final third = notifier.processDue();
    startResult.complete(const OutboxSessionSyncSummary());
    await Future.wait([first, second, third]);

    expect(service.startCalls, 1);
    expect(service.processCalls, 0);
  });

  test('failed startup can be retried after storage becomes available', () async {
    final service = FakeOutboxSessionSyncService(startError: StateError('storage unavailable'));
    final container = createContainer(service);
    final subscription = container.listen(loginSessionOutboxSyncControllerProvider(_syncId), (_, _) {});
    addTearDown(subscription.close);
    addTearDown(container.dispose);
    final notifier = container.read(loginSessionOutboxSyncControllerProvider(_syncId).notifier);

    await notifier.start();
    expect(container.read(loginSessionOutboxSyncControllerProvider(_syncId)), isA<OutboxSessionSyncFailed>());

    service.startError = null;
    await notifier.start();

    expect(service.startCalls, 2);
    expect(container.read(loginSessionOutboxSyncControllerProvider(_syncId)), isA<OutboxSessionSyncCompleted>());
  });

  test('storage recovery explicitly restarts an already-started session', () async {
    final service = FakeOutboxSessionSyncService();
    final container = createContainer(service);
    final subscription = container.listen(loginSessionOutboxSyncControllerProvider(_syncId), (_, _) {});
    addTearDown(subscription.close);
    addTearDown(container.dispose);
    final notifier = container.read(loginSessionOutboxSyncControllerProvider(_syncId).notifier);

    await notifier.start();
    await notifier.start();
    await notifier.restartAfterStorageRecovery();

    expect(service.startCalls, 2);
  });

  test('process failure is typed and preserves the last observable count', () async {
    final service = FakeOutboxSessionSyncService(pendingCountValue: 7, processError: StateError('offline'));
    final container = createContainer(service);
    final subscription = container.listen(loginSessionOutboxSyncControllerProvider(_syncId), (_, _) {});
    addTearDown(subscription.close);
    addTearDown(container.dispose);
    final notifier = container.read(loginSessionOutboxSyncControllerProvider(_syncId).notifier);
    await notifier.refreshCount();

    await notifier.processDue();

    final state = container.read(loginSessionOutboxSyncControllerProvider(_syncId)) as OutboxSessionSyncFailed;
    expect(state.pendingCount, 7);
    expect(state.stage, OutboxSessionSyncFailureStage.process);
  });

  test('count failure after successful sync preserves the summary and identifies count stage', () async {
    final service = FakeOutboxSessionSyncService(countError: StateError('database unavailable'));
    final container = createContainer(service);
    final subscription = container.listen(loginSessionOutboxSyncControllerProvider(_syncId), (_, _) {});
    addTearDown(subscription.close);
    addTearDown(container.dispose);

    await container.read(loginSessionOutboxSyncControllerProvider(_syncId).notifier).start();

    final state = container.read(loginSessionOutboxSyncControllerProvider(_syncId)) as OutboxSessionSyncFailed;
    expect(state.stage, OutboxSessionSyncFailureStage.count);
    expect(state.lastSummary, isNotNull);
  });

  test('disposing the login-session provider disposes its service and ignores late completion', () async {
    final startResult = Completer<OutboxSessionSyncSummary>();
    final service = FakeOutboxSessionSyncService(startResult: startResult.future);
    final container = createContainer(service);
    final subscription = container.listen(loginSessionOutboxSyncControllerProvider(_syncId), (_, _) {});
    final future = container.read(loginSessionOutboxSyncControllerProvider(_syncId).notifier).start();

    subscription.close();
    await Future<void>.delayed(Duration.zero);
    startResult.complete(const OutboxSessionSyncSummary(succeeded: 1));
    await future;
    await Future<void>.delayed(Duration.zero);

    expect(service.disposeCalls, 1);
    expect(service.countCalls, 0);
    container.dispose();
  });
}

ProviderContainer createContainer(FakeOutboxSessionSyncService service) => ProviderContainer(
  overrides: [
    outboxSessionSyncServiceProvider.overrideWith((ref, id) {
      ref.onDispose(() => unawaited(service.dispose()));
      return service;
    }),
  ],
);

final class FakeOutboxSessionSyncService implements OutboxSessionSyncService {
  FakeOutboxSessionSyncService({
    Future<OutboxSessionSyncSummary>? startResult,
    this.pendingCountValue = 0,
    this.startError,
    this.processError,
    this.countError,
  }) : _startResult = startResult ?? Future.value(const OutboxSessionSyncSummary());

  final Future<OutboxSessionSyncSummary> _startResult;
  final int pendingCountValue;
  Object? startError;
  final Object? processError;
  final Object? countError;
  int startCalls = 0;
  int processCalls = 0;
  int countCalls = 0;
  int disposeCalls = 0;

  @override
  Future<OutboxSessionSyncSummary> start() {
    startCalls++;
    if (startError case final error?) throw error;
    return _startResult;
  }

  @override
  Future<OutboxSessionSyncSummary> processDue() async {
    processCalls++;
    if (processError case final error?) throw error;
    return const OutboxSessionSyncSummary();
  }

  @override
  Future<int> pendingCount() async {
    countCalls++;
    if (countError case final error?) throw error;
    return pendingCountValue;
  }

  @override
  Future<int> discardPending() async => pendingCountValue;

  @override
  Future<void> dispose() async {
    disposeCalls++;
  }
}
