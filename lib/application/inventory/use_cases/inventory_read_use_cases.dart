import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_repository.dart';

final class LoadInventoryShelvesUseCase {
  const LoadInventoryShelvesUseCase(this._repository);

  final InventoryRepository _repository;

  Future<List<InventoryShelf>> execute({InventoryRequestCancellation? cancellation}) =>
      _repository.loadShelves(cancellation: cancellation);
}

final class LoadInventoryProductsUseCase {
  const LoadInventoryProductsUseCase(this._repository);

  final InventoryRepository _repository;

  Future<List<InventoryProduct>> execute(String shelfId, {InventoryRequestCancellation? cancellation}) =>
      _repository.loadProducts(shelfId, cancellation: cancellation);
}
