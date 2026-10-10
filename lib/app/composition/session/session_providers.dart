import 'package:fl_app/app/config/app_config.dart';
import 'package:fl_app/domain/session/session_repository.dart';
import 'package:fl_app/infrastructure/session/fake_session_repository.dart';
import 'package:fl_app/ui/core/ui/app_overlay_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session_providers.g.dart';

/// Supplies a repository for the authenticated configuration.
@Riverpod(keepAlive: true)
SessionRepository sessionRepository(Ref ref, AppConfig configuration) => const FakeSessionRepository();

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
