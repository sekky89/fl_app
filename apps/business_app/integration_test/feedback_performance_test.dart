import 'package:fl_app/app/providers/user_feedback_providers.dart';
import 'package:fl_app/ui/validation_lab/view_models/validation_lab_view_model.dart';
import 'package:fl_app/app/feedback/flutter_user_feedback.dart';
import 'package:fl_app/app/logging/app_logging.dart';
import 'package:fl_app/ui/validation_lab/view_models/feedback_probe_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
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

    for (final fixture in FeedbackProbeFixture.values) {
      await container.read(feedbackProbeControllerProvider.notifier).run(fixture);
      final result = container.read(feedbackProbeControllerProvider);
      expect(result.phase, FeedbackProbePhase.completed, reason: result.observableValue);
    }
  });
}
