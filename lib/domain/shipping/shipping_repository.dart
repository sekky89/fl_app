import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Stateless data contract restricted to the shipping business flow.
abstract interface class ShippingRepository {
  /// Loads current master choices.
  Future<LogisticsMasters> masters();

  /// Loads this flow's eligible voucher details.
  Future<List<LogisticsCandidate>> shipments(int partnerId, int destinationOfficeId);

  /// Reads or creates the selected detail's work plan.
  Future<LogisticsWorkOrder> prepare(LogisticsCandidate candidate, String operationKey, {int? upstreamWorkOrderId});

  /// Creates an unnamed referenced lot.
  Future<LogisticsMaster> createUnnamedLot(String operationKey);

  /// Records one explicit partial result.
  Future<void> ship(LogisticsWorkCommand command, String operationKey);

  /// Reads only outbound allocations for this selected owner.
  Future<({List<LogisticsStock> stocks, List<LogisticsReservation> reservations})> allocations(int ownerOrgId);

  /// Lists compatible receipt orders for the selected outbound detail.
  Future<List<LogisticsWorkOrder>> receiptOrders(LogisticsCandidate candidate);
}
