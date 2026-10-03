import 'package:fl_app/domain/session/session_repository.dart';
import 'package:fl_app/infrastructure/session/fake_session_repository.dart';
import 'package:fl_app/ui/core/ui/app_overlay_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session_providers.g.dart';

/// Supplies session snapshots through a stateless repository boundary.
@Riverpod(keepAlive: true)
SessionRepository sessionRepository(Ref ref) => const FakeSessionRepository();

/// Minimum initial splash delay, overridable by deterministic tests.
@Riverpod(keepAlive: true)
Duration splashDelay(Ref ref) => const Duration(milliseconds: 450);

/// Cleanup callback invoked for the user whose login session is ending.
typedef SessionTermination = Future<void> Function(String userId);

/// Clears app-owned UI feedback before ending the login session.
@Riverpod(keepAlive: true)
SessionTermination sessionTermination(Ref ref) => (userId) async {
  ref.read(appOverlayControllerProvider.notifier).discardForLogout(userId);
};
