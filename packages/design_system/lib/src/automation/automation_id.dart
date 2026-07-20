/// A stable, locale-independent identifier for accessibility and UI automation.
///
/// Instances can only be obtained from the catalog classes in this file. This
/// prevents feature code from constructing identifiers from business values.
final class AutomationId {
  const AutomationId._(this.value);

  /// The value supplied to `Semantics.identifier`, keys, and automation tools.
  final String value;

  @override
  String toString() => value;
}

/// Identifiers that establish which screen is currently visible.
abstract final class ScreenAutomationIds {
  static const splash = AutomationId._('screen.splash');
  static const login = AutomationId._('screen.login');
  static const menu = AutomationId._('screen.menu');
  static const inventoryList = AutomationId._('screen.inventory.list');
  static const inventoryScan = AutomationId._('screen.inventory.scan');
  static const inventoryEdit = AutomationId._('screen.inventory.edit');
  static const inventoryReview = AutomationId._('screen.inventory.review');
  static const inventorySubmit = AutomationId._('screen.inventory.submit');
  static const validationLab = AutomationId._('screen.validation-lab');
  static const outboxLab = AutomationId._('screen.outbox-lab');
}

/// Identifiers for the login flow.
abstract final class LoginAutomationIds {
  static const form = AutomationId._('login.form');
  static const submit = AutomationId._('login.submit');
  static const loading = AutomationId._('login.loading');
  static const error = AutomationId._('session.configuration_error');
  static const configurationLogout = AutomationId._('session.configuration_error.logout');
}

/// Identifiers for the loaded business menu.
abstract final class MenuAutomationIds {
  static const list = AutomationId._('menu.list');

  /// Shared by menu rows. Dynamic menu or business values belong in the
  /// Semantics label/value, never in the identifier.
  static const option = AutomationId._('menu.option');

  static const loading = AutomationId._('menu.loading');
  static const error = AutomationId._('menu.error');
  static const validationLab = AutomationId._('menu.validation-lab');
  static const outboxLab = AutomationId._('menu.outbox-lab');
  static const logout = AutomationId._('menu.logout');
}

/// Identifiers for observing and controlling the current login session's outbox.
abstract final class OutboxLabAutomationIds {
  static const status = AutomationId._('outbox-lab.status');
  static const pendingCount = AutomationId._('outbox-lab.pending-count');
  static const failedCount = AutomationId._('outbox-lab.failed-count');
  static const synchronizing = AutomationId._('outbox-lab.synchronizing');
  static const failedList = AutomationId._('outbox-lab.failed-list');
  static const failedItem = AutomationId._('outbox-lab.failed-item');
  static const retry = AutomationId._('outbox-lab.retry');
  static const discard = AutomationId._('outbox-lab.discard');
  static const loading = AutomationId._('outbox-lab.loading');
  static const error = AutomationId._('outbox-lab.error');
}

abstract final class ValidationLabAutomationIds {
  static const dataSource = AutomationId._('validation-lab.data-source');
  static const workflowApiBaseUrl = AutomationId._('validation-lab.workflow-api-base-url');
  static const dataProfile = AutomationId._('validation-lab.data-profile');
  static const dataSummary = AutomationId._('validation-lab.data-summary');
  static const sendOutcome = AutomationId._('validation-lab.send-outcome');
  static const pending = AutomationId._('validation-lab.pending');
  static const feedbackFixture = AutomationId._('validation-lab.feedback.fixture');
  static const feedbackRun = AutomationId._('validation-lab.feedback.run');
  static const feedbackStatus = AutomationId._('validation-lab.feedback.status');
  static const apiBaseUrl = AutomationId._('validation-lab.api.base-url');
  static const apiPayload = AutomationId._('validation-lab.api.payload');
  static const apiGzip = AutomationId._('validation-lab.api.gzip');
  static const apiDelay = AutomationId._('validation-lab.api.delay');
  static const apiRun = AutomationId._('validation-lab.api.run');
  static const apiStatus = AutomationId._('validation-lab.api.status');
}

/// Identifiers for the inventory proof-of-concept flow.
abstract final class InventoryAutomationIds {
  static const list = AutomationId._('inventory.list');

  /// Shared by repeated inventory rows. Row identity is observable through
  /// its Semantics label/value instead of an identifier containing item data.
  static const listItem = AutomationId._('inventory.list.item');
  static const flowBack = AutomationId._('inventory.flow.back');

  static const scanOpen = AutomationId._('inventory.scan.open');
  static const scanSheet = AutomationId._('inventory.scan.sheet');
  static const scanViewport = AutomationId._('inventory.scan.viewport');
  static const scanResult = AutomationId._('inventory.scan.result');
  static const scanConfirm = AutomationId._('inventory.scan.confirm');
  static const scanCancel = AutomationId._('inventory.scan.cancel');
  static const scanDismiss = AutomationId._('inventory.scan.dismiss');
  static const scanLoading = AutomationId._('inventory.scan.loading');
  static const scanError = AutomationId._('inventory.scan.error');

  static const editForm = AutomationId._('inventory.edit.form');
  static const editValue = AutomationId._('inventory.edit.value');
  static const editConfirm = AutomationId._('inventory.edit.confirm');
  static const editCancel = AutomationId._('inventory.edit.cancel');
  static const editError = AutomationId._('inventory.edit.error');

  static const reviewContent = AutomationId._('inventory.review.content');
  static const reviewBack = AutomationId._('inventory.review.back');
  static const reviewSubmit = AutomationId._('inventory.review.submit');

  static const submitLoading = AutomationId._('inventory.submit.loading');
  static const submitSuccess = AutomationId._('inventory.submit.success');
  static const submitError = AutomationId._('inventory.submit.error');
}

/// Application-wide feedback identifiers.
abstract final class FeedbackAutomationIds {
  static const loading = AutomationId._('feedback.loading');
  static const error = AutomationId._('feedback.error');
  static const errorRetry = AutomationId._('feedback.error.retry');
  static const dialog = AutomationId._('feedback.dialog');
  static const dialogConfirm = AutomationId._('feedback.dialog.confirm');
  static const dialogCancel = AutomationId._('feedback.dialog.cancel');
}

/// Identifiers for the app-wide blocking overlay host.
abstract final class OverlayAutomationIds {
  static const global = AutomationId._('overlay.global');
  static const primary = AutomationId._('overlay.global.primary');
  static const secondary = AutomationId._('overlay.global.secondary');
}

/// Complete catalog used by validation and tooling.
abstract final class AutomationIds {
  static const all = <AutomationId>[
    ScreenAutomationIds.splash,
    ScreenAutomationIds.login,
    ScreenAutomationIds.menu,
    ScreenAutomationIds.inventoryList,
    ScreenAutomationIds.inventoryScan,
    ScreenAutomationIds.inventoryEdit,
    ScreenAutomationIds.inventoryReview,
    ScreenAutomationIds.inventorySubmit,
    ScreenAutomationIds.validationLab,
    ScreenAutomationIds.outboxLab,
    LoginAutomationIds.form,
    LoginAutomationIds.submit,
    LoginAutomationIds.loading,
    LoginAutomationIds.error,
    LoginAutomationIds.configurationLogout,
    MenuAutomationIds.list,
    MenuAutomationIds.option,
    MenuAutomationIds.loading,
    MenuAutomationIds.error,
    MenuAutomationIds.validationLab,
    MenuAutomationIds.outboxLab,
    MenuAutomationIds.logout,
    OutboxLabAutomationIds.status,
    OutboxLabAutomationIds.pendingCount,
    OutboxLabAutomationIds.failedCount,
    OutboxLabAutomationIds.synchronizing,
    OutboxLabAutomationIds.failedList,
    OutboxLabAutomationIds.failedItem,
    OutboxLabAutomationIds.retry,
    OutboxLabAutomationIds.discard,
    OutboxLabAutomationIds.loading,
    OutboxLabAutomationIds.error,
    ValidationLabAutomationIds.dataSource,
    ValidationLabAutomationIds.workflowApiBaseUrl,
    ValidationLabAutomationIds.dataProfile,
    ValidationLabAutomationIds.dataSummary,
    ValidationLabAutomationIds.sendOutcome,
    ValidationLabAutomationIds.pending,
    ValidationLabAutomationIds.feedbackFixture,
    ValidationLabAutomationIds.feedbackRun,
    ValidationLabAutomationIds.feedbackStatus,
    ValidationLabAutomationIds.apiBaseUrl,
    ValidationLabAutomationIds.apiPayload,
    ValidationLabAutomationIds.apiGzip,
    ValidationLabAutomationIds.apiDelay,
    ValidationLabAutomationIds.apiRun,
    ValidationLabAutomationIds.apiStatus,
    InventoryAutomationIds.list,
    InventoryAutomationIds.listItem,
    InventoryAutomationIds.flowBack,
    InventoryAutomationIds.scanOpen,
    InventoryAutomationIds.scanSheet,
    InventoryAutomationIds.scanViewport,
    InventoryAutomationIds.scanResult,
    InventoryAutomationIds.scanConfirm,
    InventoryAutomationIds.scanCancel,
    InventoryAutomationIds.scanDismiss,
    InventoryAutomationIds.scanLoading,
    InventoryAutomationIds.scanError,
    InventoryAutomationIds.editForm,
    InventoryAutomationIds.editValue,
    InventoryAutomationIds.editConfirm,
    InventoryAutomationIds.editCancel,
    InventoryAutomationIds.editError,
    InventoryAutomationIds.reviewContent,
    InventoryAutomationIds.reviewBack,
    InventoryAutomationIds.reviewSubmit,
    InventoryAutomationIds.submitLoading,
    InventoryAutomationIds.submitSuccess,
    InventoryAutomationIds.submitError,
    FeedbackAutomationIds.loading,
    FeedbackAutomationIds.error,
    FeedbackAutomationIds.errorRetry,
    FeedbackAutomationIds.dialog,
    FeedbackAutomationIds.dialogConfirm,
    FeedbackAutomationIds.dialogCancel,
    OverlayAutomationIds.global,
    OverlayAutomationIds.primary,
    OverlayAutomationIds.secondary,
  ];
}
