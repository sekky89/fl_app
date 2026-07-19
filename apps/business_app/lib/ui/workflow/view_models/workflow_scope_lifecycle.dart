import 'package:fl_app/ui/workflow/view_models/workflow_scope_ids.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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

/// Diagnostics boundary used to observe and test scope teardown.
///
/// Production does not retain disposal events. Tests and debug diagnostics can
/// override this provider without changing ViewModel ownership.
final workflowScopeLifecycleObserverProvider = Provider<WorkflowScopeLifecycleObserver>(
  (ref) => const NoopWorkflowScopeLifecycleObserver(),
);
