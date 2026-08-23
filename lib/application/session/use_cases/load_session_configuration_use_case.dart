import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/domain/session/session_repository.dart';

final class LoadSessionConfigurationUseCase {
  const LoadSessionConfigurationUseCase(this._repository);

  final SessionRepository _repository;

  Future<SessionConfiguration> execute() => _repository.loadConfiguration();
}
