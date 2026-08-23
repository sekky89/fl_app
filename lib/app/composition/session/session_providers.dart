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

typedef SessionTermination = void Function(String userId);

/// App composition cleanup that must run before login-session state is cleared.
@Riverpod(keepAlive: true)
SessionTermination sessionTermination(Ref ref) => (userId) {
  ref.read(appOverlayControllerProvider.notifier).discardForLogout(userId);
};
