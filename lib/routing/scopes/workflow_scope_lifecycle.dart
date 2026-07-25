import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'workflow_scope_lifecycle.g.dart';

sealed class WorkflowScopeDisposal {
  const WorkflowScopeDisposal();
}

final class FlowScopeDisposed extends WorkflowScopeDisposal {
  const FlowScopeDisposed(this.flowInstanceId);
  final FlowInstanceId flowInstanceId;
}

final class PageScopeDisposed extends WorkflowScopeDisposal {
  const PageScopeDisposed(this.pageInstanceId);
  final PageInstanceId pageInstanceId;
}

abstract interface class WorkflowScopeLifecycleObserver {
  void didDispose(WorkflowScopeDisposal disposal);
}

final class NoopWorkflowScopeLifecycleObserver implements WorkflowScopeLifecycleObserver {
  const NoopWorkflowScopeLifecycleObserver();
  @override
  void didDispose(WorkflowScopeDisposal disposal) {}
}

@Riverpod(keepAlive: true)
WorkflowScopeLifecycleObserver workflowScopeLifecycleObserver(Ref ref) => const NoopWorkflowScopeLifecycleObserver();
