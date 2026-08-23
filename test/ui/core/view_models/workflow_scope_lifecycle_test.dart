import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/routing/scopes/workflow_scope_lifecycle.dart';
import 'package:fl_app/ui/core/view_models/workflow_page_view_model.dart';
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

  test('page family instances dispose independently', () async {
    final lifecycle = _RecordingLifecycleObserver();
    final container = ProviderContainer(
      overrides: [workflowScopeLifecycleObserverProvider.overrideWithValue(lifecycle)],
    );
    addTearDown(container.dispose);
    const flowId = FlowInstanceId('receiving-1');
    const firstPage = PageInstanceId(flowInstanceId: flowId, value: 'step-1');
    const secondPage = PageInstanceId(flowInstanceId: flowId, value: 'step-2');
    final firstListener = container.listen(workflowPageViewModelProvider(firstPage), (_, _) {});
    final secondListener = container.listen(workflowPageViewModelProvider(secondPage), (_, _) {});
    firstListener.close();
    await container.pump();

    expect(lifecycle.disposals, [isA<PageScopeDisposed>()]);
    expect((lifecycle.disposals.single as PageScopeDisposed).pageInstanceId, firstPage);

    secondListener.close();
    await container.pump();

    expect(lifecycle.disposals, hasLength(2));
    expect((lifecycle.disposals.last as PageScopeDisposed).pageInstanceId, secondPage);
  });
}

final class _RecordingLifecycleObserver implements WorkflowScopeLifecycleObserver {
  final disposals = <WorkflowScopeDisposal>[];

  @override
  void didDispose(WorkflowScopeDisposal disposal) {
    disposals.add(disposal);
  }
}
