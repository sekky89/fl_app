import 'package:fl_app/domain/core/operation_cancellation.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Stateless data access for the stock flow.
abstract interface class StockRepository {
  /// masters.
  Future<LogisticsMasters> masters();

  /// stocks.
  Future<List<LogisticsStock>> stocks(int ownerOrgId, {OperationCancellation? cancellation});

  /// reservations.
  Future<List<LogisticsReservation>> reservations({OperationCancellation? cancellation});

  /// counts.
  Future<List<LogisticsCount>> counts({OperationCancellation? cancellation});

  /// reservationCandidates.
  Future<List<LogisticsCandidate>> reservationCandidates();

  /// reserve.
  Future<void> reserve(int stockId, int detailId, num quantity, String operationKey);

  /// releaseReservation.
  Future<void> releaseReservation(LogisticsReservation reservation, String operationKey);

  /// changeReservation.
  Future<void> changeReservation(LogisticsReservation reservation, num quantity, String operationKey);

  /// startCount.
  Future<LogisticsCount> startCount(int stockId, String operationKey, {OperationCancellation? cancellation});

  /// recordCount.
  Future<LogisticsCount> recordCount(
    LogisticsCount count,
    num quantity,
    String operationKey, {
    OperationCancellation? cancellation,
  });

  /// approveCount.
  Future<void> approveCount(LogisticsCount count, String operationKey, {OperationCancellation? cancellation});
}
