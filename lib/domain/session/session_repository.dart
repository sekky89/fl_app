import 'package:fl_app/domain/session/session_configuration.dart';

/// Stateless boundary for loading the login-session configuration and lists.
abstract interface class SessionRepository {
  /// Loads the menu and route configuration for the current login session.
  Future<SessionConfiguration> loadConfiguration();

  /// Loads first-step list items for the selected workflow.
  Future<List<Step1Item>> loadStep1Items(String workflowId);

  /// Loads second-step items belonging to the selected first-step item.
  Future<List<Step2Item>> loadStep2Items(String workflowId, String step1ItemId);
}
