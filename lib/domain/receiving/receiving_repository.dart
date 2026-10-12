import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Stateless data contract restricted to the receiving business flow.
abstract interface class ReceivingRepository {
  /// Loads current master choices.
  Future<LogisticsMasters> masters();

  /// Loads this flow's eligible voucher details.
  Future<List<LogisticsCandidate>> arrivals(int partnerId);

  /// Reads or creates the selected detail's work plan.
  Future<LogisticsWorkOrder> prepare(
    LogisticsCandidate candidate,
    String operationKey, {
    bool containerSorting = false,
  });

  /// Creates an unnamed referenced lot.
  Future<LogisticsMaster> createUnnamedLot(String operationKey);

  /// Records one explicit partial result.
  Future<void> receive(LogisticsWorkCommand command, String operationKey);
}
