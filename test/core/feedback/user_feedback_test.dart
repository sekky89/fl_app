import 'package:fl_app/domain/feedback/user_feedback.dart';
import 'package:fl_app/infrastructure/feedback/flutter_user_feedback.dart';
import 'package:fl_app/infrastructure/feedback/user_feedback_factory.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Web-compatible no-op feedback implements the complete lifecycle', () async {
    const audio = NoOpAudioFeedbackService();
    const haptic = NoOpHapticFeedbackService();

    await expectLater(audio.initialize(), completes);
    for (final cue in AudioFeedbackCue.values) {
      await expectLater(audio.play(cue), completes);
    }
    for (final cue in HapticFeedbackCue.values) {
      await expectLater(haptic.perform(cue), completes);
    }
    await expectLater(audio.dispose(), completes);
  });

  test('unsupported Web selects no-op adapters without initializing native plugins', () async {
    final services = createUserFeedbackServices(web: true);

    expect(services.audio, isA<NoOpAudioFeedbackService>());
    expect(services.haptic, isA<NoOpHapticFeedbackService>());
    await services.audio.initialize();
    await services.audio.play(AudioFeedbackCue.scanAccepted);
    await services.haptic.perform(HapticFeedbackCue.scanAccepted);
    await services.audio.dispose();
  });

  test('unsupported desktop selects no-op adapters without initializing native plugins', () {
    final services = createUserFeedbackServices(web: false, platform: TargetPlatform.macOS);

    expect(services.audio, isA<NoOpAudioFeedbackService>());
    expect(services.haptic, isA<NoOpHapticFeedbackService>());
  });

  test('native haptic failures remain non-fatal', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (_) async => throw PlatformException(code: 'haptic-unavailable'),
    );
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );

    const haptic = FlutterHapticFeedbackService();
    for (final cue in HapticFeedbackCue.values) {
      await expectLater(haptic.perform(cue), completes);
    }
  });

  test('rate limiter suppresses only the repeated semantic cue inside its interval', () async {
    var now = DateTime.utc(2026, 7, 20);
    final delegate = _RecordingAudioFeedbackService();
    final service = RateLimitedAudioFeedbackService(delegate, now: () => now);

    await service.play(AudioFeedbackCue.scanAccepted);
    await service.play(AudioFeedbackCue.scanAccepted);
    await service.play(AudioFeedbackCue.warning);
    now = now.add(const Duration(milliseconds: 180));
    await service.play(AudioFeedbackCue.scanAccepted);

    expect(delegate.cues, [AudioFeedbackCue.scanAccepted, AudioFeedbackCue.warning, AudioFeedbackCue.scanAccepted]);
  });

  test('audio and haptic decorators apply the same per-cue interval boundary', () async {
    var now = DateTime.utc(2026, 7, 20);
    final audioDelegate = _RecordingAudioFeedbackService();
    final hapticDelegate = _RecordingHapticFeedbackService();
    final audio = RateLimitedAudioFeedbackService(audioDelegate, now: () => now);
    final haptic = RateLimitedHapticFeedbackService(hapticDelegate, now: () => now);

    await audio.play(AudioFeedbackCue.warning);
    await haptic.perform(HapticFeedbackCue.warning);
    await audio.play(AudioFeedbackCue.warning);
    await haptic.perform(HapticFeedbackCue.warning);
    now = now.add(const Duration(milliseconds: 180));
    await audio.play(AudioFeedbackCue.warning);
    await haptic.perform(HapticFeedbackCue.warning);

    expect(audioDelegate.cues, [AudioFeedbackCue.warning, AudioFeedbackCue.warning]);
    expect(hapticDelegate.cues, [HapticFeedbackCue.warning, HapticFeedbackCue.warning]);
  });
}

final class _RecordingAudioFeedbackService implements AudioFeedbackService {
  final cues = <AudioFeedbackCue>[];

  @override
  Future<void> initialize() async {}

  @override
  Future<void> play(AudioFeedbackCue cue) async => cues.add(cue);

  @override
  Future<void> dispose() async {}
}

final class _RecordingHapticFeedbackService implements HapticFeedbackService {
  final cues = <HapticFeedbackCue>[];

  @override
  Future<void> perform(HapticFeedbackCue cue) async => cues.add(cue);
}
