import 'package:fl_app/domain/feedback/user_feedback.dart';

import 'support/platform_adapter_contract_suites.dart';

void main() {
  hapticFeedbackContract('native fake', _RecordingHapticFeedbackService.new);
  hapticFeedbackContract('Web no-op', () => const NoOpHapticFeedbackService());
}

final class _RecordingHapticFeedbackService implements HapticFeedbackService {
  final performed = <HapticFeedbackCue>[];

  @override
  Future<void> perform(HapticFeedbackCue cue) async => performed.add(cue);
}
