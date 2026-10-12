import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/putaway/putaway_repository.dart';
import 'package:fl_app/infrastructure/logistics/logistics_api_gateway.dart';

/// Stateless API adapter for putaway; it cannot load another business flow.
final class ApiPutawayRepository implements PutawayRepository {
  /// Captures the authenticated, cancellation-aware lower gateway.
  const ApiPutawayRepository(this.gateway);

  /// Stateless transport and DTO boundary.
  final LogisticsApiGateway gateway;
  @override
  Future<LogisticsMasters> masters() => gateway.masters();
  @override
  Future<List<LogisticsCandidate>> placements() => gateway.candidates(LogisticsWorkflow.putaway);
  @override
  Future<LogisticsWorkOrder> prepare(LogisticsCandidate candidate, String operationKey) =>
      gateway.workOrder(candidate, operationKey);
  @override
  Future<LogisticsMaster> createUnnamedLot(String operationKey) => gateway.createLot(operationKey);
  @override
  Future<void> putAway(LogisticsWorkCommand command, String operationKey) =>
      gateway.executeWork(command.copyWith(kind: 'putaway'), operationKey);
}
