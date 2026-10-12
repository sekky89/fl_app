import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Minimal business snapshot needed by the picking work screen.
abstract interface class PickingWorkData {
  /// Read-only busy for this stage.
  bool get busy;

  /// Read-only error for this stage.
  String? get error;

  /// Read-only resultSaved for this stage.
  bool get resultSaved;

  /// Read-only candidate for this stage.
  LogisticsCandidate? get candidate;

  /// Read-only order for this stage.
  LogisticsWorkOrder? get order;

  /// Read-only organizations for this stage.
  List<LogisticsMaster> get organizations;

  /// Read-only lots for this stage.
  List<LogisticsMaster> get lots;

  /// Read-only statuses for this stage.
  List<LogisticsMaster> get statuses;

  /// Read-only locations for this stage.
  List<LogisticsMaster> get locations;
}

/// Only operations callable by the picking work ViewModel.
abstract interface class PickingWorkFlowContract {
  /// Reload within this stage contract.
  Future<bool> reload();

  /// Prepare within this stage contract.
  Future<bool> prepare();

  /// Refresh within this stage contract.
  Future<bool> refresh();

  /// Createlot within this stage contract.
  Future<int?> createLot();

  /// Submit within this stage contract.
  Future<bool> submit({
    required int quantity,
    required int ownerOrgId,
    required int lotId,
    required int stockStatusId,
    required int sourceLocationId,
    required int destinationLocationId,
    int? reservationId,
  });

  /// Allocations within this stage contract.
  Future<({List<LogisticsStock> stocks, List<LogisticsReservation> reservations})> allocations(int ownerOrgId);
}
