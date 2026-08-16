import 'package:design_system/design_system.dart' as ds;

/// Identifiers that establish which screen is currently visible.
abstract final class ScreenAutomationIds {
  static const splash = ds.AutomationId('screen.splash');
  static const login = ds.AutomationId('screen.login');
  static const menu = ds.AutomationId('screen.menu');
  static const inventoryList = ds.AutomationId('screen.inventory.list');
  static const inventoryScan = ds.AutomationId('screen.inventory.scan');
  static const inventoryEdit = ds.AutomationId('screen.inventory.edit');
  static const inventoryReview = ds.AutomationId('screen.inventory.review');
  static const inventorySubmit = ds.AutomationId('screen.inventory.submit');
  static const validationLab = ds.AutomationId('screen.validation-lab');
  static const outboxLab = ds.AutomationId('screen.outbox-lab');
  static const outboxStorageRecovery = ds.AutomationId('screen.outbox-storage-recovery');
  static const largeListLab = ds.AutomationId('screen.large-list-lab');
}

abstract final class LoginAutomationIds {
  static const form = ds.AutomationId('login.form');
  static const submit = ds.AutomationId('login.submit');
  static const loading = ds.AutomationId('login.loading');
  static const sessionLoading = ds.AutomationId('session.loading');
  static const error = ds.AutomationId('session.configuration_error');
  static const configurationLogout = ds.AutomationId('session.configuration_error.logout');
}

abstract final class SplashAutomationIds {
  static const status = ds.AutomationId('splash.status');
  static const loading = ds.AutomationId('splash.loading');
  static const error = ds.AutomationId('splash.error');
  static const retry = ds.AutomationId('splash.retry');
  static const signOut = ds.AutomationId('splash.sign-out');
}

abstract final class MenuAutomationIds {
  static const list = ds.AutomationId('menu.list');
  static const option = ds.AutomationId('menu.option');
  static const loading = ds.AutomationId('menu.loading');
  static const error = ds.AutomationId('menu.error');
  static const validationLab = ds.AutomationId('menu.validation-lab');
  static const outboxLab = ds.AutomationId('menu.outbox-lab');
  static const largeListLab = ds.AutomationId('menu.large-list-lab');
  static const logout = ds.AutomationId('menu.logout');
}

abstract final class OutboxLabAutomationIds {
  static const status = ds.AutomationId('outbox-lab.status');
  static const pendingCount = ds.AutomationId('outbox-lab.pending-count');
  static const failedCount = ds.AutomationId('outbox-lab.failed-count');
  static const synchronizing = ds.AutomationId('outbox-lab.synchronizing');
  static const failedList = ds.AutomationId('outbox-lab.failed-list');
  static const failedItem = ds.AutomationId('outbox-lab.failed-item');
  static const retry = ds.AutomationId('outbox-lab.retry');
  static const discard = ds.AutomationId('outbox-lab.discard');
  static const loading = ds.AutomationId('outbox-lab.loading');
  static const error = ds.AutomationId('outbox-lab.error');
}

abstract final class OutboxStorageRecoveryAutomationIds {
  static const status = ds.AutomationId('outbox-storage-recovery.status');
  static const error = ds.AutomationId('outbox-storage-recovery.error');
  static const loading = ds.AutomationId('outbox-storage-recovery.loading');
  static const retry = ds.AutomationId('outbox-storage-recovery.retry');
  static const reset = ds.AutomationId('outbox-storage-recovery.reset');
  static const resetDialog = ds.AutomationId('outbox-storage-recovery.reset-dialog');
  static const resetConfirm = ds.AutomationId('outbox-storage-recovery.reset-confirm');
  static const resetCancel = ds.AutomationId('outbox-storage-recovery.reset-cancel');
}

abstract final class ValidationLabAutomationIds {
  static const dataSource = ds.AutomationId('validation-lab.data-source');
  static const workflowApiBaseUrl = ds.AutomationId('validation-lab.workflow-api-base-url');
  static const dataProfile = ds.AutomationId('validation-lab.data-profile');
  static const dataSummary = ds.AutomationId('validation-lab.data-summary');
  static const sendOutcome = ds.AutomationId('validation-lab.send-outcome');
  static const pending = ds.AutomationId('validation-lab.pending');
  static const feedbackFixture = ds.AutomationId('validation-lab.feedback.fixture');
  static const feedbackRun = ds.AutomationId('validation-lab.feedback.run');
  static const feedbackStatus = ds.AutomationId('validation-lab.feedback.status');
  static const apiBaseUrl = ds.AutomationId('validation-lab.api.base-url');
  static const apiPayload = ds.AutomationId('validation-lab.api.payload');
  static const apiGzip = ds.AutomationId('validation-lab.api.gzip');
  static const apiDelay = ds.AutomationId('validation-lab.api.delay');
  static const apiRun = ds.AutomationId('validation-lab.api.run');
  static const apiStatus = ds.AutomationId('validation-lab.api.status');
}

abstract final class LargeListLabAutomationIds {
  static const status = ds.AutomationId('large-list-lab.status');
  static const recordCount = ds.AutomationId('large-list-lab.record-count');
  static const endReached = ds.AutomationId('large-list-lab.end-reached');
  static const load = ds.AutomationId('large-list-lab.load');
  static const loading = ds.AutomationId('large-list-lab.loading');
  static const jumpToEnd = ds.AutomationId('large-list-lab.jump-to-end');
  static const row = ds.AutomationId('large-list-lab.row');
}

abstract final class InventoryAutomationIds {
  static const list = ds.AutomationId('inventory.list');
  static const listItem = ds.AutomationId('inventory.list.item');
  static const flowBack = ds.AutomationId('inventory.flow.back');
  static const scanOpen = ds.AutomationId('inventory.scan.open');
  static const scanSheet = ds.AutomationId('inventory.scan.sheet');
  static const scanViewport = ds.AutomationId('inventory.scan.viewport');
  static const scanResult = ds.AutomationId('inventory.scan.result');
  static const scanConfirm = ds.AutomationId('inventory.scan.confirm');
  static const scanCancel = ds.AutomationId('inventory.scan.cancel');
  static const scanDismiss = ds.AutomationId('inventory.scan.dismiss');
  static const scanLoading = ds.AutomationId('inventory.scan.loading');
  static const scanError = ds.AutomationId('inventory.scan.error');
  static const editForm = ds.AutomationId('inventory.edit.form');
  static const editValue = ds.AutomationId('inventory.edit.value');
  static const editConfirm = ds.AutomationId('inventory.edit.confirm');
  static const editCancel = ds.AutomationId('inventory.edit.cancel');
  static const editError = ds.AutomationId('inventory.edit.error');
  static const reviewContent = ds.AutomationId('inventory.review.content');
  static const reviewBack = ds.AutomationId('inventory.review.back');
  static const reviewSubmit = ds.AutomationId('inventory.review.submit');
  static const submitLoading = ds.AutomationId('inventory.submit.loading');
  static const submitSuccess = ds.AutomationId('inventory.submit.success');
  static const submitError = ds.AutomationId('inventory.submit.error');
  static const submitFinish = ds.AutomationId('inventory.submit.finish');
}

abstract final class FeedbackAutomationIds {
  static const loading = ds.AutomationId('feedback.loading');
  static const error = ds.AutomationId('feedback.error');
  static const errorRetry = ds.AutomationId('feedback.error.retry');
  static const dialog = ds.AutomationId('feedback.dialog');
  static const dialogConfirm = ds.AutomationId('feedback.dialog.confirm');
  static const dialogCancel = ds.AutomationId('feedback.dialog.cancel');
}

abstract final class OverlayAutomationIds {
  static const global = ds.AutomationId('overlay.global');
  static const primary = ds.AutomationId('overlay.global.primary');
  static const secondary = ds.AutomationId('overlay.global.secondary');
}

abstract final class AutomationIds {
  static const all = <ds.AutomationId>[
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
    ScreenAutomationIds.outboxStorageRecovery,
    ScreenAutomationIds.largeListLab,
    LoginAutomationIds.form,
    LoginAutomationIds.submit,
    LoginAutomationIds.loading,
    LoginAutomationIds.sessionLoading,
    LoginAutomationIds.error,
    LoginAutomationIds.configurationLogout,
    SplashAutomationIds.status,
    SplashAutomationIds.loading,
    SplashAutomationIds.error,
    SplashAutomationIds.retry,
    SplashAutomationIds.signOut,
    MenuAutomationIds.list,
    MenuAutomationIds.option,
    MenuAutomationIds.loading,
    MenuAutomationIds.error,
    MenuAutomationIds.validationLab,
    MenuAutomationIds.outboxLab,
    MenuAutomationIds.largeListLab,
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
    OutboxStorageRecoveryAutomationIds.status,
    OutboxStorageRecoveryAutomationIds.error,
    OutboxStorageRecoveryAutomationIds.loading,
    OutboxStorageRecoveryAutomationIds.retry,
    OutboxStorageRecoveryAutomationIds.reset,
    OutboxStorageRecoveryAutomationIds.resetDialog,
    OutboxStorageRecoveryAutomationIds.resetConfirm,
    OutboxStorageRecoveryAutomationIds.resetCancel,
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
    LargeListLabAutomationIds.status,
    LargeListLabAutomationIds.recordCount,
    LargeListLabAutomationIds.endReached,
    LargeListLabAutomationIds.load,
    LargeListLabAutomationIds.loading,
    LargeListLabAutomationIds.jumpToEnd,
    LargeListLabAutomationIds.row,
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
    InventoryAutomationIds.submitFinish,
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
