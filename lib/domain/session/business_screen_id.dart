/// Stable wire IDs in loaded route configuration. Keep these const so fixtures
/// can declare the same contract without constructing runtime route objects.
abstract final class BusinessScreenIds {
  static const workflowStep1 = 'workflow_step1';
  static const workflowStep2 = 'workflow_step2';
  static const inventoryReview = 'inventory_review';
}

/// Implemented screens, also the key for their singleton navigation state.
enum WorkflowScreen {
  shelves(BusinessScreenIds.workflowStep1),
  counting(BusinessScreenIds.workflowStep2),
  review(BusinessScreenIds.inventoryReview);

  const WorkflowScreen(this.screenId);
  final String screenId;
}
