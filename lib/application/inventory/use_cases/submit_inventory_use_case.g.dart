// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_inventory_use_case.dart';

// **************************************************************************
// DevelopmentTraceGenerator
// **************************************************************************

final class SubmitInventoryUseCaseDevelopmentTraceProxy implements SubmitInventoryUseCase {
  const SubmitInventoryUseCaseDevelopmentTraceProxy(this._target, this._runtime);

  final SubmitInventoryUseCase _target;
  final DevelopmentTraceRuntime _runtime;

  @override
  Future<InventorySubmissionOutcome> execute(InventorySubmissionCommand command) => _runtime.future(
    layer: 'useCase',
    target: 'SubmitInventoryUseCase',
    method: 'execute',
    positionalArguments: [command],
    namedArguments: {},
    invoke: () => _target.execute(command),
  );
}
