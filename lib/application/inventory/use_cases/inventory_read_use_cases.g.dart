// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_read_use_cases.dart';

// **************************************************************************
// DevelopmentTraceGenerator
// **************************************************************************

final class LoadInventoryShelvesUseCaseDevelopmentTraceProxy implements LoadInventoryShelvesUseCase {
  const LoadInventoryShelvesUseCaseDevelopmentTraceProxy(this._target, this._runtime);

  final LoadInventoryShelvesUseCase _target;
  final DevelopmentTraceRuntime _runtime;

  @override
  Future<List<InventoryShelf>> execute({InventoryRequestCancellation? cancellation}) => _runtime.future(
    layer: 'useCase',
    target: 'LoadInventoryShelvesUseCase',
    method: 'execute',
    positionalArguments: [],
    namedArguments: {'cancellation': cancellation},
    invoke: () => _target.execute(cancellation: cancellation),
  );
}

final class LoadInventoryProductsUseCaseDevelopmentTraceProxy implements LoadInventoryProductsUseCase {
  const LoadInventoryProductsUseCaseDevelopmentTraceProxy(this._target, this._runtime);

  final LoadInventoryProductsUseCase _target;
  final DevelopmentTraceRuntime _runtime;

  @override
  Future<List<InventoryProduct>> execute(String shelfId, {InventoryRequestCancellation? cancellation}) =>
      _runtime.future(
        layer: 'useCase',
        target: 'LoadInventoryProductsUseCase',
        method: 'execute',
        positionalArguments: [shelfId],
        namedArguments: {'cancellation': cancellation},
        invoke: () => _target.execute(shelfId, cancellation: cancellation),
      );
}
