import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Minimal business snapshot needed by the picking office screen.
abstract interface class PickingOfficeData {
  /// Read-only busy for this stage.
  bool get busy;

  /// Read-only error for this stage.
  String? get error;

  /// Read-only offices for this stage.
  List<LogisticsMaster> get offices;

  /// Read-only officeId for this stage.
  int? get officeId;
}

/// Only operations callable by the picking office ViewModel.
abstract interface class PickingOfficeFlowContract {
  /// Next declared stage, resolved by the owning flow.
  String get nextRouteId;

  /// Reload within this stage contract.
  Future<bool> reload();

  /// Choose within this stage contract.
  Future<bool> choose(int id);
}
