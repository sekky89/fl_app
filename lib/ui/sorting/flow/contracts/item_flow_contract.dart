import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Minimal business snapshot needed by the sorting item screen.
abstract interface class SortingItemData {
  /// Read-only busy for this stage.
  bool get busy;

  /// Read-only error for this stage.
  String? get error;

  /// Read-only candidates for this stage.
  List<LogisticsCandidate> get candidates;
}

/// Only operations callable by the sorting item ViewModel.
abstract interface class SortingItemFlowContract {
  /// Next declared stage, resolved by the owning flow.
  String get nextRouteId;

  /// Reload within this stage contract.
  Future<bool> reload();

  /// Choose within this stage contract.
  Future<bool> choose(LogisticsCandidate candidate);
}
