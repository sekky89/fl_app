import 'package:fl_app/domain/feedback/user_feedback.dart';
import 'package:fl_app/infrastructure/feedback/flutter_user_feedback.dart';
import 'package:flutter/foundation.dart';

/// Audio and haptic boundaries composed for the application shell.
typedef UserFeedbackServices = ({AudioFeedbackService audio, HapticFeedbackService haptic});

/// Creates native feedback only on the supported mobile targets.
///
/// [web] and [platform] are injectable so the platform choice remains a
/// unit-testable composition contract.
UserFeedbackServices createUserFeedbackServices({bool web = kIsWeb, TargetPlatform? platform}) {
  final targetPlatform = platform ?? defaultTargetPlatform;
  if (web || (targetPlatform != TargetPlatform.android && targetPlatform != TargetPlatform.iOS)) {
    return (audio: const NoOpAudioFeedbackService(), haptic: const NoOpHapticFeedbackService());
  }
  return (
    audio: RateLimitedAudioFeedbackService(SoLoudAudioFeedbackService()),
    haptic: RateLimitedHapticFeedbackService(const FlutterHapticFeedbackService()),
  );
}
