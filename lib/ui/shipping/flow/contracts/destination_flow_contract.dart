import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Minimal business snapshot needed by the shipping destination screen.
abstract interface class ShippingDestinationData {
  /// Read-only busy for this stage.
  bool get busy;

  /// Read-only error for this stage.
  String? get error;

  /// Read-only destinations for this stage.
  List<LogisticsMaster> get destinations;

  /// Read-only destinationOfficeId for this stage.
  int? get destinationOfficeId;
}

/// Only operations callable by the shipping destination ViewModel.
abstract interface class ShippingDestinationFlowContract {
  /// Next declared stage, resolved by the owning flow.
  String get nextRouteId;

  /// Reload within this stage contract.
  Future<bool> reload();

  /// Choose within this stage contract.
  Future<bool> choose(int id);
}
