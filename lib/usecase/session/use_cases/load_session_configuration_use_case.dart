import 'package:fl_app/domain/session/business_screen_id.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/domain/session/session_configuration_validator.dart';
import 'package:fl_app/domain/session/session_repository.dart';

/// Loads an immutable login-session snapshot and checks its route contract.
final class LoadSessionConfigurationUseCase {
  const LoadSessionConfigurationUseCase(this._repository);

  final SessionRepository _repository;

  Future<({SessionConfiguration configuration, List<ConfigurationIssue> issues})> call() async {
    final configuration = (await _repository.loadConfiguration()).immutableCopy();
    final issues = SessionConfigurationValidator.validate(configuration, supportedScreenIds: BusinessScreenIds.values);
    return (configuration: configuration, issues: issues);
  }
}
