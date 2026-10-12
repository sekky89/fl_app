import 'package:fl_app/domain/session/session_configuration.dart';

/// Stateless boundary for loading the login-session configuration.
abstract interface class SessionRepository {
  /// Loads the menu and route configuration for the current login session.
  Future<SessionConfiguration> loadConfiguration();
}
