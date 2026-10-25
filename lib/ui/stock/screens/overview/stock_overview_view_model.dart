import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/stock/flow/stock_flow_store.dart';
import 'package:fl_app/ui/stock/flow/stock_stages.dart';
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

/// Owns screen interaction and delegates business actions to its Flow.
@riverpod
final class StockOverviewViewModel extends _$StockOverviewViewModel {
  final _effects = UiEffectIdSequence('stock-overview');
  StockFlowStore get _flow => ref.read(stockFlowStoreProvider.notifier);
  @override
  StockOverviewViewState build() => const StockOverviewViewState();

  /// Item label for a stock row in the current master snapshot.
  String itemLabel(LogisticsStock stock) =>
      ref
          .read(stockFlowStoreProvider)
          .masters
          ?.items
          .where((row) => row.id == stock.itemVariantId)
          .firstOrNull
          ?.label ??
      '';

  /// Location label for a stock row.
  String locationLabel(LogisticsStock stock) =>
      ref
          .read(stockFlowStoreProvider)
          .masters
          ?.locations
          .where((row) => row.id == stock.locationId)
          .firstOrNull
          ?.label ??
      '';

  /// Lot label for a stock row.
  String lotLabel(LogisticsStock stock) =>
      ref.read(stockFlowStoreProvider).masters?.lots.where((row) => row.id == stock.lotId).firstOrNull?.label ?? '';

  /// Stock status label for a stock row.
  String statusLabel(LogisticsStock stock) =>
      ref
          .read(stockFlowStoreProvider)
          .masters
          ?.stockStatuses
          .where((row) => row.id == stock.stockStatusId)
          .firstOrNull
          ?.label ??
      '';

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
