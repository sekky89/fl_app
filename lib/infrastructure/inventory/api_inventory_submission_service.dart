import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/infrastructure/inventory/inventory_remote_submission_service.dart';

/// Reports unavailable submissions until the replacement inventory API is defined.
final class ApiInventorySubmissionService implements InventoryRemoteSubmissionService {
  /// Creates the stateless adapter for the pending inventory API.
  const ApiInventorySubmissionService();

  @override
  Future<InventorySubmissionReceipt> submit(
    InventorySubmissionCommand command, {
    InventorySubmissionCancellation? cancellation,
  }) async {
    if (cancellation?.isCancelled ?? false) {
      throw const InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.permanentFailure,
        failureKind: InventorySubmissionFailureKind.cancelled,
        code: 'request.cancelled',
      );
    }
    throw const InventoryRemoteSubmissionException(
      disposition: InventorySubmissionDisposition.permanentFailure,
      failureKind: InventorySubmissionFailureKind.serviceUnavailable,
      code: 'inventory.api_unavailable',
    );
  }
}
