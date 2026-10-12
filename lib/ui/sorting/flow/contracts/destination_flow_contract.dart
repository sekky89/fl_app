import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Minimal business snapshot needed by the sorting destination screen.
abstract interface class SortingDestinationData {
  /// Read-only busy for this stage.
  bool get busy;

  /// Read-only error for this stage.
  String? get error;

  /// Read-only destinations for this stage.
  List<LogisticsMaster> get destinations;

  /// Read-only destinationOfficeId for this stage.
  int? get destinationOfficeId;

  /// Read-only containerSorting for this stage.
  bool get containerSorting;

  /// Read-only order for this stage.
  LogisticsWorkOrder? get order;
}

/// Only operations callable by the sorting destination ViewModel.
abstract interface class SortingDestinationFlowContract {
  /// Next declared stage, resolved by the owning flow.
  String get nextRouteId;

  /// Reload within this stage contract.
  Future<bool> reload();

  /// Choose within this stage contract.
  Future<bool> choose(int id, {required bool containerSorting});
}
