import 'package:fl_app/app/composition/outbox/outbox_composition_providers.dart';
import 'package:fl_app/app/session/login_session_id.dart';
import 'package:fl_app/app/session/outbox/login_session_outbox_sync_id.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/usecase/session/use_cases/load_session_configuration_use_case.dart';
import 'package:fl_app/domain/session/session_repository.dart';
import 'package:fl_app/ui/core/ui/app_overlay_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'session_providers.g.dart';

@Riverpod(keepAlive: true)
SessionRepository sessionRepository(Ref ref) {
  return const FakeSessionRepository();
}

@Riverpod(keepAlive: true)
LoadSessionConfigurationUseCase loadSessionConfigurationUseCase(Ref ref) {
  return LoadSessionConfigurationUseCase(ref.watch(sessionRepositoryProvider));
}

@Riverpod(keepAlive: true)
Uuid uuid(Ref ref) => const Uuid();

@Riverpod(keepAlive: true)
Duration splashDelay(Ref ref) => const Duration(milliseconds: 450);

typedef SessionActivation = void Function();

/// App-level orchestration executed immediately before a login session loads.
@Riverpod(keepAlive: true)
SessionActivation sessionActivation(Ref ref) => () {};

typedef SessionTermination = Future<void> Function(LoginSessionId sessionId, String userId);

/// App composition cleanup that must run before login-session state is cleared.
@Riverpod(keepAlive: true)
SessionTermination sessionTermination(Ref ref) => (sessionId, userId) async {
  final syncId = LoginSessionOutboxSyncId(sessionId: sessionId, userId: userId);
  await ref.read(outboxSessionSyncDisposerProvider)(syncId);
  ref.read(appOverlayControllerProvider.notifier).discardForLogout(userId);
};
