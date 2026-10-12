import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/stock/stock_providers.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/stock/stock_repository.dart';
import 'package:fl_app/ui/stock/flow/contracts/stock_screen_contracts.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stock_flow_store.freezed.dart';
part 'stock_flow_store.g.dart';

/// State owned exclusively by one stock business flow.
@freezed
abstract class StockFlowState
    with _$StockFlowState
    implements StockOverviewData, StockEditData, StockReservationsData, StockCountsData {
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
    int? selectedCountId,
    int? selectedReservationId,
    @Default([]) List<LogisticsCandidate> candidates,
    int? selectedCandidateId,
  }) = _StockFlowState;
  const StockFlowState._();

  /// Reservation target derived from the loaded voucher detail list.
  @override
  LogisticsCandidate? get candidate => candidates.where((c) => c.id == selectedCandidateId).firstOrNull;

  /// Selected stock derived from the current list snapshot.
  @override
  LogisticsStock? get selectedStock => stocks.where((row) => row.id == selectedStockId).firstOrNull;

  /// Selected count derived from the current list snapshot.
  @override
  LogisticsCount? get selectedCount =>
      counts.where((row) => row.id == selectedCountId && row.approvedAt == null).firstOrNull;

  /// Selected reservation derived from the current list snapshot.
  @override
  LogisticsReservation? get selectedReservation =>
      reservations.where((row) => row.id == selectedReservationId && !row.released).firstOrNull;
}

/// Owns the stock flow and its retry identities.
@riverpod
final class StockFlowStore extends _$StockFlowStore {
  int _generation = 0;
  String? _pendingSignature;
  String? _pendingKey;

  StockRepository get _repository => ref.read(stockRepositoryProvider);
  @override
  StockFlowState build() {
    _generation++;
    _pendingSignature = null;
    _pendingKey = null;
    ref.watch(stockRepositoryProvider);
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
  void setOwner(int? value) => state = state.copyWith(
    ownerOrgId: value,
    selectedStockId: null,
    selectedCountId: null,
    selectedReservationId: null,
    stocks: [],
    reservations: [],
    counts: [],
    notice: null,
  );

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
      final stocks = await _repository.stocks(owner);
      final reservations = await _repository.reservations();
      final counts = await _repository.counts();
      if (ref.mounted && generation == _generation) {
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
          selectedCountId: counts.any((row) => row.id == state.selectedCountId && row.approvedAt == null)
              ? state.selectedCountId
              : null,
        );
      }
    });
  }

  /// Selects a stock row without changing other screen selections.
  void selectStock(LogisticsStock stock) =>
      state = state.copyWith(selectedStockId: stock.id, candidates: [], selectedCandidateId: null, notice: null);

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
    final generationAtStart = _generation;
    final stock = state.selectedStock;
    if (stock == null) {
      _invalid();
      return false;
    }
    await _mutate('count:${stock.id}', (key, generation) async {
      final count = await _repository.startCount(stock.id, key);
      if (ref.mounted && generation == _generation) {
        state = state.copyWith(
          counts: [...state.counts.where((row) => row.id != count.id), count],
          selectedCountId: count.id,
        );
      }
    });
    return ref.mounted && generationAtStart == _generation && state.error == null && state.selectedCount != null;
  }

  /// Selects an unapproved inventory count.
  void selectCount(LogisticsCount count) => state = state.copyWith(selectedCountId: count.id);

  /// Saves an integer count including zero.
  Future<void> recordCount(num quantity) async {
    if (state.busy) return;
    final count = state.selectedCount;
    if (count == null || !quantity.isFinite || quantity != quantity.roundToDouble() || quantity < 0) {
      _invalid();
      return;
    }
    await _mutate('count-result:${count.id}:${count.version}:$quantity', (key, generation) async {
      final result = await _repository.recordCount(count, quantity, key);
      if (ref.mounted && generation == _generation) {
        state = state.copyWith(
          counts: [
            for (final row in state.counts)
              if (row.id == result.id) result else row,
          ],
        );
      }
    });
  }

  /// Approves only the saved count represented by the submitted quantity.
  Future<void> approveCount(num savedQuantity) async {
    if (state.busy) return;
    final operationGeneration = _generation;
    final count = state.selectedCount;
    if (count == null || count.countedQuantity == null || savedQuantity != count.countedQuantity) {
      _invalid();
      return;
    }
    await _mutate('approve:${count.id}:${count.version}', (key, generation) => _repository.approveCount(count, key));
    if (ref.mounted && operationGeneration == _generation && state.error == null) {
      state = state.copyWith(selectedCountId: null);
      await refreshStock();
    }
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
      _pendingKey = ref.read(stockOperationIdFactoryProvider)();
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
