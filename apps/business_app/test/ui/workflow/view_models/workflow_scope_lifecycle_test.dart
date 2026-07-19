import 'package:fl_app/ui/workflow/view_models/business_flow_view_model.dart';
import 'package:fl_app/ui/workflow/view_models/workflow_page_view_model.dart';
import 'package:fl_app/ui/workflow/view_models/workflow_scope_ids.dart';
import 'package:fl_app/ui/workflow/view_models/workflow_scope_lifecycle.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed scope IDs have stable value equality and isolate page IDs by flow', () {
    const firstFlow = FlowInstanceId('flow-1');
    const sameFlow = FlowInstanceId('flow-1');
    const otherFlow = FlowInstanceId('flow-2');

    expect(firstFlow, sameFlow);
    expect(firstFlow.hashCode, sameFlow.hashCode);
    expect(
      const PageInstanceId(flowInstanceId: firstFlow, value: 'page-1'),
      const PageInstanceId(flowInstanceId: sameFlow, value: 'page-1'),
    );
    expect(
      const PageInstanceId(flowInstanceId: firstFlow, value: 'page-1'),
      isNot(const PageInstanceId(flowInstanceId: otherFlow, value: 'page-1')),
    );
  });

  test('popping a child page disposes only that page while its flow host remains', () async {
    final lifecycle = _RecordingLifecycleObserver();
    final container = ProviderContainer(
      overrides: [workflowScopeLifecycleObserverProvider.overrideWithValue(lifecycle)],
    );
    addTearDown(container.dispose);

    const flowId = FlowInstanceId('receiving-1');
    const childPageId = PageInstanceId(flowInstanceId: flowId, value: 'step-2');
    final flowHost = container.listen(businessFlowViewModelProvider(flowId), (_, _) {});
    final childPage = container.listen(workflowPageViewModelProvider(childPageId), (_, _) {});

    container.read(businessFlowViewModelProvider(flowId).notifier).selectItem('item-1');
    container.read(workflowPageViewModelProvider(childPageId).notifier).setSelected('detail-1', selected: true);
    childPage.close();
    await container.pump();

    expect(lifecycle.disposals, [isA<PageScopeDisposed>()]);
    expect((lifecycle.disposals.single as PageScopeDisposed).pageInstanceId, childPageId);
    expect(flowHost.read().selectedItemId, 'item-1');

    flowHost.close();
    await container.pump();

    expect(lifecycle.disposals.whereType<FlowScopeDisposed>().single.flowInstanceId, flowId);
  });

  test('page family instances do not share mutable state', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    const flowId = FlowInstanceId('receiving-1');
    const firstPage = PageInstanceId(flowInstanceId: flowId, value: 'step-1');
    const secondPage = PageInstanceId(flowInstanceId: flowId, value: 'step-2');
    final firstListener = container.listen(workflowPageViewModelProvider(firstPage), (_, _) {});
    final secondListener = container.listen(workflowPageViewModelProvider(secondPage), (_, _) {});
    addTearDown(firstListener.close);
    addTearDown(secondListener.close);

    container.read(workflowPageViewModelProvider(firstPage).notifier).setSelected('item-1', selected: true);

    expect(firstListener.read().selectedItemIds, {'item-1'});
    expect(secondListener.read().selectedItemIds, isEmpty);
    expect(() => firstListener.read().selectedItemIds.add('item-2'), throwsUnsupportedError);
  });
}

final class _RecordingLifecycleObserver implements WorkflowScopeLifecycleObserver {
  final disposals = <WorkflowScopeDisposal>[];

  @override
  void didDispose(WorkflowScopeDisposal disposal) {
    disposals.add(disposal);
  }
}
