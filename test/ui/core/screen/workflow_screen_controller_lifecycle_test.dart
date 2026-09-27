import 'package:fl_app/ui/core/screen/workflow_screen_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('screen family instances dispose independently', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    const firstScreen = WorkflowScreen.shelves;
    const secondScreen = WorkflowScreen.counting;
    final firstProvider = workflowScreenControllerProvider(firstScreen);
    final secondProvider = workflowScreenControllerProvider(secondScreen);
    final firstListener = container.listen(firstProvider, (_, _) {});
    final secondListener = container.listen(secondProvider, (_, _) {});
    expect(container.exists(firstProvider), isTrue);
    expect(container.exists(secondProvider), isTrue);

    firstListener.close();
    await container.pump();
    expect(container.exists(firstProvider), isFalse);
    expect(container.exists(secondProvider), isTrue);

    secondListener.close();
    await container.pump();
    expect(container.exists(secondProvider), isFalse);
  });
}
