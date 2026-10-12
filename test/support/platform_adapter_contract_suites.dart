import 'package:fl_app/domain/feedback/user_feedback.dart';
import 'package:flutter_test/flutter_test.dart';

typedef HapticFeedbackContractFactory = HapticFeedbackService Function();

void hapticFeedbackContract(String adapterName, HapticFeedbackContractFactory create) {
  group('$adapterName HapticFeedbackService contract', () {
    test('accepts every semantic cue without leaking platform values', () async {
      final service = create();

      for (final cue in HapticFeedbackCue.values) {
        await service.perform(cue);
      }
    });
  });
}
