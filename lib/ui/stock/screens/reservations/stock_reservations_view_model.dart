import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/stock/flow/contracts/stock_screen_contracts.dart';
import 'package:fl_app/ui/stock/flow/stock_screen_adapters.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'stock_reservations_view_model.freezed.dart';
part 'stock_reservations_view_model.g.dart';

/// Screen state for reservations.
@freezed
abstract class StockReservationsViewState with _$StockReservationsViewState {
  /// Creates the stock reservations view state value.
  const factory StockReservationsViewState({@Default('') String quantity, NavigationIntent? navigationIntent}) =
      _StockReservationsViewState;
}

/// Depends exclusively on the reservations port.
@riverpod
final class StockReservationsViewModel extends _$StockReservationsViewModel {
  final _effects = UiEffectIdSequence('stock-reservations');
  StockReservationsFlow get _flow => ref.read(stockReservationsFlowProvider);
  @override
  StockReservationsViewState build() {
    ref.listen(stockReservationsDataProvider, (previous, next) {
      if (previous?.selectedReservation?.id != next.selectedReservation?.id) {
        state = state.copyWith(quantity: next.selectedReservation?.quantity.toInt().toString() ?? '');
      }
    });
    return StockReservationsViewState(
      quantity: ref.read(stockReservationsDataProvider).selectedReservation?.quantity.toInt().toString() ?? '',
    );
  }

  /// setQuantity.
  void setQuantity(String value) => state = state.copyWith(quantity: value);

  /// selectReservation.
  void selectReservation(LogisticsReservation value) {
    _flow.selectReservation(value);
    state = state.copyWith(quantity: value.quantity.toInt().toString());
  }

  /// changeReservation.
  Future<void> changeReservation() => _flow.changeReservation(int.tryParse(state.quantity.trim()) ?? -1);

  /// release.
  Future<void> release(LogisticsReservation value) => _flow.release(value);

  /// refreshStock.
  Future<void> refreshStock() => _flow.refreshStock();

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
