import 'package:fl_app/domain/observability/development_trace.dart';
import 'package:fl_app/domain/session/session_configuration.dart';

part 'session_repository.g.dart';

@DevelopmentTrace()
abstract interface class SessionRepository {
  Future<SessionConfiguration> loadConfiguration();

  Future<List<Step1Item>> loadStep1Items(String workflowId);

  Future<List<Step2Item>> loadStep2Items(String workflowId, String step1ItemId);
}
