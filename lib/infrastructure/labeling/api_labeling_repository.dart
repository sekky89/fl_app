import 'package:fl_app/domain/labeling/labeling_repository.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/infrastructure/logistics/logistics_api_gateway.dart';

/// Stateless API adapter for labeling; it cannot load another business flow.
final class ApiLabelingRepository implements LabelingRepository {
  /// Captures the authenticated, cancellation-aware lower gateway.
  const ApiLabelingRepository(this.gateway);

  /// Stateless transport and DTO boundary.
  final LogisticsApiGateway gateway;
  @override
  Future<LogisticsMasters> masters() => gateway.masters();
  @override
  Future<List<LogisticsCandidate>> labelTargets(int partnerId) =>
      gateway.candidates(LogisticsWorkflow.labeling, partnerId: partnerId);
  @override
  Future<LogisticsWorkOrder> prepare(LogisticsCandidate candidate, String operationKey) =>
      gateway.workOrder(candidate, operationKey);
  @override
  Future<LogisticsMaster> createUnnamedLot(String operationKey) => gateway.createLot(operationKey);
  @override
  Future<void> confirmLabeling(LogisticsWorkCommand command, String operationKey) =>
      gateway.executeWork(command.copyWith(kind: 'labeling'), operationKey);
  @override
  Future<void> print({
    required String partner,
    required String item,
    required String destination,
    required int copies,
  }) => gateway.printLabel(partner: partner, item: item, destination: destination, copies: copies);
}
