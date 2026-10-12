import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/sorting/sorting_repository.dart';
import 'package:fl_app/infrastructure/logistics/logistics_api_gateway.dart';

/// Stateless API adapter for sorting; it cannot load another business flow.
final class ApiSortingRepository implements SortingRepository {
  /// Captures the authenticated, cancellation-aware lower gateway.
  const ApiSortingRepository(this.gateway);

  /// Stateless transport and DTO boundary.
  final LogisticsApiGateway gateway;
  @override
  Future<LogisticsMasters> masters() => gateway.masters();
  @override
  Future<List<LogisticsCandidate>> sortingTargets(int partnerId) =>
      gateway.candidates(LogisticsWorkflow.sorting, partnerId: partnerId);
  @override
  Future<LogisticsWorkOrder> prepare(
    LogisticsCandidate candidate,
    String operationKey, {
    bool containerSorting = false,
  }) => gateway.workOrder(candidate, operationKey, containerSorting: containerSorting);
  @override
  Future<LogisticsMaster> createUnnamedLot(String operationKey) => gateway.createLot(operationKey);
  @override
  Future<void> sort(LogisticsWorkCommand command, String operationKey) => gateway.executeWork(command, operationKey);
}
