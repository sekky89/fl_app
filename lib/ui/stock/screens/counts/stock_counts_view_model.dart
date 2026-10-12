import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/stock/flow/contracts/stock_screen_contracts.dart';
import 'package:fl_app/ui/stock/flow/stock_screen_adapters.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'stock_counts_view_model.freezed.dart';
part 'stock_counts_view_model.g.dart';

/// Screen state for counts.
@freezed
abstract class StockCountsViewState with _$StockCountsViewState {
  /// Creates the stock counts view state value.
  const factory StockCountsViewState({@Default('') String quantity, NavigationIntent? navigationIntent}) =
      _StockCountsViewState;
}

/// Depends exclusively on the counts port.
@riverpod
final class StockCountsViewModel extends _$StockCountsViewModel {
  final _effects = UiEffectIdSequence('stock-counts');
  StockCountsFlow get _flow => ref.read(stockCountsFlowProvider);
  @override
  StockCountsViewState build() {
    ref.listen(stockCountsDataProvider, (previous, next) {
      if (previous?.selectedCount?.id != next.selectedCount?.id) {
        state = state.copyWith(quantity: next.selectedCount?.countedQuantity?.toInt().toString() ?? '');
      }
    });
    return StockCountsViewState(
      quantity: ref.read(stockCountsDataProvider).selectedCount?.countedQuantity?.toInt().toString() ?? '',
    );
  }

  /// setQuantity.
  void setQuantity(String value) => state = state.copyWith(quantity: value);

  /// selectCount.
  void selectCount(LogisticsCount value) {
    _flow.selectCount(value);
    state = state.copyWith(quantity: value.countedQuantity?.toInt().toString() ?? '');
  }

  /// recordCount.
  Future<void> recordCount() => _flow.recordCount(int.tryParse(state.quantity.trim()) ?? -1);

  /// approveCount.
  Future<void> approveCount() => _flow.approveCount(int.tryParse(state.quantity.trim()) ?? -1);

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
