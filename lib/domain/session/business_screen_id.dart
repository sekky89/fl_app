/// Stable wire IDs in loaded route configuration. Keep these const so fixtures
/// can declare the same contract without constructing runtime route objects.
abstract final class BusinessScreenIds {
  /// Wire identifier for the first workflow screen.
  static const workflowStep1 = 'workflow_step1';

  /// Wire identifier for the second workflow screen.
  static const workflowStep2 = 'workflow_step2';

  /// Wire identifier for the inventory confirmation screen.
  static const inventoryReview = 'inventory_review';
}

/// Implemented screens, also the key for their singleton navigation state.
enum WorkflowScreen {
  /// Shelf selection screen at the inventory flow root.
  shelves(BusinessScreenIds.workflowStep1),

  /// Product counting screen within the inventory flow.
  counting(BusinessScreenIds.workflowStep2),

  /// Confirmation screen for the current inventory counts.
  review(BusinessScreenIds.inventoryReview);

  const WorkflowScreen(this.screenId);

  /// Stable configuration identifier for this implemented screen.
  final String screenId;
}
