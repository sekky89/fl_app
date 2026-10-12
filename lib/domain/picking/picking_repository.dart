import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Stateless data contract restricted to the picking business flow.
abstract interface class PickingRepository {
  /// Loads current master choices.
  Future<LogisticsMasters> masters();

  /// Loads this flow's eligible voucher details.
  Future<List<LogisticsCandidate>> retrievals(int partnerId, int officeId);

  /// Reads or creates the selected detail's work plan.
  Future<LogisticsWorkOrder> prepare(LogisticsCandidate candidate, String operationKey);

  /// Creates an unnamed referenced lot.
  Future<LogisticsMaster> createUnnamedLot(String operationKey);

  /// Records one explicit partial result.
  Future<void> pick(LogisticsWorkCommand command, String operationKey);

  /// Reads only outbound allocations for this selected owner.
  Future<({List<LogisticsStock> stocks, List<LogisticsReservation> reservations})> allocations(int ownerOrgId);
}
