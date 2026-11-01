import 'dart:async';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/app/composition/stock/stock_providers.dart';
import 'package:fl_app/domain/core/operation_cancellation.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'stock_reservations_view_model.g.dart';
part 'stock_reservations_view_model.freezed.dart';

/// Immutable screen-owned display and input state.
@freezed
abstract class StockReservationsViewState with _$StockReservationsViewState {
  /// Creates the immutable screen state.
  const factory StockReservationsViewState({
    required int ownerOrgId,
    @Default(false) bool busy,
    @Default(false) bool hasPendingUpdate,
    String? error,
    String? notice,
    NavigationIntent? navigationIntent,
    @Default('') String quantity,
    @Default([]) List<LogisticsReservation> reservations,
    int? selectedReservationId,
  }) = _StockReservationsViewState;
  const StockReservationsViewState._();

  /// Current editable reservation, if it remains active.
  LogisticsReservation? get selectedReservation =>
      reservations.where((r) => r.id == selectedReservationId && !r.released).firstOrNull;
}

/// Owns this screen’s reads, actions and navigation effects.
@riverpod
final class StockReservationsViewModel extends _$StockReservationsViewModel {
  int _generation = 0;
  late OperationCancellationScope _cancellation;
  String? _signature;
  String? _key;
  Future<void> Function(String)? _pendingUpdate;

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

  Future<void> _update(String signature, Future<void> Function(String key) action) async {
    if (_signature != null && _signature != signature) {
      state = state.copyWith(error: 'request.in_progress');
      return;
    }
    _signature ??= signature;
    _key ??= ref.read(logisticsOperationIdFactoryProvider)();
    _pendingUpdate ??= action;
    state = state.copyWith(hasPendingUpdate: true);
    await retryPending();
  }

  /// Replays the retained command and ID independently of current input or rows.
  Future<void> retryPending() async {
    final key = _key;
    final request = _pendingUpdate;
    if (key == null || request == null) return;
    var applied = false;
    await _run((generation) async {
      try {
        await request(key);
        if (!ref.mounted || generation != _generation || _key != key) return;
        _signature = _key = null;
        _pendingUpdate = null;
        state = state.copyWith(notice: 'saved', hasPendingUpdate: false);
        applied = true;
      } on LogisticsFailure catch (error) {
        if (ref.mounted &&
            generation == _generation &&
            _key == key &&
            error.outcome == LogisticsFailureOutcome.notApplied) {
          _signature = _key = null;
          _pendingUpdate = null;
          state = state.copyWith(hasPendingUpdate: false);
        }
        rethrow;
      }
    });
    if (ref.mounted && applied) await refreshStock();
  }

  void _invalid() => state = state.copyWith(error: 'invalid_input', notice: null);

  /// Consumes only the navigation effect observed by the View.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }

  @override
  StockReservationsViewState build(int ownerOrgId) {
    _cancellation = OperationCancellationScope();
    ref.onDispose(() {
      _generation++;
      _cancellation.dispose();
    });

    unawaited(
      Future<void>.microtask(() async {
        if (ref.mounted) await refreshStock();
      }),
    );
    return StockReservationsViewState(ownerOrgId: ownerOrgId);
  }

  /// Retrieves the latest rows for this screen’s route scope.
  Future<void> refreshStock() => _run((generation) async {
    final repository = ref.read(stockRepositoryProvider);
    final stocks = await repository.stocks(state.ownerOrgId, cancellation: _cancellation.cancellation);
    final rows = await repository.reservations(cancellation: _cancellation.cancellation);
    if (ref.mounted && generation == _generation) {
      state = state.copyWith(
        reservations: rows.where((r) => stocks.any((s) => r.allocations.any((a) => a.stockBalanceId == s.id))).toList(),
      );
    }
  });

  /// Preserves raw quantity input until explicit validation.
  void setQuantity(String value) => state = state.copyWith(quantity: value);

  /// Selects a reservation and initializes its quantity input.
  void selectReservation(LogisticsReservation value) =>
      state = state.copyWith(selectedReservationId: value.id, quantity: '${value.quantity.toInt()}');

  /// Validates and updates the current reservation quantity.
  Future<void> changeReservation() async {
    final quantity = int.tryParse(state.quantity.trim());
    final row = state.selectedReservation;
    if (row == null || quantity == null || quantity <= 0) {
      _invalid();
      return;
    }
    await _update(
      'change:${row.id}:${row.version}:$quantity',
      (key) => ref.read(stockRepositoryProvider).changeReservation(row, quantity, key),
    );
  }

  /// Releases the supplied reservation with its current version.
  Future<void> release(LogisticsReservation row) async {
    await _update(
      'release:${row.id}:${row.version}',
      (key) => ref.read(stockRepositoryProvider).releaseReservation(row, key),
    );
  }
}
