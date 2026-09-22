import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/config/app_config.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'startup_controller.freezed.dart';
part 'startup_controller.g.dart';

enum StartupPhase { idle, running, succeeded, failed }

enum StartupStep { environmentConfiguration, authenticationRestore, requiredSdk }

enum StartupFailureKind { invalidConfiguration, authenticationUnavailable, requiredSdkUnavailable, unknown }

@freezed
abstract class StartupFailure with _$StartupFailure {
  const factory StartupFailure({
    required StartupStep step,
    required StartupFailureKind kind,
    required bool retryable,
    @Default(false) bool canSignOut,
  }) = _StartupFailure;
}

@freezed
abstract class StartupState with _$StartupState {
  const factory StartupState({
    @Default(StartupPhase.idle) StartupPhase phase,
    StartupStep? activeStep,
    @Default([]) List<StartupStep> completedSteps,
    AppConfig? configuration,
    AuthenticationState? authentication,
    StartupFailure? failure,
  }) = _StartupState;
}

@Riverpod(keepAlive: true)
final class StartupController extends _$StartupController {
  Future<void>? _activeRun;

  @override
  StartupState build() => const StartupState();

  Future<void> start() {
    if (state.phase == StartupPhase.succeeded) return Future<void>.value();
    return _activeRun ??= _run().whenComplete(() => _activeRun = null);
  }

  Future<bool> signOutAfterAuthenticationFailure() async {
    if (state.failure case StartupFailure(step: StartupStep.authenticationRestore, canSignOut: true)) {
      try {
        await ref.read(startupAuthenticationServiceProvider).signOut();
        state = const StartupState();
        return true;
      } on Object catch (error, stackTrace) {
        ref
            .read(appLoggerProvider)
            .error(
              AppLogEvent.startupStepFailed,
              error,
              stackTrace,
              context: AppLogContext(
                attributes: const {'step': 'authenticationRestore', 'failureKind': 'authenticationUnavailable'},
              ),
            );
      }
    }
    return false;
  }

  Future<void> _run() async {
    state = const StartupState(phase: StartupPhase.running);
    AppConfig? configuration;
    AuthenticationState? authentication;
    final completed = <StartupStep>[];

    Future<T> execute<T>(StartupStep step, Future<T> Function() operation) async {
      state = state.copyWith(activeStep: step, completedSteps: List.unmodifiable(completed));
      ref
          .read(appLoggerProvider)
          .info(AppLogEvent.startupStepStarted, context: AppLogContext(attributes: {'step': step.name}));
      final result = await operation();
      completed.add(step);
      ref
          .read(appLoggerProvider)
          .info(AppLogEvent.startupStepCompleted, context: AppLogContext(attributes: {'step': step.name}));
      return result;
    }

    try {
      configuration = await execute(StartupStep.environmentConfiguration, ref.read(startupConfigurationLoaderProvider));
      // Publish the validated configuration before resolving the Auth0
      // composition, whose client is configured from these values.
      state = state.copyWith(configuration: configuration);
      authentication = await execute(StartupStep.authenticationRestore, () async {
        final service = ref.read(startupAuthenticationServiceProvider);
        final restored = await service.restore();
        if (restored is AuthenticationSignedIn) return restored;
        try {
          return await service.signIn();
        } on AuthenticationException catch (error) {
          // Cancelling Universal Login is an expected user choice. Keep the
          // fixed Login route available as an explicit retry affordance.
          if (error.kind == AuthenticationFailureKind.cancelled) {
            return const AuthenticationSignedOut();
          }
          rethrow;
        }
      });
      await execute(StartupStep.requiredSdk, ref.read(startupRequiredSdkInitializerProvider));
      state = StartupState(
        phase: StartupPhase.succeeded,
        completedSteps: List.unmodifiable(completed),
        configuration: configuration,
        authentication: authentication,
      );
    } on Object catch (error, stackTrace) {
      final step = state.activeStep ?? StartupStep.environmentConfiguration;
      final failure = _classifyFailure(step, error);
      ref
          .read(appLoggerProvider)
          .error(
            AppLogEvent.startupStepFailed,
            error,
            stackTrace,
            context: AppLogContext(attributes: {'step': step.name, 'failureKind': failure.kind.name}),
          );
      state = StartupState(
        phase: StartupPhase.failed,
        completedSteps: List.unmodifiable(completed),
        configuration: configuration,
        authentication: authentication,
        failure: failure,
      );
    }
  }

  StartupFailure _classifyFailure(StartupStep step, Object error) {
    if (error is AuthenticationException) {
      final invalidConfiguration = error.kind == AuthenticationFailureKind.invalidConfiguration;
      return StartupFailure(
        step: step,
        kind: invalidConfiguration
            ? StartupFailureKind.invalidConfiguration
            : StartupFailureKind.authenticationUnavailable,
        retryable: !invalidConfiguration,
        canSignOut: !invalidConfiguration,
      );
    }
    return switch (step) {
      StartupStep.environmentConfiguration when error is FormatException => const StartupFailure(
        step: StartupStep.environmentConfiguration,
        kind: StartupFailureKind.invalidConfiguration,
        retryable: false,
      ),
      StartupStep.environmentConfiguration => const StartupFailure(
        step: StartupStep.environmentConfiguration,
        kind: StartupFailureKind.unknown,
        retryable: true,
      ),
      StartupStep.authenticationRestore => const StartupFailure(
        step: StartupStep.authenticationRestore,
        kind: StartupFailureKind.authenticationUnavailable,
        retryable: true,
        canSignOut: true,
      ),
      StartupStep.requiredSdk => const StartupFailure(
        step: StartupStep.requiredSdk,
        kind: StartupFailureKind.requiredSdkUnavailable,
        retryable: true,
      ),
    };
  }
}
