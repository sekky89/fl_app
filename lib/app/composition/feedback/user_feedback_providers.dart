import 'package:fl_app/domain/feedback/user_feedback.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_feedback_providers.g.dart';

/// Provides app-owned audio feedback, overridden by bootstrap with a platform service.
@Riverpod(keepAlive: true)
AudioFeedbackService audioFeedbackService(Ref ref) => const NoOpAudioFeedbackService();

/// Provides haptic feedback with a safe no-op default for development hosts.
@Riverpod(keepAlive: true)
HapticFeedbackService hapticFeedbackService(Ref ref) => const NoOpHapticFeedbackService();
