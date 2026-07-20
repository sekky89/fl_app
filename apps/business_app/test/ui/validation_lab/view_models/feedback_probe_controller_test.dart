import 'dart:async';

import 'package:fl_app/app/providers/user_feedback_providers.dart';
import 'package:fl_app/ui/validation_lab/view_models/validation_lab_view_model.dart';
import 'package:fl_app/app/feedback/user_feedback.dart';
import 'package:fl_app/app/logging/app_logging.dart';
import 'package:fl_app/ui/validation_lab/view_models/feedback_probe_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('executes all four deterministic fixture combinations', () async {
    for (final fixture in FeedbackProbeFixture.values) {
      final audio = _RecordingAudio();
      final haptic = _RecordingHaptic();
      final performance = _RecordingPerformanceLogger();
      final container = ProviderContainer.test(
        overrides: [
          audioFeedbackServiceProvider.overrideWithValue(audio),
          hapticFeedbackServiceProvider.overrideWithValue(haptic),
          appPerformanceLoggerProvider.overrideWithValue(performance),
          feedbackProbeStartDelayProvider.overrideWithValue(Duration.zero),
        ],
      );
      final subscription = container.listen(feedbackProbeControllerProvider, (_, _) {});
      addTearDown(subscription.close);

      await container.read(feedbackProbeControllerProvider.notifier).run(fixture);

      final state = container.read(feedbackProbeControllerProvider);
      expect(state.phase, FeedbackProbePhase.completed);
      expect(state.fixture, fixture);
      expect(audio.calls, fixture.usesAudio ? 1 : 0);
      expect(haptic.calls, fixture.usesHaptic ? 1 : 0);
      expect(performance.operations, [
        'scanner.feedback',
        if (fixture.usesAudio) 'audio.start',
        if (fixture.usesHaptic) 'haptic.perform',
      ]);
    }
  });

  test('suppresses a duplicate invocation while the first probe is running', () async {
    final audio = _BlockingAudio();
    final container = ProviderContainer.test(
      overrides: [
        audioFeedbackServiceProvider.overrideWithValue(audio),
        feedbackProbeStartDelayProvider.overrideWithValue(Duration.zero),
      ],
    );
    final subscription = container.listen(feedbackProbeControllerProvider, (_, _) {});
    addTearDown(subscription.close);

    final controller = container.read(feedbackProbeControllerProvider.notifier);
    final first = controller.run(FeedbackProbeFixture.audioOnly);
    await Future<void>.delayed(Duration.zero);
    final duplicate = controller.run(FeedbackProbeFixture.audioOnly);
    await Future<void>.delayed(Duration.zero);

    expect(audio.calls, 1);
    audio.complete();
    await Future.wait([first, duplicate]);
    expect(audio.calls, 1);
    expect(container.read(feedbackProbeControllerProvider).phase, FeedbackProbePhase.completed);
  });

  test('does not invoke platform feedback after the page scope is disposed', () async {
    final audio = _RecordingAudio();
    final haptic = _RecordingHaptic();
    final container = ProviderContainer.test(
      overrides: [
        audioFeedbackServiceProvider.overrideWithValue(audio),
        hapticFeedbackServiceProvider.overrideWithValue(haptic),
        feedbackProbeStartDelayProvider.overrideWithValue(const Duration(milliseconds: 10)),
      ],
    );
    final subscription = container.listen(feedbackProbeControllerProvider, (_, _) {});
    final pending = container.read(feedbackProbeControllerProvider.notifier).run(FeedbackProbeFixture.audioAndHaptic);

    subscription.close();
    await container.pump();
    await pending;

    expect(audio.calls, 0);
    expect(haptic.calls, 0);
  });

  test('exposes a typed failure state and elapsed time', () async {
    final container = ProviderContainer.test(
      overrides: [
        audioFeedbackServiceProvider.overrideWithValue(_FailingAudio()),
        feedbackProbeStartDelayProvider.overrideWithValue(Duration.zero),
      ],
    );
    final subscription = container.listen(feedbackProbeControllerProvider, (_, _) {});
    addTearDown(subscription.close);

    await container.read(feedbackProbeControllerProvider.notifier).run(FeedbackProbeFixture.audioOnly);

    final state = container.read(feedbackProbeControllerProvider);
    expect(state.phase, FeedbackProbePhase.failed);
    expect(state.failureType, 'StateError');
    expect(state.observableValue, contains('elapsedMs='));
  });
}

final class _RecordingAudio implements AudioFeedbackService {
  int calls = 0;

  @override
  Future<void> dispose() async {}

  @override
  Future<void> initialize() async {}

  @override
  Future<void> play(AudioFeedbackCue cue) async => calls++;
}

final class _BlockingAudio implements AudioFeedbackService {
  int calls = 0;
  final _completer = Completer<void>();

  void complete() => _completer.complete();

  @override
  Future<void> dispose() async {}

  @override
  Future<void> initialize() async {}

  @override
  Future<void> play(AudioFeedbackCue cue) {
    calls++;
    return _completer.future;
  }
}

final class _FailingAudio implements AudioFeedbackService {
  @override
  Future<void> dispose() async {}

  @override
  Future<void> initialize() async {}

  @override
  Future<void> play(AudioFeedbackCue cue) => throw StateError('fixture failure');
}

final class _RecordingHaptic implements HapticFeedbackService {
  int calls = 0;

  @override
  Future<void> perform(HapticFeedbackCue cue) async => calls++;
}

final class _RecordingPerformanceLogger implements AppPerformanceLogger {
  final operations = <String>[];

  @override
  Future<T> trace<T>(String operation, Future<T> Function() action) {
    operations.add(operation);
    return action();
  }

  @override
  T traceSync<T>(String operation, T Function() action) {
    operations.add(operation);
    return action();
  }
}
