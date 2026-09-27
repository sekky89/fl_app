import 'package:fl_app/domain/feedback/user_feedback.dart';
import 'package:fl_app/infrastructure/inventory/fake_inventory_repository.dart';
import 'package:image_recognition/image_recognition.dart';

import 'support/platform_adapter_contract_suites.dart';

void main() {
  // The inventory and recognition fixtures intentionally implement both the
  // native fake and Web stub roles. Register both roles here so a future
  // platform-specific adapter must continue to satisfy the same contract.
  inventoryRepositoryContract('native fixture', () => FakeInventoryRepository(delay: Duration.zero));
  inventoryRepositoryContract('Web stub', () => FakeInventoryRepository(delay: Duration.zero));

  imageRecognitionSessionContract('native fixture', FixtureImageRecognitionSession.new);
  imageRecognitionSessionContract('Web stub', FixtureImageRecognitionSession.new);

  hapticFeedbackContract('native fake', _RecordingHapticFeedbackService.new);
  hapticFeedbackContract('Web no-op', () => const NoOpHapticFeedbackService());
}

final class _RecordingHapticFeedbackService implements HapticFeedbackService {
  final performed = <HapticFeedbackCue>[];

  @override
  Future<void> perform(HapticFeedbackCue cue) async => performed.add(cue);
}
