import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/stock/flow/contracts/stock_screen_contracts.dart';
import 'package:fl_app/ui/stock/flow/stock_screen_adapters.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'stock_overview_view_model.freezed.dart';
part 'stock_overview_view_model.g.dart';

/// Screen state for overview.
@freezed
abstract class StockOverviewViewState with _$StockOverviewViewState {
  /// Creates the stock overview view state value.
  const factory StockOverviewViewState({NavigationIntent? navigationIntent}) = _StockOverviewViewState;
}

/// Depends exclusively on the overview port.
@riverpod
final class StockOverviewViewModel extends _$StockOverviewViewModel {
  final _effects = UiEffectIdSequence('stock-overview');
  StockOverviewFlow get _flow => ref.read(stockOverviewFlowProvider);
  @override
  StockOverviewViewState build() => const StockOverviewViewState();

  /// setOwner.
  void setOwner(int? value) => _flow.setOwner(value);

  /// refreshStock.
  Future<void> refreshStock() => _flow.refreshStock();

  /// selectStock.
  void selectStock(LogisticsStock value) => _flow.selectStock(value);

  /// retryLoad.
  Future<void> retryLoad() => _flow.retryLoad();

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
