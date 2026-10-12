import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/stock/flow/contracts/stock_screen_contracts.dart';
import 'package:fl_app/ui/stock/flow/stock_flow_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stock_screen_adapters.g.dart';

/// Overview data projection.
@riverpod
StockOverviewData stockOverviewData(Ref ref) => ref.watch(stockFlowStoreProvider);

/// Overview action port.
@riverpod
StockOverviewFlow stockOverviewFlow(Ref ref) => _OverviewPort(ref);

class _OverviewPort implements StockOverviewFlow {
  const _OverviewPort(this.ref);
  @override
  String? routeForStage(StockStage stage) {
    final session = ref.read(sessionViewProvider);
    if (session is! SessionReady) return null;
    return session.configuration.workflows
        .where((w) => w.workflowId == 'stock')
        .firstOrNull
        ?.steps
        .where((s) => s.stepId == stage.name)
        .firstOrNull
        ?.routeId;
  }

  final Ref ref;
  StockFlowStore get _flow => ref.read(stockFlowStoreProvider.notifier);
  @override
  void setOwner(int? value) => _flow.setOwner(value);
  @override
  Future<void> refreshStock() => _flow.refreshStock();
  @override
  void selectStock(LogisticsStock value) => _flow.selectStock(value);
  @override
  Future<void> retryLoad() => _flow.retryLoad();
}

/// Edit data projection.
@riverpod
StockEditData stockEditData(Ref ref) => ref.watch(stockFlowStoreProvider);

/// Edit action port.
@riverpod
StockEditFlow stockEditFlow(Ref ref) => _EditPort(ref);

class _EditPort implements StockEditFlow {
  const _EditPort(this.ref);
  @override
  String? routeForStage(StockStage stage) {
    final session = ref.read(sessionViewProvider);
    if (session is! SessionReady) return null;
    return session.configuration.workflows
        .where((w) => w.workflowId == 'stock')
        .firstOrNull
        ?.steps
        .where((s) => s.stepId == stage.name)
        .firstOrNull
        ?.routeId;
  }

  final Ref ref;
  StockFlowStore get _flow => ref.read(stockFlowStoreProvider.notifier);
  @override
  Future<void> reservationCandidates() => _flow.reservationCandidates();
  @override
  void selectReservationTarget(LogisticsCandidate value) => _flow.selectReservationTarget(value);
  @override
  Future<void> reserve(num quantity) => _flow.reserve(quantity);
  @override
  Future<bool> startCount() => _flow.startCount();
}

/// Reservations data projection.
@riverpod
StockReservationsData stockReservationsData(Ref ref) => ref.watch(stockFlowStoreProvider);

/// Reservations action port.
@riverpod
StockReservationsFlow stockReservationsFlow(Ref ref) => _ReservationsPort(ref);

class _ReservationsPort implements StockReservationsFlow {
  const _ReservationsPort(this.ref);
  @override
  String? routeForStage(StockStage stage) {
    final session = ref.read(sessionViewProvider);
    if (session is! SessionReady) return null;
    return session.configuration.workflows
        .where((w) => w.workflowId == 'stock')
        .firstOrNull
        ?.steps
        .where((s) => s.stepId == stage.name)
        .firstOrNull
        ?.routeId;
  }

  final Ref ref;
  StockFlowStore get _flow => ref.read(stockFlowStoreProvider.notifier);
  @override
  void selectReservation(LogisticsReservation value) => _flow.selectReservation(value);
  @override
  Future<void> changeReservation(num quantity) => _flow.changeReservation(quantity);
  @override
  Future<void> release(LogisticsReservation value) => _flow.release(value);
  @override
  Future<void> refreshStock() => _flow.refreshStock();
}

/// Counts data projection.
@riverpod
StockCountsData stockCountsData(Ref ref) => ref.watch(stockFlowStoreProvider);

/// Counts action port.
@riverpod
StockCountsFlow stockCountsFlow(Ref ref) => _CountsPort(ref);

class _CountsPort implements StockCountsFlow {
  const _CountsPort(this.ref);
  @override
  String? routeForStage(StockStage stage) {
    final session = ref.read(sessionViewProvider);
    if (session is! SessionReady) return null;
    return session.configuration.workflows
        .where((w) => w.workflowId == 'stock')
        .firstOrNull
        ?.steps
        .where((s) => s.stepId == stage.name)
        .firstOrNull
        ?.routeId;
  }

  final Ref ref;
  StockFlowStore get _flow => ref.read(stockFlowStoreProvider.notifier);
  @override
  void selectCount(LogisticsCount value) => _flow.selectCount(value);
  @override
  Future<void> recordCount(num quantity) => _flow.recordCount(quantity);
  @override
  Future<void> approveCount(num savedQuantity) => _flow.approveCount(savedQuantity);
  @override
  Future<void> refreshStock() => _flow.refreshStock();
}
