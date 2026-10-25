import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/app/composition/stock/stock_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/core/operation_cancellation.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/stock/stock_repository.dart';
import 'package:fl_app/ui/stock/flow/stock_count_store.dart';
import 'package:fl_app/ui/stock/flow/stock_stages.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stock_flow_store.freezed.dart';
part 'stock_flow_store.g.dart';

/// State owned exclusively by one stock business flow.
@freezed
abstract class StockFlowState with _$StockFlowState {
  /// Creates the stock flow state value.
  const factory StockFlowState({
    LogisticsMasters? masters,
    @Default(false) bool busy,
    String? error,
    String? notice,
    int? ownerOrgId,
    @Default([]) List<LogisticsStock> stocks,
    @Default([]) List<LogisticsReservation> reservations,
    @Default([]) List<LogisticsCount> counts,
    int? selectedStockId,
    @Default(false) bool countActive,
    int? selectedReservationId,
    @Default([]) List<LogisticsCandidate> candidates,
    int? selectedCandidateId,
  }) = _StockFlowState;
  const StockFlowState._();

  /// Reservation target derived from the loaded voucher detail list.
  LogisticsCandidate? get candidate => candidates.where((c) => c.id == selectedCandidateId).firstOrNull;

  /// Selected stock derived from the current list snapshot.
  LogisticsStock? get selectedStock => stocks.where((row) => row.id == selectedStockId).firstOrNull;

  /// Selected reservation derived from the current list snapshot.
  LogisticsReservation? get selectedReservation =>
      reservations.where((row) => row.id == selectedReservationId && !row.released).firstOrNull;
}

/// Owns the stock flow and its retry identities.
@riverpod
final class StockFlowStore extends _$StockFlowStore {
  int _generation = 0;
  String? _pendingSignature;
  String? _pendingKey;
  ProviderSubscription<StockCountState>? _countSubscription;
  StockCountStore? _countOwner;
  OperationCancellationScope? _ownerCancellation;

  void _endCount() {
    final subscription = _countSubscription;
    if (subscription == null) return;
    // At logical end, hand the final snapshot back to the Flow's list cache.
    // While active, this list is a read snapshot and the child is authoritative.
    final completed = ref.read(stockCountStoreProvider).count;
    if (completed != null) {
      state = state.copyWith(
        counts: [
          for (final row in state.counts)
            if (row.id == completed.id) completed else row,
          if (!state.counts.any((row) => row.id == completed.id)) completed,
        ],
      );
    }
    ref.read(stockCountStoreProvider.notifier).end();
    _countSubscription = null;
    _countOwner = null;
    subscription.close();
    state = state.copyWith(countActive: false);
  }

  LogisticsCount? get _selectedCount => _countSubscription == null ? null : ref.read(stockCountStoreProvider).count;

  StockCountStore _holdCount() {
    final starting = _countSubscription == null;
    _countSubscription ??= ref.listen(stockCountStoreProvider, (_, _) {});
    final owner = ref.read(stockCountStoreProvider.notifier);
    _countOwner = owner;
    if (starting) owner.end();
    state = state.copyWith(countActive: true);
    return owner;
  }

  /// Resolves a declared stage in this session's immutable route snapshot.
  String? routeForStage(StockStage stage) {
    final session = ref.read(sessionViewProvider);
    if (session is! SessionReady) return null;
    return session.configuration.workflows
        .where((w) => w.workflowId == 'stock')
        .firstOrNull
        ?.steps
        .where((step) => step.stepId == stage.name)
        .firstOrNull
        ?.routeId;
  }

  StockRepository get _repository => ref.read(stockRepositoryProvider);
  @override
  StockFlowState build() {
    _generation++;
    _pendingSignature = null;
    _pendingKey = null;
    ref.watch(stockRepositoryProvider);
    _ownerCancellation = OperationCancellationScope();
    ref.onDispose(() {
      _generation++;
      // Closing the only child listener triggers its cancellation and disposal.
      _countOwner?.stopResources();
      _countOwner = null;
      _countSubscription?.close();
      _countSubscription = null;
      _ownerCancellation?.dispose();
    });
    return const StockFlowState();
  }

  /// Loads master data once for the active flow.
  Future<void> activate() async {
    if (state.masters != null || state.busy) return;
    await _read((generation) async {
      final masters = await _repository.masters();
      if (ref.mounted && generation == _generation) state = state.copyWith(masters: masters);
    });
  }

  /// Retries master loading after a failure.
  Future<void> retryLoad() => activate();

  /// Changes inventory ownership scope.
  void setOwner(int? value) {
    if (state.ownerOrgId == value) return;
    _generation++;
    _ownerCancellation?.dispose();
    _ownerCancellation = OperationCancellationScope();
    _endCount();
    _pendingSignature = _pendingKey = null;
    state = StockFlowState(masters: state.masters, ownerOrgId: value);
  }

  /// Selects a reservation without changing other screen selections.
  void selectReservation(LogisticsReservation reservation) =>
      state = state.copyWith(selectedReservationId: reservation.id);

  /// Updates the selected reservation using one retry identity.
  Future<void> changeReservation(num quantity) async {
    if (state.busy) return;
    final operationGeneration = _generation;
    final reservation = state.selectedReservation;
    if (reservation == null || !quantity.isFinite || quantity != quantity.roundToDouble() || quantity <= 0) {
      _invalid();
      return;
    }
    await _mutate(
      'change-reservation:${reservation.id}:${reservation.version}:$quantity',
      (key, generation) => _repository.changeReservation(reservation, quantity, key),
    );
    if (ref.mounted && operationGeneration == _generation && state.error == null) {
      state = state.copyWith(selectedReservationId: null);
      await refreshStock();
    }
  }

  /// Refreshes balances, allocations and counts in the selected ownership scope.
  Future<void> refreshStock() async {
    final owner = state.ownerOrgId;
    if (owner == null) {
      _invalid();
      return;
    }
    await _read((generation) async {
      final stocks = await _repository.stocks(owner, cancellation: _ownerCancellation!.cancellation);
      if (!ref.mounted || generation != _generation) return;
      final reservations = await _repository.reservations(cancellation: _ownerCancellation!.cancellation);
      if (!ref.mounted || generation != _generation) return;
      final counts = await _repository.counts(cancellation: _ownerCancellation!.cancellation);
      if (ref.mounted && generation == _generation) {
        final selected = _selectedCount;
        if (selected != null) {
          final fresh = counts
              .where(
                (row) =>
                    row.id == selected.id &&
                    row.approvedAt == null &&
                    stocks.any((stock) => stock.id == row.stockBalanceId),
              )
              .firstOrNull;
          if (fresh == null) {
            _endCount();
          } else if (fresh != selected) {
            _holdCount().resume(fresh);
          }
        }
        state = state.copyWith(
          stocks: stocks,
          reservations: reservations
              .where((r) => stocks.any((s) => r.allocations.any((a) => a.stockBalanceId == s.id)))
              .toList(),
          counts: counts.where((c) => stocks.any((s) => s.id == c.stockBalanceId)).toList(),
          selectedStockId: stocks.any((row) => row.id == state.selectedStockId) ? state.selectedStockId : null,
          selectedReservationId: reservations.any((row) => row.id == state.selectedReservationId && !row.released)
              ? state.selectedReservationId
              : null,
        );
      }
    });
  }

  /// Selects a stock row without changing other screen selections.
  void selectStock(LogisticsStock stock) {
    final replacingCount = state.selectedStockId != stock.id && _countSubscription != null;
    if (replacingCount) {
      _generation++;
      _endCount();
    }
    state = state.copyWith(
      selectedStockId: stock.id,
      candidates: [],
      selectedCandidateId: null,
      notice: null,
      busy: !replacingCount && state.busy,
    );
  }

  /// Loads outbound details matching the selected stock item.
  Future<void> reservationCandidates() => _read((generation) async {
    final candidates = await _repository.reservationCandidates();
    if (ref.mounted && generation == _generation) {
      state = state.copyWith(
        candidates: candidates.where((c) => c.itemVariantId == state.selectedStock?.itemVariantId).toList(),
        selectedCandidateId: null,
      );
    }
  });

  /// Selects a voucher detail from the authoritative candidate list.
  void selectReservationTarget(LogisticsCandidate candidate) =>
      state = state.copyWith(selectedCandidateId: candidate.id);

  /// Reserves available stock for the selected voucher detail.
  Future<void> reserve(num quantity) async {
    if (state.busy) return;
    final operationGeneration = _generation;
    final stock = state.selectedStock;
    final candidate = state.candidate;
    if (stock == null ||
        candidate == null ||
        candidate.itemVariantId != stock.itemVariantId ||
        !quantity.isFinite ||
        quantity != quantity.roundToDouble() ||
        quantity <= 0 ||
        quantity > stock.availableQuantity) {
      _invalid();
      return;
    }
    await _mutate(
      'reserve:${stock.id}:${candidate.id}:$quantity',
      (key, generation) => _repository.reserve(stock.id, candidate.id, quantity, key),
    );
    if (ref.mounted && operationGeneration == _generation && state.error == null) await refreshStock();
  }

  /// Releases an allocation using its current version.
  Future<void> release(LogisticsReservation reservation) async {
    if (state.busy) return;
    final operationGeneration = _generation;
    await _mutate(
      'release:${reservation.id}:${reservation.version}',
      (key, generation) => _repository.releaseReservation(reservation, key),
    );
    if (ref.mounted && operationGeneration == _generation && state.error == null) await refreshStock();
  }

  /// Starts an inventory count and retains the selected stock row.
  Future<bool> startCount() async {
    if (state.busy) return false;
    final stock = state.selectedStock;
    if (stock == null) {
      _invalid();
      return false;
    }
    // A successful count is a completed start, so another start owns a fresh child.
    // A failed start has no count and retains its identity for explicit retry.
    if (_selectedCount != null) _endCount();
    final generationAtStart = _generation;
    final child = _holdCount();
    var started = false;
    await _read((generation) async {
      final result = await child.start(stock.id);
      if (!ref.mounted || generation != _generation || result == null) return;
      started = true;
    });
    return started && ref.mounted && generationAtStart == _generation;
  }

  /// Replaces the active counting business unit without changing the screen.
  void selectCount(LogisticsCount count) {
    if (_selectedCount?.id == count.id || count.approvedAt != null) return;
    if (_countSubscription != null) _generation++;
    _endCount();
    state = state.copyWith(busy: false, error: null);
    _holdCount().resume(count);
  }

  /// Saves an integer count including zero, retaining its business lifetime.
  Future<void> recordCount(num quantity) async {
    if (state.busy) return;
    if (_selectedCount == null || !quantity.isFinite || quantity != quantity.roundToDouble() || quantity < 0) {
      _invalid();
      return;
    }
    final child = _holdCount();
    await _read((generation) async {
      final result = await child.record(quantity);
      if (!ref.mounted || generation != _generation || result == null) return;
      state = state.copyWith(notice: 'saved');
    });
  }

  /// Approval ends the child while leaving the counts screen and flow mounted.
  Future<void> approveCount(num savedQuantity) async {
    if (state.busy) return;
    final count = _selectedCount;
    if (count == null || count.countedQuantity == null || savedQuantity != count.countedQuantity) {
      _invalid();
      return;
    }
    final child = _holdCount();
    final operationGeneration = _generation;
    var approved = false;
    await _read((generation) async {
      approved = await child.approve();
      if (!ref.mounted || generation != _generation || !approved) return;
      _endCount();
      state = state.copyWith(notice: 'saved');
    });
    if (ref.mounted && operationGeneration == _generation && approved) await refreshStock();
  }

  Future<void> _read(Future<void> Function(int generation) action) async {
    if (state.busy) return;
    final generation = _generation;
    state = state.copyWith(busy: true, error: null);
    try {
      await action(generation);
      if (ref.mounted && generation == _generation) state = state.copyWith(busy: false);
    } on Object catch (error, stackTrace) {
      _failure(error, stackTrace, generation, phase: 'action');
    }
  }

  Future<void> _mutate(String signature, Future<void> Function(String key, int generation) action) async {
    if (state.busy) return;
    if (_pendingSignature != signature) {
      _pendingSignature = signature;
      _pendingKey = ref.read(logisticsOperationIdFactoryProvider)();
    }
    await _read((generation) async {
      await action(_pendingKey!, generation);
      if (!ref.mounted || generation != _generation) return;
      _pendingSignature = null;
      _pendingKey = null;
      if (ref.mounted && generation == _generation) state = state.copyWith(notice: 'saved');
    });
  }

  void _failure(Object error, StackTrace stackTrace, int generation, {required String phase}) {
    if (!ref.mounted || generation != _generation) return;
    if (error is LogisticsFailure) {
      state = state.copyWith(busy: false, error: error.code, notice: null);
      return;
    }
    ref
        .read(appLoggerProvider)
        .error(
          AppLogEvent.logisticsOperationUnexpected,
          error,
          stackTrace,
          context: AppLogContext(attributes: {'workflow': 'stock', 'phase': phase}),
        );
    state = state.copyWith(busy: false, error: 'unexpected_failure', notice: null);
  }

  void _invalid() => state = state.copyWith(error: 'invalid_input', notice: null);
}
