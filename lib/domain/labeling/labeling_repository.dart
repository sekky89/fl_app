import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Stateless data contract restricted to the labeling business flow.
abstract interface class LabelingRepository {
  /// Loads current master choices.
  Future<LogisticsMasters> masters();

  /// Loads this flow's eligible voucher details.
  Future<List<LogisticsCandidate>> labelTargets(int partnerId);

  /// Reads or creates the selected detail's work plan.
  Future<LogisticsWorkOrder> prepare(LogisticsCandidate candidate, String operationKey);

  /// Creates an unnamed referenced lot.
  Future<LogisticsMaster> createUnnamedLot(String operationKey);

  /// Records one explicit partial result.
  Future<void> confirmLabeling(LogisticsWorkCommand command, String operationKey);

  /// Opens the operator's native print dialog without recording work completion.
  Future<void> print({required String partner, required String item, required String destination, required int copies});
}
