import 'dart:async';

import 'package:fl_app/app/composition/feedback/user_feedback_providers.dart';
import 'package:fl_app/ui/devtools/validation/pages/validation_lab/validation_lab_page_controller.dart';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/data/feedback/flutter_user_feedback.dart';
import 'package:fl_app/data/logging/app_logging.dart';
import 'package:fl_app/ui/devtools/validation/pages/validation_lab/feedback_probe_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:image_recognition/image_recognition.dart';
import 'package:talker/talker.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('emits native scanner feedback Timeline boundaries for profiling', (tester) async {
    if (kIsWeb) return;

    final audio = SoLoudAudioFeedbackService();
    const haptic = FlutterHapticFeedbackService();
    await audio.initialize();
    addTearDown(audio.dispose);
    final container = ProviderContainer.test(
      overrides: [
        audioFeedbackServiceProvider.overrideWithValue(audio),
        hapticFeedbackServiceProvider.overrideWithValue(haptic),
        appPerformanceLoggerProvider.overrideWithValue(TalkerPerformanceLogger(Talker())),
      ],
    );
    addTearDown(container.dispose);
    final subscription = container.listen(feedbackProbeControllerProvider, (_, _) {});
    addTearDown(subscription.close);

    final scanner = FixtureImageRecognitionSession();
    await scanner.start();
    addTearDown(scanner.dispose);
    final feedbackCompleted = Completer<void>();
    final resultSubscription = scanner.results.listen((_) async {
      await container.read(feedbackProbeControllerProvider.notifier).run(FeedbackProbeFixture.audioAndHaptic);
      feedbackCompleted.complete();
    });
    addTearDown(resultSubscription.cancel);

    final emitted = scanner.emitResult(
      RecognitionResult(
        id: 'profile-scan',
        capturedAt: DateTime.now().toUtc(),
        values: const [RecognitionValue(kind: RecognitionValueKind.machineReadableCode, text: 'profile-product')],
      ),
      runToken: scanner.activeRunToken!,
    );
    expect(emitted, isTrue);
    await feedbackCompleted.future;

    final result = container.read(feedbackProbeControllerProvider);
    expect(result.fixture, FeedbackProbeFixture.audioAndHaptic);
    expect(result.phase, FeedbackProbePhase.completed, reason: result.observableValue);
  });
}
