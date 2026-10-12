import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/stock/flow/contracts/stock_screen_contracts.dart';
import 'package:fl_app/ui/stock/flow/stock_screen_adapters.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'stock_edit_view_model.freezed.dart';
part 'stock_edit_view_model.g.dart';

/// Screen state for edit.
@freezed
abstract class StockEditViewState with _$StockEditViewState {
  /// Creates the stock edit view state value.
  const factory StockEditViewState({@Default('') String quantity, NavigationIntent? navigationIntent}) =
      _StockEditViewState;
}

/// Depends exclusively on the edit port.
@riverpod
final class StockEditViewModel extends _$StockEditViewModel {
  final _effects = UiEffectIdSequence('stock-edit');
  StockEditFlow get _flow => ref.read(stockEditFlowProvider);
  @override
  StockEditViewState build() {
    ref.listen(stockEditDataProvider, (previous, next) {
      if (previous?.selectedStock?.id != next.selectedStock?.id) state = state.copyWith(quantity: '');
    });
    return const StockEditViewState();
  }

  /// setQuantity.
  void setQuantity(String value) => state = state.copyWith(quantity: value);

  /// reservationCandidates.
  Future<void> reservationCandidates() => _flow.reservationCandidates();

  /// selectReservationTarget.
  void selectReservationTarget(LogisticsCandidate value) => _flow.selectReservationTarget(value);

  /// reserve.
  Future<void> reserve() => _flow.reserve(int.tryParse(state.quantity.trim()) ?? -1);

  /// startCount.
  Future<bool> startCount() => _flow.startCount();

  /// Starts a count before opening its editing stage.
  Future<void> startAndOpenCount() async {
    if (await _flow.startCount()) {
      if (ref.mounted) openStage(StockStage.counts);
    }
  }

  /// Opens a declared stage without transferring business data through routes.
  void openStage(StockStage stage) {
    final routeId = _flow.routeForStage(stage);
    if (routeId == null) return;
    state = state.copyWith(
      navigationIntent: OpenRouteNavigationIntent(id: _effects.next(), routeId: routeId),
    );
  }

  /// Consumes one navigation effect.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
