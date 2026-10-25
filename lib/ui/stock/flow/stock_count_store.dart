import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/app/composition/stock/stock_providers.dart';
import 'package:fl_app/domain/core/operation_cancellation.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stock_count_store.freezed.dart';
part 'stock_count_store.g.dart';

/// One count's business state, retained only while its Flow owns the subscription.
@freezed
abstract class StockCountState with _$StockCountState {
  /// Creates an inactive or active count snapshot.
  const factory StockCountState({LogisticsCount? count, @Default(false) bool busy}) = _StockCountState;
}

/// Owns the selected count, cancellation and the current update's retry identity.
@riverpod
final class StockCountStore extends _$StockCountStore {
  OperationCancellationScope? _cancellation;
  String? _signature;
  String? _key;
  int _generation = 0;

  @override
  StockCountState build() {
    ref.onDispose(_cancel);
    return const StockCountState();
  }

  /// Stops resources without publishing state, for parent teardown.
  void stopResources() => _cancel();

  void _cancel() {
    _generation++;
    _cancellation?.cancel();
    _cancellation?.dispose();
    _cancellation = null;
    _signature = _key = null;
  }

  /// Explicit logical end, including when the counts screen remains mounted.
  void end() {
    _cancel();
    state = const StockCountState();
  }

  /// Resumes an existing unapproved count without calling the parent.
  void resume(LogisticsCount count) {
    end();
    _cancellation = OperationCancellationScope();
    state = StockCountState(count: count);
  }

  /// Begins a count before sending its cancellable start request.
  Future<LogisticsCount?> start(int stockId) async {
    _cancellation ??= OperationCancellationScope();
    return await _update(
      'start:$stockId',
      (key, cancellation) => ref.read(stockRepositoryProvider).startCount(stockId, key, cancellation: cancellation),
    );
  }

  /// Saves the current count while preserving this business lifetime.
  Future<LogisticsCount?> record(num quantity) async {
    final count = state.count;
    if (count == null) return null;
    return await _update(
      'record:${count.id}:${count.version}:$quantity',
      (key, cancellation) =>
          ref.read(stockRepositoryProvider).recordCount(count, quantity, key, cancellation: cancellation),
    );
  }

  /// Approves the saved count; the Flow decides when to release this owner.
  Future<bool> approve() async {
    final count = state.count;
    if (count == null) return false;
    return await _update('approve:${count.id}:${count.version}', (key, cancellation) async {
          await ref.read(stockRepositoryProvider).approveCount(count, key, cancellation: cancellation);
          return count;
        }) !=
        null;
  }

  Future<LogisticsCount?> _update(
    String signature,
    Future<LogisticsCount> Function(String, OperationCancellation) action,
  ) async {
    if (state.busy || _cancellation == null) return null;
    final generation = _generation;
    if (_signature != signature) {
      _signature = signature;
      _key = ref.read(logisticsOperationIdFactoryProvider)();
    }
    state = state.copyWith(busy: true);
    try {
      final result = await action(_key!, _cancellation!.cancellation);
      if (!ref.mounted || generation != _generation) return null;
      _signature = _key = null;
      state = StockCountState(count: result);
      return result;
    } finally {
      if (ref.mounted && generation == _generation) state = state.copyWith(busy: false);
    }
  }
}
