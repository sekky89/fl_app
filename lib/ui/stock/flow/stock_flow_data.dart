import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/stock/flow/stock_count_store.dart';
import 'package:fl_app/ui/stock/flow/stock_flow_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stock_flow_data.g.dart';

/// Read-only composition of parent facts and the active child, never stored by either owner.
class StockFlowData {
  /// Composes current immutable snapshots without retaining an inactive child.
  const StockFlowData(this.flow, this.child);

  /// Parent flow facts.
  final StockFlowState flow;

  /// Active child snapshot, absent after logical end.
  final StockCountState? child;

  /// Current masters.
  LogisticsMasters? get masters => flow.masters;

  /// Current busy.
  bool get busy => flow.busy;

  /// Current error.
  String? get error => flow.error;

  /// Current notice.
  String? get notice => flow.notice;

  /// Current ownerOrgId.
  int? get ownerOrgId => flow.ownerOrgId;

  /// Current stocks.
  List<LogisticsStock> get stocks => flow.stocks;

  /// Current reservations.
  List<LogisticsReservation> get reservations => flow.reservations;

  /// Current counts.
  List<LogisticsCount> get counts {
    final active = child?.count;
    if (active == null) return flow.counts;
    return [
      for (final row in flow.counts)
        if (row.id == active.id) active else row,
      if (!flow.counts.any((row) => row.id == active.id)) active,
    ];
  }

  /// Current selectedStock.
  LogisticsStock? get selectedStock => flow.selectedStock;

  /// Current selectedReservation.
  LogisticsReservation? get selectedReservation => flow.selectedReservation;

  /// Current candidates.
  List<LogisticsCandidate> get candidates => flow.candidates;

  /// Current candidate.
  LogisticsCandidate? get candidate => flow.candidate;

  /// Current unapproved count from its sole business owner.
  LogisticsCount? get selectedCount => child?.count;
}

/// Observes a child only while its parent explicitly owns its logical lifetime.
@riverpod
StockFlowData stockFlowData(Ref ref) {
  final flow = ref.watch(stockFlowStoreProvider);
  return StockFlowData(flow, flow.countActive ? ref.watch(stockCountStoreProvider) : null);
}
