import 'dart:async';

import 'package:fl_app/app/session/login_session_id.dart';
import 'package:fl_app/domain/outbox/outbox_session_sync_service.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_session_outbox_sync_controller.freezed.dart';
part 'login_session_outbox_sync_controller.g.dart';

/// Identifies one user's outbox owner within one authenticated login session.
final class LoginSessionOutboxSyncId {
  const LoginSessionOutboxSyncId({required this.sessionId, required this.userId}) : assert(userId != '');

  final LoginSessionId sessionId;
  final String userId;

  @override
  bool operator ==(Object other) =>
      other is LoginSessionOutboxSyncId && other.sessionId == sessionId && other.userId == userId;

  @override
  int get hashCode => Object.hash(sessionId, userId);
}

/// Must be overridden by the application composition root for a logged-in
/// user. It intentionally has no default persistent database binding.
@riverpod
OutboxSessionSyncService outboxSessionSyncService(Ref ref, String userId) => const _NoOpOutboxSessionSyncService();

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
  const OutboxSessionSyncState();

  int get pendingCount;
  OutboxSessionSyncSummary? get lastSummary;
}

@freezed
abstract class OutboxSessionSyncIdle extends OutboxSessionSyncState with _$OutboxSessionSyncIdle {
  const OutboxSessionSyncIdle._() : super();

  const factory OutboxSessionSyncIdle({@Default(0) int pendingCount, OutboxSessionSyncSummary? lastSummary}) =
      _OutboxSessionSyncIdle;
}

@freezed
abstract class OutboxSessionSyncing extends OutboxSessionSyncState with _$OutboxSessionSyncing {
  const OutboxSessionSyncing._() : super();

  const factory OutboxSessionSyncing({required int pendingCount, OutboxSessionSyncSummary? lastSummary}) =
      _OutboxSessionSyncing;
}

@freezed
abstract class OutboxSessionSyncCompleted extends OutboxSessionSyncState with _$OutboxSessionSyncCompleted {
  const OutboxSessionSyncCompleted._() : super();

  const factory OutboxSessionSyncCompleted({required int pendingCount, required OutboxSessionSyncSummary summary}) =
      _OutboxSessionSyncCompleted;

  @override
  OutboxSessionSyncSummary get lastSummary => summary;
}

@freezed
abstract class OutboxSessionSyncFailed extends OutboxSessionSyncState with _$OutboxSessionSyncFailed {
  const OutboxSessionSyncFailed._() : super();

  const factory OutboxSessionSyncFailed({
    required int pendingCount,
    required OutboxSessionSyncSummary? lastSummary,
    required OutboxSessionSyncFailureStage stage,
  }) = _OutboxSessionSyncFailed;
}

/// Owns synchronization for exactly one authenticated login session.
@riverpod
final class LoginSessionOutboxSyncController extends _$LoginSessionOutboxSyncController {
  late OutboxSessionSyncService _service;
  Future<void>? _activeProcess;
  bool _started = false;
  bool _disposed = false;

  @override
  OutboxSessionSyncState build(LoginSessionOutboxSyncId id) {
    _service = ref.watch(outboxSessionSyncServiceProvider(id.userId));
    ref.onDispose(() {
      _disposed = true;
      unawaited(_service.dispose());
    });
    return const OutboxSessionSyncIdle();
  }

  Future<void> start() {
    final active = _activeProcess;
    if (active != null) return active;
    final retryingFailedStart = switch (state) {
      OutboxSessionSyncFailed(:final stage) => stage == OutboxSessionSyncFailureStage.start,
      _ => false,
    };
    if (_started && !retryingFailedStart) return Future<void>.value();
    _started = true;
    return _run(OutboxSessionSyncFailureStage.start, _service.start);
  }

  /// Starts synchronization again after App-scoped storage was reconstructed.
  Future<void> restartAfterStorageRecovery() {
    _started = false;
    return start();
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
