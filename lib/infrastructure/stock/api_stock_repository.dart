import 'package:fl_app/domain/core/operation_cancellation.dart';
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
  Future<List<LogisticsStock>> stocks(int ownerOrgId, {OperationCancellation? cancellation}) =>
      _gateway.stocks(ownerOrgId, cancellation: cancellation);
  @override
  Future<List<LogisticsReservation>> reservations({OperationCancellation? cancellation}) =>
      _gateway.reservations(cancellation: cancellation);
  @override
  Future<List<LogisticsCount>> counts({OperationCancellation? cancellation}) =>
      _gateway.counts(cancellation: cancellation);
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
  Future<LogisticsCount> startCount(int stockId, String operationKey, {OperationCancellation? cancellation}) =>
      _gateway.startCount(stockId, operationKey, cancellation: cancellation);
  @override
  Future<LogisticsCount> recordCount(
    LogisticsCount count,
    num quantity,
    String operationKey, {
    OperationCancellation? cancellation,
  }) => _gateway.recordCount(count, quantity, operationKey, cancellation: cancellation);
  @override
  Future<void> approveCount(LogisticsCount count, String operationKey, {OperationCancellation? cancellation}) =>
      _gateway.approveCount(count, operationKey, cancellation: cancellation);
}
