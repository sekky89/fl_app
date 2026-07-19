import 'package:fl_app/domain/inventory/inventory_models.dart';

abstract interface class InventoryRepository {
  Future<List<InventoryShelf>> loadShelves();

  Future<List<InventoryProduct>> loadProducts(String shelfId);

  Future<InventorySubmissionReceipt> submit(InventorySubmissionRequest request);
}
