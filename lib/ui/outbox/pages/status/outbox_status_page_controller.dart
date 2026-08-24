import 'dart:async';

import 'package:fl_app/app/composition/outbox/outbox_composition_providers.dart';
import 'package:fl_app/domain/outbox/outbox_status_repository.dart';
import 'package:fl_app/usecase/outbox/use_cases/outbox_status_use_cases.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'outbox_status_page_controller.freezed.dart';
part 'outbox_status_page_controller.g.dart';

enum OutboxStatusLoadFailure { observe, loadFailed, retry, discard }

@freezed
abstract class OutboxStatusPageState with _$OutboxStatusPageState {
  const factory OutboxStatusPageState({
    OutboxQueueStatus? status,
    @Default([]) List<FailedOutboxOperation> failedOperations,
    @Default(true) bool isLoading,
    String? activeOperationId,
    OutboxStatusLoadFailure? failure,
  }) = _OutboxStatusPageState;
}

/// Page-scoped projection of one authenticated user's durable queue.
@riverpod
final class OutboxStatusPageController extends _$OutboxStatusPageController {
  StreamSubscription<OutboxQueueStatus>? _subscription;
  bool _disposed = false;
  int _loadGeneration = 0;

  @override
  OutboxStatusPageState build(String userId) {
    if (userId.isEmpty) throw ArgumentError.value(userId, 'userId', 'must not be empty');
    final useCases = ref.watch(outboxStatusUseCasesProvider);
    _subscription = useCases
        .observe(userId)
        .listen(
          (status) {
            if (_disposed) return;
            state = state.copyWith(status: status, isLoading: false, failure: null);
            unawaited(_loadFailed(useCases));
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
    return const OutboxStatusPageState();
  }

  Future<void> refresh() => _loadFailed(ref.read(outboxStatusUseCasesProvider));

  Future<void> retry(FailedOutboxOperation operation) => _mutate(
    operation: operation,
    failure: OutboxStatusLoadFailure.retry,
    action: (useCases) => useCases.retry(userId: userId, operationId: operation.operationId),
  );

  Future<void> discard(FailedOutboxOperation operation) => _mutate(
    operation: operation,
    failure: OutboxStatusLoadFailure.discard,
    action: (useCases) => useCases.discard(userId: userId, operationId: operation.operationId),
  );

  Future<void> _mutate({
    required FailedOutboxOperation operation,
    required OutboxStatusLoadFailure failure,
    required Future<void> Function(OutboxStatusUseCases useCases) action,
  }) async {
    if (state.activeOperationId != null) return;
    final useCases = ref.read(outboxStatusUseCasesProvider);
    state = state.copyWith(activeOperationId: operation.operationId, failure: null);
    try {
      await action(useCases);
      if (_disposed) return;
      await _loadFailed(useCases);
    } on Object {
      if (_disposed) return;
      state = state.copyWith(failure: failure);
    } finally {
      if (!_disposed) state = state.copyWith(activeOperationId: null);
    }
  }

  Future<void> _loadFailed(OutboxStatusUseCases useCases) async {
    final generation = ++_loadGeneration;
    try {
      final operations = await useCases.loadFailed(userId);
      if (_disposed || generation != _loadGeneration) return;
      state = state.copyWith(failedOperations: operations, isLoading: false, failure: null);
    } on Object {
      if (_disposed || generation != _loadGeneration) return;
      state = state.copyWith(isLoading: false, failure: OutboxStatusLoadFailure.loadFailed);
    }
  }
}
