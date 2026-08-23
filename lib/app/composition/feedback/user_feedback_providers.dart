import 'package:fl_app/domain/feedback/user_feedback.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_feedback_providers.g.dart';

@Riverpod(keepAlive: true)
AudioFeedbackService audioFeedbackService(Ref ref) => const NoOpAudioFeedbackService();

@Riverpod(keepAlive: true)
HapticFeedbackService hapticFeedbackService(Ref ref) => const NoOpHapticFeedbackService();
