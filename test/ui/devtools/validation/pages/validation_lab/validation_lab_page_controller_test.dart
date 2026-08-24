import 'package:fl_app/app/devtools/validation/validation_probe_config_controller.dart';
import 'package:fl_app/domain/validation/validation_scenario.dart';
import 'package:fl_app/ui/devtools/validation/pages/validation_lab/validation_lab_page_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('disposes page state without discarding App-scoped probe configuration', () async {
    final container = ProviderContainer.test();
    final subscription = container.listen(validationLabPageControllerProvider, (_, _) {});

    container.read(validationLabPageControllerProvider.notifier)
      ..selectDataProfile(InventoryDataProfile.medium)
      ..selectFeedbackProbeFixture(FeedbackProbeFixture.audioOnly)
      ..activatePending();

    expect(container.read(validationLabPageControllerProvider).feedbackProbeFixture, FeedbackProbeFixture.audioOnly);
    expect(container.read(validationProbeConfigControllerProvider).activeDataProfile, InventoryDataProfile.medium);

    subscription.close();
    await container.pump();

    expect(container.exists(validationLabPageControllerProvider), isFalse);
    expect(container.exists(validationProbeConfigControllerProvider), isTrue);
    expect(container.read(validationProbeConfigControllerProvider).activeDataProfile, InventoryDataProfile.medium);
  });
}
