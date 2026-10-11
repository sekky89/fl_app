import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_repository.dart';

/// Reports unavailable reads until the replacement inventory API is defined.
final class ApiInventoryRepository implements InventoryRepository {
  /// Creates the stateless adapter for the pending inventory API.
  const ApiInventoryRepository();

  @override
  Future<List<InventoryShelf>> loadShelves({InventoryRequestCancellation? cancellation}) async {
    _unavailable(cancellation);
  }

  @override
  Future<List<InventoryProduct>> loadProducts(String shelfId, {InventoryRequestCancellation? cancellation}) async {
    _unavailable(cancellation);
  }
}

Never _unavailable(InventoryRequestCancellation? cancellation) {
  if (cancellation?.isCancelled ?? false) {
    throw const InventoryRepositoryException(InventoryRepositoryFailureKind.cancelled);
  }
  throw const InventoryRepositoryException(InventoryRepositoryFailureKind.serviceUnavailable);
}
