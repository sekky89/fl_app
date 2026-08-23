// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'load_session_configuration_use_case.dart';

// **************************************************************************
// DevelopmentTraceGenerator
// **************************************************************************

final class LoadSessionConfigurationUseCaseDevelopmentTraceProxy implements LoadSessionConfigurationUseCase {
  const LoadSessionConfigurationUseCaseDevelopmentTraceProxy(this._target, this._runtime);

  final LoadSessionConfigurationUseCase _target;
  final DevelopmentTraceRuntime _runtime;

  @override
  Future<SessionConfiguration> execute() => _runtime.future(
    layer: 'useCase',
    target: 'LoadSessionConfigurationUseCase',
    method: 'execute',
    positionalArguments: [],
    namedArguments: {},
    invoke: () => _target.execute(),
  );
}
