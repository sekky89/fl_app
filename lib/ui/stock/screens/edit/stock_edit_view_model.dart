import 'dart:async';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/app/composition/stock/stock_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/core/operation_cancellation.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/stock/screens/stock_stages.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'stock_edit_view_model.g.dart';
part 'stock_edit_view_model.freezed.dart';

/// Immutable screen-owned display and input state.
@freezed
abstract class StockEditViewState with _$StockEditViewState {
  /// Creates the immutable screen state.
  const factory StockEditViewState({
    required int ownerOrgId,
    required int selectedStockId,
    @Default(false) bool busy,
    @Default(false) bool hasPendingUpdate,
    String? error,
    String? notice,
    NavigationIntent? navigationIntent,
    @Default('') String quantity,
    @Default([]) List<LogisticsStock> stocks,
    @Default([]) List<LogisticsCandidate> candidates,
    int? selectedCandidateId,
  }) = _StockEditViewState;
  const StockEditViewState._();

  /// Selected stock from this screen’s latest read.
  LogisticsStock? get selectedStock => stocks.where((s) => s.id == selectedStockId).firstOrNull;

  /// Selected reservation target from this screen’s latest read.
  LogisticsCandidate? get candidate => candidates.where((c) => c.id == selectedCandidateId).firstOrNull;
}

/// Owns this screen’s reads, actions and navigation effects.
@riverpod
final class StockEditViewModel extends _$StockEditViewModel {
  int _generation = 0;
  late OperationCancellationScope _cancellation;
  String? _signature;
  String? _key;
  Future<void> Function(String)? _pendingUpdate;
  final _effects = UiEffectIdSequence('stock-screen');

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
  StockEditViewState build(int ownerOrgId, int selectedStockId) {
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
    return StockEditViewState(ownerOrgId: ownerOrgId, selectedStockId: selectedStockId);
  }

  /// Retrieves the latest rows for this screen’s route scope.
  Future<void> refreshStock() => _run((generation) async {
    final stocks = await ref
        .read(stockRepositoryProvider)
        .stocks(state.ownerOrgId, cancellation: _cancellation.cancellation);
    if (ref.mounted && generation == _generation) state = state.copyWith(stocks: stocks);
  });

  /// Preserves raw quantity input until explicit validation.
  void setQuantity(String value) => state = state.copyWith(quantity: value);

  /// Loads compatible reservation targets for the selected stock.
  Future<void> reservationCandidates() => _run((generation) async {
    final rows = await ref.read(stockRepositoryProvider).reservationCandidates();
    if (ref.mounted && generation == _generation) {
      state = state.copyWith(
        candidates: rows.where((c) => c.itemVariantId == state.selectedStock?.itemVariantId).toList(),
      );
    }
  });

  /// Selects a candidate from the screen’s current result.
  void selectReservationTarget(LogisticsCandidate value) => state = state.copyWith(selectedCandidateId: value.id);

  /// Validates quantity and reserves the selected stock.
  Future<void> reserve() async {
    final quantity = int.tryParse(state.quantity.trim());
    final stock = state.selectedStock;
    final candidate = state.candidate;
    if (quantity == null || quantity <= 0 || stock == null || candidate == null || quantity > stock.availableQuantity) {
      _invalid();
      return;
    }
    await _update(
      'reserve:${stock.id}:${candidate.id}:$quantity',
      (key) => ref.read(stockRepositoryProvider).reserve(stock.id, candidate.id, quantity, key),
    );
  }

  /// Opens the independent count screen with the stock ID.
  Future<void> startAndOpenCount() async => openStage(StockStage.counts);

  /// Emits navigation containing only route scope and target IDs.
  void openStage(StockStage stage) {
    final configuration = ref.read(sessionViewProvider).configuration;
    final routeId = configuration?.workflows
        .where((w) => w.workflowId == 'stock')
        .firstOrNull
        ?.steps
        .where((step) => step.stepId == stage.name)
        .firstOrNull
        ?.routeId;
    final owner = state.ownerOrgId;
    if (routeId == null) return;
    state = state.copyWith(
      navigationIntent: OpenRouteNavigationIntent(
        id: _effects.next(),
        routeId: routeId,
        queryParameters: [
          RouteParameter(name: 'ownerOrgId', value: '$owner'),
          if (stage == StockStage.edit || stage == StockStage.counts)
            RouteParameter(name: 'stockId', value: '${state.selectedStockId}'),
        ],
      ),
    );
  }
}
