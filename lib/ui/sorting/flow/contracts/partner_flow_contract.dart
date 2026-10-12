import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Minimal business snapshot needed by the sorting partner screen.
abstract interface class SortingPartnerData {
  /// Read-only busy for this stage.
  bool get busy;

  /// Read-only error for this stage.
  String? get error;

  /// Read-only organizations for this stage.
  List<LogisticsMaster> get organizations;

  /// Read-only partnerId for this stage.
  int? get partnerId;
}

/// Only operations callable by the sorting partner ViewModel.
abstract interface class SortingPartnerFlowContract {
  /// Next declared stage, resolved by the owning flow.
  String get nextRouteId;

  /// Reload within this stage contract.
  Future<bool> reload();

  /// Choose within this stage contract.
  Future<bool> choose(int id);
}
