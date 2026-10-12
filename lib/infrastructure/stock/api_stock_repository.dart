import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/stock/stock_repository.dart';
import 'package:fl_app/infrastructure/logistics/logistics_api_gateway.dart';

/// Maps the stock boundary to the stateless API gateway.
final class ApiStockRepository implements StockRepository {
  /// Creates the api stock repository value.
  const ApiStockRepository(this._gateway);
  final LogisticsApiGateway _gateway;
  @override
  Future<LogisticsMasters> masters() => _gateway.masters();
  @override
  Future<List<LogisticsStock>> stocks(int ownerOrgId) => _gateway.stocks(ownerOrgId);
  @override
  Future<List<LogisticsReservation>> reservations() => _gateway.reservations();
  @override
  Future<List<LogisticsCount>> counts() => _gateway.counts();
  @override
  Future<List<LogisticsCandidate>> reservationCandidates() => _gateway.candidates(LogisticsWorkflow.picking);
  @override
  Future<void> reserve(int stockId, int detailId, num quantity, String operationKey) =>
      _gateway.reserve(stockId, detailId, quantity, operationKey);
  @override
  Future<void> releaseReservation(LogisticsReservation reservation, String operationKey) =>
      _gateway.releaseReservation(reservation, operationKey);
  @override
  Future<void> changeReservation(LogisticsReservation reservation, num quantity, String operationKey) =>
      _gateway.changeReservation(reservation, quantity, operationKey);
  @override
  Future<LogisticsCount> startCount(int stockId, String operationKey) => _gateway.startCount(stockId, operationKey);
  @override
  Future<LogisticsCount> recordCount(LogisticsCount count, num quantity, String operationKey) =>
      _gateway.recordCount(count, quantity, operationKey);
  @override
  Future<void> approveCount(LogisticsCount count, String operationKey) => _gateway.approveCount(count, operationKey);
}
