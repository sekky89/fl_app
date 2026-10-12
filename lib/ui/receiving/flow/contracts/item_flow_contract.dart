import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Minimal business snapshot needed by the receiving item screen.
abstract interface class ReceivingItemData {
  /// Read-only busy for this stage.
  bool get busy;

  /// Read-only error for this stage.
  String? get error;

  /// Read-only candidates for this stage.
  List<LogisticsCandidate> get candidates;
}

/// Only operations callable by the receiving item ViewModel.
abstract interface class ReceivingItemFlowContract {
  /// Next declared stage, resolved by the owning flow.
  String get nextRouteId;

  /// Reload within this stage contract.
  Future<bool> reload();

  /// Choose within this stage contract.
  Future<bool> choose(LogisticsCandidate candidate);
}
