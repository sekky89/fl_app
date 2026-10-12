import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/shipping/shipping_repository.dart';
import 'package:fl_app/infrastructure/logistics/logistics_api_gateway.dart';

/// Stateless API adapter for shipping; it cannot load another business flow.
final class ApiShippingRepository implements ShippingRepository {
  /// Captures the authenticated, cancellation-aware lower gateway.
  const ApiShippingRepository(this.gateway);

  /// Stateless transport and DTO boundary.
  final LogisticsApiGateway gateway;
  @override
  Future<LogisticsMasters> masters() => gateway.masters();
  @override
  Future<List<LogisticsCandidate>> shipments(int partnerId, int destinationOfficeId) async {
    final candidates = await gateway.candidates(
      LogisticsWorkflow.shipping,
      partnerId: partnerId,
      destinationId: destinationOfficeId,
    );
    return List.unmodifiable(candidates.where((candidate) => candidate.deliveryToOfficeId == destinationOfficeId));
  }

  @override
  Future<LogisticsWorkOrder> prepare(LogisticsCandidate candidate, String operationKey, {int? upstreamWorkOrderId}) =>
      gateway.workOrder(candidate, operationKey, upstreamWorkOrderId: upstreamWorkOrderId);
  @override
  Future<LogisticsMaster> createUnnamedLot(String operationKey) => gateway.createLot(operationKey);
  @override
  Future<void> ship(LogisticsWorkCommand command, String operationKey) =>
      gateway.executeWork(command.copyWith(kind: 'shipping'), operationKey);
  @override
  Future<({List<LogisticsStock> stocks, List<LogisticsReservation> reservations})> allocations(int ownerOrgId) async =>
      (stocks: await gateway.stocks(ownerOrgId), reservations: await gateway.reservations());
  @override
  Future<List<LogisticsWorkOrder>> receiptOrders(LogisticsCandidate candidate) async {
    final orders = await gateway.upstreamOrders(candidate.itemVariantId);
    return List.unmodifiable(
      orders.where(
        (order) =>
            (candidate.stockType == 'TC2' &&
                order.steps.any((step) => step.kind == 'sorting' || step.kind == 'container_sorting')) ||
            (candidate.stockType == 'TC1' && order.steps.length == 1 && order.steps.first.kind == 'receiving'),
      ),
    );
  }
}
