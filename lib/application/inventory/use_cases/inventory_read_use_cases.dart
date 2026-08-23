import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_repository.dart';
import 'package:fl_app/domain/observability/development_trace.dart';

part 'inventory_read_use_cases.g.dart';

@DevelopmentTrace()
abstract interface class LoadInventoryShelvesUseCase {
  const factory LoadInventoryShelvesUseCase(InventoryRepository repository) = _LoadInventoryShelvesUseCase;

  Future<List<InventoryShelf>> execute({InventoryRequestCancellation? cancellation});
}

final class _LoadInventoryShelvesUseCase implements LoadInventoryShelvesUseCase {
  const _LoadInventoryShelvesUseCase(this._repository);

  final InventoryRepository _repository;

  @override
  Future<List<InventoryShelf>> execute({InventoryRequestCancellation? cancellation}) =>
      _repository.loadShelves(cancellation: cancellation);
}

@DevelopmentTrace()
abstract interface class LoadInventoryProductsUseCase {
  const factory LoadInventoryProductsUseCase(InventoryRepository repository) = _LoadInventoryProductsUseCase;

  Future<List<InventoryProduct>> execute(String shelfId, {InventoryRequestCancellation? cancellation});
}

final class _LoadInventoryProductsUseCase implements LoadInventoryProductsUseCase {
  const _LoadInventoryProductsUseCase(this._repository);

  final InventoryRepository _repository;

  @override
  Future<List<InventoryProduct>> execute(String shelfId, {InventoryRequestCancellation? cancellation}) =>
      _repository.loadProducts(shelfId, cancellation: cancellation);
}
