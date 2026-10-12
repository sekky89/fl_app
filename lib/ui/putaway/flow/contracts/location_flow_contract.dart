import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Minimal business snapshot needed by the putaway location screen.
abstract interface class PutawayLocationData {
  /// Read-only busy for this stage.
  bool get busy;

  /// Read-only error for this stage.
  String? get error;

  /// Read-only locations for this stage.
  List<LogisticsMaster> get locations;

  /// Read-only sourceLocationId for this stage.
  int? get sourceLocationId;

  /// Read-only destinationLocationId for this stage.
  int? get destinationLocationId;
}

/// Only operations callable by the putaway location ViewModel.
abstract interface class PutawayLocationFlowContract {
  /// Next declared stage, resolved by the owning flow.
  String get nextRouteId;

  /// Reload within this stage contract.
  Future<bool> reload();

  /// Choose within this stage contract.
  Future<bool> choose(int source, int destination);
}
