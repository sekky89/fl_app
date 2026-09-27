import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/ui/core/screen/workflow_screen_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed scope IDs have stable value equality and isolate screen IDs by flow', () {
    const firstFlow = FlowInstanceId('flow-1');
    const sameFlow = FlowInstanceId('flow-1');
    const otherFlow = FlowInstanceId('flow-2');
    expect(firstFlow, sameFlow);
    expect(firstFlow.hashCode, sameFlow.hashCode);
    expect(
      const ScreenInstanceId(flowInstanceId: firstFlow, value: 'screen-1'),
      const ScreenInstanceId(flowInstanceId: sameFlow, value: 'screen-1'),
    );
    expect(
      const ScreenInstanceId(flowInstanceId: firstFlow, value: 'screen-1'),
      isNot(const ScreenInstanceId(flowInstanceId: otherFlow, value: 'screen-1')),
    );
  });

  test('screen family instances dispose independently', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    const flowId = FlowInstanceId('receiving-1');
    const firstScreen = ScreenInstanceId(flowInstanceId: flowId, value: 'step-1');
    const secondScreen = ScreenInstanceId(flowInstanceId: flowId, value: 'step-2');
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
