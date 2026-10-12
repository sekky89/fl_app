import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Minimal business snapshot needed by the shipping inspection screen.
abstract interface class ShippingInspectionData {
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

  /// Read-only candidates for this stage.
  List<LogisticsCandidate> get candidates;

  /// Read-only upstreamOrders for this stage.
  List<LogisticsWorkOrder> get upstreamOrders;
}

/// Only operations callable by the shipping inspection ViewModel.
abstract interface class ShippingInspectionFlowContract {
  /// Reload within this stage contract.
  Future<bool> reload();

  /// Choose within this stage contract.
  Future<bool> choose(LogisticsCandidate candidate);

  /// Prepare within this stage contract.
  Future<bool> prepare({int? upstreamOrderId});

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
    int? reservationId,
  });

  /// Allocations within this stage contract.
  Future<({List<LogisticsStock> stocks, List<LogisticsReservation> reservations})> allocations(int ownerOrgId);
}
