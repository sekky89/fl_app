import 'package:fl_app/app/session/login_session_id.dart';

/// Identifies one user's outbox owner within one authenticated login session.
final class LoginSessionOutboxSyncId {
  const LoginSessionOutboxSyncId({required this.sessionId, required this.userId}) : assert(userId != '');

  final LoginSessionId sessionId;
  final String userId;

  @override
  bool operator ==(Object other) =>
      other is LoginSessionOutboxSyncId && other.sessionId == sessionId && other.userId == userId;

  @override
  int get hashCode => Object.hash(sessionId, userId);
}
