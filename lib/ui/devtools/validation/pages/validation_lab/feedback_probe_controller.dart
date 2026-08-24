import 'dart:async';

import 'package:fl_app/app/composition/feedback/user_feedback_providers.dart';
import 'package:fl_app/domain/feedback/user_feedback.dart';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/ui/devtools/validation/pages/validation_lab/validation_lab_page_controller.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'feedback_probe_controller.freezed.dart';
part 'feedback_probe_controller.g.dart';

extension FeedbackProbeFixtureCapabilities on FeedbackProbeFixture {
  bool get usesAudio => this == FeedbackProbeFixture.audioOnly || this == FeedbackProbeFixture.audioAndHaptic;

  bool get usesHaptic => this == FeedbackProbeFixture.hapticOnly || this == FeedbackProbeFixture.audioAndHaptic;
}

enum FeedbackProbePhase { idle, running, completed, failed }

@freezed
abstract class FeedbackProbeState with _$FeedbackProbeState {
  const FeedbackProbeState._();

  const factory FeedbackProbeState({
    required FeedbackProbePhase phase,
    required FeedbackProbeFixture fixture,
    required Duration elapsed,
    String? failureType,
  }) = _FeedbackProbeState;

  const factory FeedbackProbeState.idle({
    @Default(FeedbackProbePhase.idle) FeedbackProbePhase phase,
    @Default(FeedbackProbeFixture.audioAndHaptic) FeedbackProbeFixture fixture,
    @Default(Duration.zero) Duration elapsed,
    String? failureType,
  }) = _FeedbackProbeStateIdle;

  String get observableValue {
    final elapsedMilliseconds = elapsed.inMicroseconds / Duration.microsecondsPerMillisecond;
    final failure = failureType == null ? '' : ';failure=$failureType';
    return 'phase=${phase.name};fixture=${fixture.name};elapsedMs=${elapsedMilliseconds.toStringAsFixed(3)}$failure';
  }
}

/// Small delay keeps the running state observable and gives page disposal a
/// deterministic cancellation point before any native feedback is invoked.
@Riverpod(keepAlive: true)
Duration feedbackProbeStartDelay(Ref ref) => const Duration(milliseconds: 32);

/// Page-scoped probe. Disposing the Validation Lab invalidates pending work,
/// and a second invocation while running is ignored.
@riverpod
final class FeedbackProbeController extends _$FeedbackProbeController {
  bool _running = false;
  int _generation = 0;

  @override
  FeedbackProbeState build() {
    ref.onCancel(() => _generation++);
    return const FeedbackProbeState.idle();
  }

  Future<void> run(FeedbackProbeFixture fixture) async {
    if (_running) return;
    _running = true;
    final generation = ++_generation;
    final stopwatch = Stopwatch()..start();
    state = FeedbackProbeState(phase: FeedbackProbePhase.running, fixture: fixture, elapsed: Duration.zero);

    try {
      await Future<void>.delayed(ref.read(feedbackProbeStartDelayProvider));
      if (!ref.mounted || generation != _generation) return;

      final performance = ref.read(appPerformanceLoggerProvider);
      await performance.trace(AppPerformanceBoundary.scannerFeedback, () async {
        await Future.wait([
          if (fixture.usesAudio)
            performance.trace(
              AppPerformanceBoundary.audioStart,
              () => ref.read(audioFeedbackServiceProvider).play(AudioFeedbackCue.scanAccepted),
            ),
          if (fixture.usesHaptic)
            performance.trace(
              AppPerformanceBoundary.hapticPerform,
              () => ref.read(hapticFeedbackServiceProvider).perform(HapticFeedbackCue.scanAccepted),
            ),
        ]);
      });
      if (!ref.mounted || generation != _generation) return;
      stopwatch.stop();
      state = FeedbackProbeState(phase: FeedbackProbePhase.completed, fixture: fixture, elapsed: stopwatch.elapsed);
    } on Object catch (error) {
      if (!ref.mounted || generation != _generation) return;
      stopwatch.stop();
      state = FeedbackProbeState(
        phase: FeedbackProbePhase.failed,
        fixture: fixture,
        elapsed: stopwatch.elapsed,
        failureType: error.runtimeType.toString(),
      );
    } finally {
      _running = false;
    }
  }
}
