import 'dart:async';

import 'package:fl_app/app/providers/user_feedback_providers.dart';
import 'package:fl_app/app/providers/validation_lab_providers.dart';
import 'package:fl_app/core/feedback/user_feedback.dart';
import 'package:fl_app/core/logging/app_logging.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

extension FeedbackProbeFixtureCapabilities on FeedbackProbeFixture {
  bool get usesAudio => this == FeedbackProbeFixture.audioOnly || this == FeedbackProbeFixture.audioAndHaptic;

  bool get usesHaptic => this == FeedbackProbeFixture.hapticOnly || this == FeedbackProbeFixture.audioAndHaptic;
}

enum FeedbackProbePhase { idle, running, completed, failed }

final class FeedbackProbeState {
  const FeedbackProbeState({required this.phase, required this.fixture, required this.elapsed, this.failureType});

  const FeedbackProbeState.idle()
    : phase = FeedbackProbePhase.idle,
      fixture = FeedbackProbeFixture.audioAndHaptic,
      elapsed = Duration.zero,
      failureType = null;

  final FeedbackProbePhase phase;
  final FeedbackProbeFixture fixture;
  final Duration elapsed;
  final String? failureType;

  String get observableValue {
    final elapsedMilliseconds = elapsed.inMicroseconds / Duration.microsecondsPerMillisecond;
    final failure = failureType == null ? '' : ';failure=$failureType';
    return 'phase=${phase.name};fixture=${fixture.name};elapsedMs=${elapsedMilliseconds.toStringAsFixed(3)}$failure';
  }
}

/// Small delay keeps the running state observable and gives page disposal a
/// deterministic cancellation point before any native feedback is invoked.
final feedbackProbeStartDelayProvider = Provider<Duration>((ref) => const Duration(milliseconds: 32));

final feedbackProbeControllerProvider = NotifierProvider.autoDispose<FeedbackProbeController, FeedbackProbeState>(
  FeedbackProbeController.new,
);

/// Page-scoped probe. Disposing the Validation Lab invalidates pending work,
/// and a second invocation while running is ignored.
final class FeedbackProbeController extends Notifier<FeedbackProbeState> {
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
      await performance.trace('scanner.feedback', () async {
        await Future.wait([
          if (fixture.usesAudio)
            performance.trace(
              'audio.start',
              () => ref.read(audioFeedbackServiceProvider).play(AudioFeedbackCue.scanAccepted),
            ),
          if (fixture.usesHaptic)
            performance.trace(
              'haptic.perform',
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
