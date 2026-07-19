import 'dart:async';

import 'package:fl_app/app/providers/outbox_composition_providers.dart';
import 'package:fl_app/domain/outbox/outbox_status_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum OutboxStatusLoadFailure { observe, loadFailed, retry, discard }

final class OutboxStatusViewState {
  const OutboxStatusViewState({
    this.status,
    this.failedOperations = const [],
    this.isLoading = true,
    this.activeOperationId,
    this.failure,
  });

  final OutboxQueueStatus? status;
  final List<FailedOutboxOperation> failedOperations;
  final bool isLoading;
  final String? activeOperationId;
  final OutboxStatusLoadFailure? failure;

  OutboxStatusViewState copyWith({
    OutboxQueueStatus? status,
    List<FailedOutboxOperation>? failedOperations,
    bool? isLoading,
    String? activeOperationId,
    bool clearActiveOperation = false,
    OutboxStatusLoadFailure? failure,
    bool clearFailure = false,
  }) => OutboxStatusViewState(
    status: status ?? this.status,
    failedOperations: failedOperations ?? this.failedOperations,
    isLoading: isLoading ?? this.isLoading,
    activeOperationId: clearActiveOperation ? null : (activeOperationId ?? this.activeOperationId),
    failure: clearFailure ? null : (failure ?? this.failure),
  );
}

final outboxStatusViewModelProvider = NotifierProvider.autoDispose
    .family<OutboxStatusViewModel, OutboxStatusViewState, String>(OutboxStatusViewModel.new);

/// Page-scoped projection of one authenticated user's durable queue.
final class OutboxStatusViewModel extends Notifier<OutboxStatusViewState> {
  OutboxStatusViewModel(this.userId);

  final String userId;
  StreamSubscription<OutboxQueueStatus>? _subscription;
  bool _disposed = false;
  int _loadGeneration = 0;

  @override
  OutboxStatusViewState build() {
    if (userId.isEmpty) throw ArgumentError.value(userId, 'userId', 'must not be empty');
    final repository = ref.watch(outboxStatusRepositoryProvider);
    _subscription = repository
        .watchStatus(userId)
        .listen(
          (status) {
            if (_disposed) return;
            state = state.copyWith(status: status, isLoading: false, clearFailure: true);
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
    state = state.copyWith(activeOperationId: operation.operationId, clearFailure: true);
    try {
      await action(repository);
      if (_disposed) return;
      await _loadFailed(repository);
    } on Object {
      if (_disposed) return;
      state = state.copyWith(failure: failure);
    } finally {
      if (!_disposed) state = state.copyWith(clearActiveOperation: true);
    }
  }

  Future<void> _loadFailed(OutboxStatusRepository repository) async {
    final generation = ++_loadGeneration;
    try {
      final operations = await repository.loadFailed(userId: userId);
      if (_disposed || generation != _loadGeneration) return;
      state = state.copyWith(failedOperations: operations, isLoading: false, clearFailure: true);
    } on Object {
      if (_disposed || generation != _loadGeneration) return;
      state = state.copyWith(isLoading: false, failure: OutboxStatusLoadFailure.loadFailed);
    }
  }
}
