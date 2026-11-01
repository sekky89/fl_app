import 'dart:async';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/stock/stock_providers.dart';
import 'package:fl_app/domain/core/operation_cancellation.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/stock/stores/count/stock_count_store.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'stock_counts_view_model.g.dart';
part 'stock_counts_view_model.freezed.dart';

/// Immutable screen-owned display and input state.
@freezed
abstract class StockCountsViewState with _$StockCountsViewState {
  /// Creates the immutable screen state.
  const factory StockCountsViewState({
    required int ownerOrgId,
    @Default(false) bool busy,
    @Default(false) bool hasPendingUpdate,
    String? error,
    String? notice,
    NavigationIntent? navigationIntent,
    StockCountState? countSnapshot,
    @Default('') String quantity,
    @Default([]) List<LogisticsCount> counts,
  }) = _StockCountsViewState;
  const StockCountsViewState._();

  /// Current count exposed by the responsibility owner.
  LogisticsCount? get selectedCount => countSnapshot?.count;
}

/// Owns this screen’s reads, actions and navigation effects.
@riverpod
final class StockCountsViewModel extends _$StockCountsViewModel {
  int _generation = 0;
  late OperationCancellationScope _cancellation;

  Future<void> _run(Future<void> Function(int generation) action) async {
    final generation = ++_generation;
    state = state.copyWith(busy: true, error: null);
    try {
      await action(generation);
    } on Object catch (error, stackTrace) {
      if (ref.mounted && generation == _generation) {
        if (error is! LogisticsFailure) {
          ref
              .read(appLoggerProvider)
              .error(
                AppLogEvent.logisticsOperationUnexpected,
                error,
                stackTrace,
                context: AppLogContext(attributes: {'workflow': 'stock', 'phase': 'screen-action'}),
              );
        }
        state = state.copyWith(error: error is LogisticsFailure ? error.code : 'unexpected_failure', notice: null);
      }
    } finally {
      if (ref.mounted && generation == _generation) state = state.copyWith(busy: false);
    }
  }

  void _invalid() => state = state.copyWith(error: 'invalid_input', notice: null);

  /// Consumes only the navigation effect observed by the View.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }

  @override
  StockCountsViewState build(int ownerOrgId, {int? stockId, int? countId}) {
    _cancellation = OperationCancellationScope();
    ref.onDispose(() {
      _generation++;
      _cancellation.dispose();
    });

    final initial = ref.read(stockCountAccessProvider(ownerOrgId, stockId: stockId, countId: countId));
    ref.onDispose(initial.close);
    ref.listen(stockCountAccessProvider(ownerOrgId, stockId: stockId, countId: countId), (previous, next) {
      state = state.copyWith(countSnapshot: next.snapshot, hasPendingUpdate: next.hasPendingUpdate);
    });

    unawaited(
      Future<void>.microtask(() async {
        if (ref.mounted) await refreshStock();
      }),
    );
    return StockCountsViewState(ownerOrgId: ownerOrgId, countSnapshot: initial.snapshot);
  }

  StockCountAccess get _count => ref.read(stockCountAccessProvider(ownerOrgId, stockId: stockId, countId: countId));

  /// Retrieves the latest rows for this screen’s route scope.
  Future<void> refreshStock() => _run((generation) async {
    final repository = ref.read(stockRepositoryProvider);
    final stocks = await repository.stocks(state.ownerOrgId, cancellation: _cancellation.cancellation);
    final counts = await repository.counts(cancellation: _cancellation.cancellation);
    if (!ref.mounted || generation != _generation) return;
    final visible = counts.where((c) => stocks.any((s) => s.id == c.stockBalanceId)).toList();
    state = state.copyWith(counts: visible);
    final current = _count.snapshot.count;
    if (_count.hasPendingUpdate) return;
    if (current != null) {
      final fresh = visible.where((c) => c.id == current.id && c.approvedAt == null).firstOrNull;
      if (fresh == null) {
        _count.end();
      } else if (fresh != current) {
        _count.resume(fresh);
      }
    } else if (countId != null) {
      final selected = visible.where((c) => c.id == countId && c.approvedAt == null).firstOrNull;
      if (selected != null) selectCount(selected);
    } else if (stockId != null && !_started) {
      if (!stocks.any((stock) => stock.id == stockId)) {
        _invalid();
        return;
      }
      _started = true;
      try {
        final result = await _count.start(stockId!);
        if (ref.mounted && generation == _generation && result == null) _started = false;
      } on Object {
        // An explicit retry keeps the responsibility owner's pending request ID.
        _started = false;
        rethrow;
      }
    }
  });
  bool _started = false;

  /// Preserves raw quantity input until explicit validation.
  void setQuantity(String value) => state = state.copyWith(quantity: value);

  /// Selects an unapproved count and initializes quantity input.
  void selectCount(LogisticsCount value) {
    if (value.approvedAt != null) return;
    if (_count.hasPendingUpdate) {
      _invalid();
      return;
    }
    _count.resume(value);
    state = state.copyWith(quantity: value.countedQuantity?.toInt().toString() ?? '');
  }

  /// Replays the retained count action without replacing the quantity draft.
  Future<void> retryPending() async {
    final approval = _count.isApprovalPending;
    await _run((generation) async {
      final result = await _count.retryPending();
      if (!ref.mounted || generation != _generation || result == null) return;
      if (approval) _count.end();
      state = state.copyWith(notice: 'saved');
    });
    if (ref.mounted && state.error == null) await refreshStock();
  }

  /// Validates and records the current count quantity.
  Future<void> recordCount() async {
    final quantity = int.tryParse(state.quantity.trim());
    if (quantity == null || quantity < 0 || _count.snapshot.count == null) {
      _invalid();
      return;
    }
    await _run((generation) async {
      final result = await _count.record(quantity);
      if (ref.mounted && generation == _generation && result != null) state = state.copyWith(notice: 'saved');
    });
  }

  /// Approves only the quantity already saved by the count owner.
  Future<void> approveCount() async {
    final count = _count.snapshot.count;
    if (count == null || count.countedQuantity == null || num.tryParse(state.quantity) != count.countedQuantity) {
      _invalid();
      return;
    }
    await _run((generation) async {
      if (await _count.approve() && ref.mounted && generation == _generation) {
        _count.end();
        state = state.copyWith(notice: 'saved');
      }
    });
    if (ref.mounted && state.error == null) await refreshStock();
  }
}
