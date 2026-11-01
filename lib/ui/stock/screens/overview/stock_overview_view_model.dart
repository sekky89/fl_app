import 'dart:async';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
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
part 'stock_overview_view_model.g.dart';
part 'stock_overview_view_model.freezed.dart';

/// Immutable screen-owned display and input state.
@freezed
abstract class StockOverviewViewState with _$StockOverviewViewState {
  /// Creates the immutable screen state.
  const factory StockOverviewViewState({
    @Default(false) bool busy,
    String? error,
    String? notice,
    NavigationIntent? navigationIntent,
    LogisticsMasters? masters,
    int? ownerOrgId,
    int? selectedStockId,
    @Default([]) List<LogisticsStock> stocks,
  }) = _StockOverviewViewState;
  const StockOverviewViewState._();
}

/// Owns this screen’s reads, actions and navigation effects.
@riverpod
final class StockOverviewViewModel extends _$StockOverviewViewModel {
  int _generation = 0;
  late OperationCancellationScope _cancellation;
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

  /// Consumes only the navigation effect observed by the View.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }

  @override
  StockOverviewViewState build() {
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
    return const StockOverviewViewState();
  }

  /// Retrieves the latest rows for this screen’s route scope.
  Future<void> refreshStock() => _run((generation) async {
    final repository = ref.read(stockRepositoryProvider);
    final masters = await repository.masters();
    final owner = state.ownerOrgId;
    final stocks = owner == null
        ? <LogisticsStock>[]
        : await repository.stocks(owner, cancellation: _cancellation.cancellation);
    if (ref.mounted && generation == _generation) state = state.copyWith(masters: masters, stocks: stocks);
  });

  /// Retries this screen’s initial data loading.
  Future<void> retryLoad() => refreshStock();

  /// Replaces the inventory scope and cancels its previous read.
  void setOwner(int? value) {
    _generation++;
    _cancellation.dispose();
    _cancellation = OperationCancellationScope();
    state = StockOverviewViewState(masters: state.masters, ownerOrgId: value);
    unawaited(refreshStock());
  }

  /// Selects the target ID for subsequent navigation.
  void selectStock(LogisticsStock stock) => state = state.copyWith(selectedStockId: stock.id);

  /// Resolves the stock item’s display label from loaded masters.
  String itemLabel(LogisticsStock stock) =>
      state.masters?.items.where((r) => r.id == stock.itemVariantId).firstOrNull?.label ?? '';

  /// Resolves the stock location’s display label.
  String locationLabel(LogisticsStock stock) =>
      state.masters?.locations.where((r) => r.id == stock.locationId).firstOrNull?.label ?? '';

  /// Resolves the stock lot’s display label.
  String lotLabel(LogisticsStock stock) =>
      state.masters?.lots.where((r) => r.id == stock.lotId).firstOrNull?.label ?? '';

  /// Resolves the stock status’s display label.
  String statusLabel(LogisticsStock stock) =>
      state.masters?.stockStatuses.where((r) => r.id == stock.stockStatusId).firstOrNull?.label ?? '';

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
    if (routeId == null || owner == null) return;
    state = state.copyWith(
      navigationIntent: OpenRouteNavigationIntent(
        id: _effects.next(),
        routeId: routeId,
        queryParameters: [
          RouteParameter(name: 'ownerOrgId', value: '$owner'),
          if (state.selectedStockId != null && (stage == StockStage.edit || stage == StockStage.counts))
            RouteParameter(name: 'stockId', value: '${state.selectedStockId}'),
        ],
      ),
    );
  }
}
