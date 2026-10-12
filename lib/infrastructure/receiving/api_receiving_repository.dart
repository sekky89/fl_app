import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/receiving/receiving_repository.dart';
import 'package:fl_app/infrastructure/logistics/logistics_api_gateway.dart';

/// Stateless API adapter for receiving; it cannot load another business flow.
final class ApiReceivingRepository implements ReceivingRepository {
  /// Captures the authenticated, cancellation-aware lower gateway.
  const ApiReceivingRepository(this.gateway);

  /// Stateless transport and DTO boundary.
  final LogisticsApiGateway gateway;
  @override
  Future<LogisticsMasters> masters() => gateway.masters();
  @override
  Future<List<LogisticsCandidate>> arrivals(int partnerId) =>
      gateway.candidates(LogisticsWorkflow.receiving, partnerId: partnerId);
  @override
  Future<LogisticsWorkOrder> prepare(
    LogisticsCandidate candidate,
    String operationKey, {
    bool containerSorting = false,
  }) => gateway.workOrder(candidate, operationKey, containerSorting: containerSorting);
  @override
  Future<LogisticsMaster> createUnnamedLot(String operationKey) => gateway.createLot(operationKey);
  @override
  Future<void> receive(LogisticsWorkCommand command, String operationKey) =>
      gateway.executeWork(command.copyWith(kind: 'receiving'), operationKey);
}
