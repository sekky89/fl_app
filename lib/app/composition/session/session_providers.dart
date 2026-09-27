import 'package:fl_app/infrastructure/session/fake_session_repository.dart';
import 'package:fl_app/domain/session/session_repository.dart';
import 'package:fl_app/ui/core/ui/app_overlay_controller.dart';
import 'package:fl_app/usecase/session/use_cases/load_session_configuration_use_case.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'session_providers.g.dart';

@Riverpod(keepAlive: true)
SessionRepository sessionRepository(Ref ref) => const FakeSessionRepository();

@Riverpod(keepAlive: true)
LoadSessionConfigurationUseCase loadSessionConfigurationUseCase(Ref ref) =>
    LoadSessionConfigurationUseCase(ref.watch(sessionRepositoryProvider));

@Riverpod(keepAlive: true)
Uuid uuid(Ref ref) => const Uuid();

@Riverpod(keepAlive: true)
Duration splashDelay(Ref ref) => const Duration(milliseconds: 450);

typedef SessionTermination = Future<void> Function(String userId);

/// Clears app-owned UI feedback before ending the login session.
@Riverpod(keepAlive: true)
SessionTermination sessionTermination(Ref ref) => (userId) async {
  ref.read(appOverlayControllerProvider.notifier).discardForLogout(userId);
};
