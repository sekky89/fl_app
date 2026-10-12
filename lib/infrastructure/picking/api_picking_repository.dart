import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/picking/picking_repository.dart';
import 'package:fl_app/infrastructure/logistics/logistics_api_gateway.dart';

/// Stateless API adapter for picking; it cannot load another business flow.
final class ApiPickingRepository implements PickingRepository {
  /// Captures the authenticated, cancellation-aware lower gateway.
  const ApiPickingRepository(this.gateway);

  /// Stateless transport and DTO boundary.
  final LogisticsApiGateway gateway;
  @override
  Future<LogisticsMasters> masters() => gateway.masters();
  @override
  Future<List<LogisticsCandidate>> retrievals(int partnerId, int officeId) =>
      gateway.candidates(LogisticsWorkflow.picking, partnerId: partnerId, officeId: officeId);
  @override
  Future<LogisticsWorkOrder> prepare(LogisticsCandidate candidate, String operationKey) =>
      gateway.workOrder(candidate, operationKey);
  @override
  Future<LogisticsMaster> createUnnamedLot(String operationKey) => gateway.createLot(operationKey);
  @override
  Future<void> pick(LogisticsWorkCommand command, String operationKey) =>
      gateway.executeWork(command.copyWith(kind: 'picking'), operationKey);
  @override
  Future<({List<LogisticsStock> stocks, List<LogisticsReservation> reservations})> allocations(int ownerOrgId) async =>
      (stocks: await gateway.stocks(ownerOrgId), reservations: await gateway.reservations());
}
