import 'package:fl_app/core/feedback/user_feedback.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final audioFeedbackServiceProvider = Provider<AudioFeedbackService>((ref) => const NoOpAudioFeedbackService());

final hapticFeedbackServiceProvider = Provider<HapticFeedbackService>((ref) => const NoOpHapticFeedbackService());
