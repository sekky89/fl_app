import 'package:fl_app/domain/observability/development_trace.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/domain/session/session_repository.dart';

part 'load_session_configuration_use_case.g.dart';

@DevelopmentTrace()
abstract interface class LoadSessionConfigurationUseCase {
  const factory LoadSessionConfigurationUseCase(SessionRepository repository) = _LoadSessionConfigurationUseCase;

  Future<SessionConfiguration> execute();
}

final class _LoadSessionConfigurationUseCase implements LoadSessionConfigurationUseCase {
  const _LoadSessionConfigurationUseCase(this._repository);

  final SessionRepository _repository;

  @override
  Future<SessionConfiguration> execute() => _repository.loadConfiguration();
}
