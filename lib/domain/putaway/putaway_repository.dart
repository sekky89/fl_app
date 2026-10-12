import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Stateless data contract restricted to the putaway business flow.
abstract interface class PutawayRepository {
  /// Loads current master choices.
  Future<LogisticsMasters> masters();

  /// Loads this flow's eligible voucher details.
  Future<List<LogisticsCandidate>> placements();

  /// Reads or creates the selected detail's work plan.
  Future<LogisticsWorkOrder> prepare(LogisticsCandidate candidate, String operationKey);

  /// Creates an unnamed referenced lot.
  Future<LogisticsMaster> createUnnamedLot(String operationKey);

  /// Records one explicit partial result.
  Future<void> putAway(LogisticsWorkCommand command, String operationKey);
}
