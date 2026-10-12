import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Stateless data access for the stock flow.
abstract interface class StockRepository {
  /// masters.
  Future<LogisticsMasters> masters();

  /// stocks.
  Future<List<LogisticsStock>> stocks(int ownerOrgId);

  /// reservations.
  Future<List<LogisticsReservation>> reservations();

  /// counts.
  Future<List<LogisticsCount>> counts();

  /// reservationCandidates.
  Future<List<LogisticsCandidate>> reservationCandidates();

  /// reserve.
  Future<void> reserve(int stockId, int detailId, num quantity, String operationKey);

  /// releaseReservation.
  Future<void> releaseReservation(LogisticsReservation reservation, String operationKey);

  /// changeReservation.
  Future<void> changeReservation(LogisticsReservation reservation, num quantity, String operationKey);

  /// startCount.
  Future<LogisticsCount> startCount(int stockId, String operationKey);

  /// recordCount.
  Future<LogisticsCount> recordCount(LogisticsCount count, num quantity, String operationKey);

  /// approveCount.
  Future<void> approveCount(LogisticsCount count, String operationKey);
}
