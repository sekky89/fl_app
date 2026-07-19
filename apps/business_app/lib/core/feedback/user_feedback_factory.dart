import 'package:fl_app/core/feedback/flutter_user_feedback.dart';
import 'package:fl_app/core/feedback/user_feedback.dart';
import 'package:flutter/foundation.dart';

typedef UserFeedbackServices = ({AudioFeedbackService audio, HapticFeedbackService haptic});

/// Creates the shell-owned feedback services while keeping Web an explicitly
/// unsupported no-op target. [web] is injectable so the platform choice is a
/// unit-testable contract rather than an implicit branch in `main`.
UserFeedbackServices createUserFeedbackServices({bool web = kIsWeb}) {
  if (web) {
    return (audio: const NoOpAudioFeedbackService(), haptic: const NoOpHapticFeedbackService());
  }
  return (
    audio: RateLimitedAudioFeedbackService(SoLoudAudioFeedbackService()),
    haptic: RateLimitedHapticFeedbackService(const FlutterHapticFeedbackService()),
  );
}
