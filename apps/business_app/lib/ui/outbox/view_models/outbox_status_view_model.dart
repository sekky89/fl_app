import 'dart:async';

import 'package:fl_app/app/providers/outbox_composition_providers.dart';
import 'package:fl_app/domain/outbox/outbox_status_repository.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'outbox_status_view_model.freezed.dart';
part 'outbox_status_view_model.g.dart';

enum OutboxStatusLoadFailure { observe, loadFailed, retry, discard }

@freezed
abstract class OutboxStatusViewState with _$OutboxStatusViewState {
  const factory OutboxStatusViewState({
    OutboxQueueStatus? status,
    @Default([]) List<FailedOutboxOperation> failedOperations,
    @Default(true) bool isLoading,
    String? activeOperationId,
    OutboxStatusLoadFailure? failure,
  }) = _OutboxStatusViewState;
}

/// Page-scoped projection of one authenticated user's durable queue.
@riverpod
final class OutboxStatusViewModel extends _$OutboxStatusViewModel {
  StreamSubscription<OutboxQueueStatus>? _subscription;
  bool _disposed = false;
  int _loadGeneration = 0;

  @override
  OutboxStatusViewState build(String userId) {
    if (userId.isEmpty) throw ArgumentError.value(userId, 'userId', 'must not be empty');
    final repository = ref.watch(outboxStatusRepositoryProvider);
    _subscription = repository
        .watchStatus(userId)
        .listen(
          (status) {
            if (_disposed) return;
            state = state.copyWith(status: status, isLoading: false, failure: null);
            unawaited(_loadFailed(repository));
          },
          onError: (Object _) {
            if (_disposed) return;
            state = state.copyWith(isLoading: false, failure: OutboxStatusLoadFailure.observe);
          },
        );
    ref.onDispose(() {
      _disposed = true;
      unawaited(_subscription?.cancel());
    });
    return const OutboxStatusViewState();
  }

  Future<void> refresh() => _loadFailed(ref.read(outboxStatusRepositoryProvider));

  Future<void> retry(FailedOutboxOperation operation) => _mutate(
    operation: operation,
    failure: OutboxStatusLoadFailure.retry,
    action: (repository) => repository.retryFailed(userId: userId, operationId: operation.operationId),
  );

  Future<void> discard(FailedOutboxOperation operation) => _mutate(
    operation: operation,
    failure: OutboxStatusLoadFailure.discard,
    action: (repository) => repository.discardFailed(userId: userId, operationId: operation.operationId),
  );

  Future<void> _mutate({
    required FailedOutboxOperation operation,
    required OutboxStatusLoadFailure failure,
    required Future<void> Function(OutboxStatusRepository repository) action,
  }) async {
    if (state.activeOperationId != null) return;
    final repository = ref.read(outboxStatusRepositoryProvider);
    state = state.copyWith(activeOperationId: operation.operationId, failure: null);
    try {
      await action(repository);
      if (_disposed) return;
      await _loadFailed(repository);
    } on Object {
      if (_disposed) return;
      state = state.copyWith(failure: failure);
    } finally {
      if (!_disposed) state = state.copyWith(activeOperationId: null);
    }
  }

  Future<void> _loadFailed(OutboxStatusRepository repository) async {
    final generation = ++_loadGeneration;
    try {
      final operations = await repository.loadFailed(userId: userId);
      if (_disposed || generation != _loadGeneration) return;
      state = state.copyWith(failedOperations: operations, isLoading: false, failure: null);
    } on Object {
      if (_disposed || generation != _loadGeneration) return;
      state = state.copyWith(isLoading: false, failure: OutboxStatusLoadFailure.loadFailed);
    }
  }
}
