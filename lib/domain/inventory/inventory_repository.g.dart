// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_repository.dart';

// **************************************************************************
// DevelopmentTraceGenerator
// **************************************************************************

final class InventoryRepositoryDevelopmentTraceProxy implements InventoryRepository {
  const InventoryRepositoryDevelopmentTraceProxy(this._target, this._runtime);

  final InventoryRepository _target;
  final DevelopmentTraceRuntime _runtime;

  @override
  Future<List<InventoryShelf>> loadShelves({InventoryRequestCancellation? cancellation}) => _runtime.future(
    layer: 'repository',
    target: 'InventoryRepository',
    method: 'loadShelves',
    positionalArguments: [],
    namedArguments: {'cancellation': cancellation},
    invoke: () => _target.loadShelves(cancellation: cancellation),
  );

  @override
  Future<List<InventoryProduct>> loadProducts(String shelfId, {InventoryRequestCancellation? cancellation}) =>
      _runtime.future(
        layer: 'repository',
        target: 'InventoryRepository',
        method: 'loadProducts',
        positionalArguments: [shelfId],
        namedArguments: {'cancellation': cancellation},
        invoke: () => _target.loadProducts(shelfId, cancellation: cancellation),
      );
}
