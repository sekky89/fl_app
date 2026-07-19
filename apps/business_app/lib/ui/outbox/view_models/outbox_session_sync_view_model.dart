import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

final class OutboxSessionSyncSummary {
  const OutboxSessionSyncSummary({
    this.succeeded = 0,
    this.scheduledForRetry = 0,
    this.failed = 0,
    this.conflicted = 0,
  });

  final int succeeded;
  final int scheduledForRetry;
  final int failed;
  final int conflicted;
}

/// The session-owned boundary around the durable outbox implementation.
///
/// The composition root supplies one instance per authenticated user. Keeping
/// this interface independent of Drift allows Web and tests to provide an
/// interface-compatible implementation without adding persistent Web storage.
abstract interface class OutboxSessionSyncService {
  Future<OutboxSessionSyncSummary> start();

  Future<OutboxSessionSyncSummary> processDue();

  Future<int> pendingCount();

  Future<int> discardPending();

  Future<void> dispose();
}

/// Must be overridden by the application composition root for a logged-in
/// user. It intentionally has no default persistent database binding.
final outboxSessionSyncServiceProvider = Provider.autoDispose.family<OutboxSessionSyncService, String>(
  (ref, userId) => const _NoOpOutboxSessionSyncService(),
);

final class _NoOpOutboxSessionSyncService implements OutboxSessionSyncService {
  const _NoOpOutboxSessionSyncService();

  @override
  Future<OutboxSessionSyncSummary> start() async => const OutboxSessionSyncSummary();

  @override
  Future<OutboxSessionSyncSummary> processDue() async => const OutboxSessionSyncSummary();

  @override
  Future<int> pendingCount() async => 0;

  @override
  Future<int> discardPending() async => 0;

  @override
  Future<void> dispose() async {}
}

enum OutboxSessionSyncFailureStage { start, process, count, discard }

sealed class OutboxSessionSyncState {
  const OutboxSessionSyncState({required this.pendingCount, required this.lastSummary});

  final int pendingCount;
  final OutboxSessionSyncSummary? lastSummary;
}

final class OutboxSessionSyncIdle extends OutboxSessionSyncState {
  const OutboxSessionSyncIdle({super.pendingCount = 0, super.lastSummary});
}

final class OutboxSessionSyncing extends OutboxSessionSyncState {
  const OutboxSessionSyncing({required super.pendingCount, super.lastSummary});
}

final class OutboxSessionSyncCompleted extends OutboxSessionSyncState {
  const OutboxSessionSyncCompleted({required super.pendingCount, required OutboxSessionSyncSummary summary})
    : super(lastSummary: summary);

  OutboxSessionSyncSummary get summary => lastSummary!;
}

final class OutboxSessionSyncFailed extends OutboxSessionSyncState {
  const OutboxSessionSyncFailed({required super.pendingCount, required super.lastSummary, required this.stage});

  final OutboxSessionSyncFailureStage stage;
}

final outboxSessionSyncViewModelProvider = NotifierProvider.autoDispose
    .family<OutboxSessionSyncViewModel, OutboxSessionSyncState, String>(OutboxSessionSyncViewModel.new);

/// Owns synchronization for exactly one authenticated login session.
final class OutboxSessionSyncViewModel extends Notifier<OutboxSessionSyncState> {
  OutboxSessionSyncViewModel(this.userId);

  final String userId;
  late OutboxSessionSyncService _service;
  Future<void>? _activeProcess;
  bool _started = false;
  bool _disposed = false;

  @override
  OutboxSessionSyncState build() {
    if (userId.isEmpty) throw ArgumentError.value(userId, 'userId', 'must not be empty');
    _service = ref.watch(outboxSessionSyncServiceProvider(userId));
    ref.onDispose(() {
      _disposed = true;
      unawaited(_service.dispose());
    });
    return const OutboxSessionSyncIdle();
  }

  Future<void> start() {
    if (_started) return _activeProcess ?? Future<void>.value();
    _started = true;
    return _run(OutboxSessionSyncFailureStage.start, _service.start);
  }

  Future<void> processDue() => _run(OutboxSessionSyncFailureStage.process, _service.processDue);

  Future<void> refreshCount() {
    final active = _activeProcess;
    if (active != null) return active;

    late final Future<void> process;
    process = _refreshCount().whenComplete(() {
      if (identical(_activeProcess, process)) _activeProcess = null;
    });
    _activeProcess = process;
    return process;
  }

  Future<bool> discardPending() async {
    try {
      await _service.discardPending();
      if (_disposed) return false;
      state = OutboxSessionSyncIdle(pendingCount: 0, lastSummary: state.lastSummary);
      return true;
    } on Object {
      if (_disposed) return false;
      state = OutboxSessionSyncFailed(
        pendingCount: state.pendingCount,
        lastSummary: state.lastSummary,
        stage: OutboxSessionSyncFailureStage.discard,
      );
      return false;
    }
  }

  Future<void> _run(OutboxSessionSyncFailureStage failureStage, Future<OutboxSessionSyncSummary> Function() operation) {
    final active = _activeProcess;
    if (active != null) return active;

    state = OutboxSessionSyncing(pendingCount: state.pendingCount, lastSummary: state.lastSummary);
    late final Future<void> process;
    process = _runOperation(failureStage, operation).whenComplete(() {
      if (identical(_activeProcess, process)) _activeProcess = null;
    });
    _activeProcess = process;
    return process;
  }

  Future<void> _runOperation(
    OutboxSessionSyncFailureStage failureStage,
    Future<OutboxSessionSyncSummary> Function() operation,
  ) async {
    late final OutboxSessionSyncSummary summary;
    try {
      summary = await operation();
    } on Object {
      if (_disposed) return;
      state = OutboxSessionSyncFailed(
        pendingCount: state.pendingCount,
        lastSummary: state.lastSummary,
        stage: failureStage,
      );
      return;
    }
    if (_disposed) return;

    try {
      final count = await _service.pendingCount();
      if (_disposed) return;
      state = OutboxSessionSyncCompleted(pendingCount: count, summary: summary);
    } on Object {
      if (_disposed) return;
      state = OutboxSessionSyncFailed(
        pendingCount: state.pendingCount,
        lastSummary: summary,
        stage: OutboxSessionSyncFailureStage.count,
      );
    }
  }

  Future<void> _refreshCount() async {
    try {
      final count = await _service.pendingCount();
      if (_disposed) return;
      state = OutboxSessionSyncIdle(pendingCount: count, lastSummary: state.lastSummary);
    } on Object {
      if (_disposed) return;
      state = OutboxSessionSyncFailed(
        pendingCount: state.pendingCount,
        lastSummary: state.lastSummary,
        stage: OutboxSessionSyncFailureStage.count,
      );
    }
  }
}
