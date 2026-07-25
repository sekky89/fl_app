import 'package:design_system/design_system.dart';

/// Identifiers that establish which screen is currently visible.
abstract final class ScreenAutomationIds {
  static const splash = AutomationId('screen.splash');
  static const login = AutomationId('screen.login');
  static const menu = AutomationId('screen.menu');
  static const inventoryList = AutomationId('screen.inventory.list');
  static const inventoryScan = AutomationId('screen.inventory.scan');
  static const inventoryEdit = AutomationId('screen.inventory.edit');
  static const inventoryReview = AutomationId('screen.inventory.review');
  static const inventorySubmit = AutomationId('screen.inventory.submit');
  static const validationLab = AutomationId('screen.validation-lab');
  static const outboxLab = AutomationId('screen.outbox-lab');
  static const outboxStorageRecovery = AutomationId('screen.outbox-storage-recovery');
  static const largeListLab = AutomationId('screen.large-list-lab');
}

abstract final class LoginAutomationIds {
  static const form = AutomationId('login.form');
  static const submit = AutomationId('login.submit');
  static const loading = AutomationId('login.loading');
  static const sessionLoading = AutomationId('session.loading');
  static const error = AutomationId('session.configuration_error');
  static const configurationLogout = AutomationId('session.configuration_error.logout');
}

abstract final class SplashAutomationIds {
  static const status = AutomationId('splash.status');
  static const loading = AutomationId('splash.loading');
  static const error = AutomationId('splash.error');
  static const retry = AutomationId('splash.retry');
  static const signOut = AutomationId('splash.sign-out');
}

abstract final class MenuAutomationIds {
  static const list = AutomationId('menu.list');
  static const option = AutomationId('menu.option');
  static const loading = AutomationId('menu.loading');
  static const error = AutomationId('menu.error');
  static const validationLab = AutomationId('menu.validation-lab');
  static const outboxLab = AutomationId('menu.outbox-lab');
  static const largeListLab = AutomationId('menu.large-list-lab');
  static const logout = AutomationId('menu.logout');
}

abstract final class OutboxLabAutomationIds {
  static const status = AutomationId('outbox-lab.status');
  static const pendingCount = AutomationId('outbox-lab.pending-count');
  static const failedCount = AutomationId('outbox-lab.failed-count');
  static const synchronizing = AutomationId('outbox-lab.synchronizing');
  static const failedList = AutomationId('outbox-lab.failed-list');
  static const failedItem = AutomationId('outbox-lab.failed-item');
  static const retry = AutomationId('outbox-lab.retry');
  static const discard = AutomationId('outbox-lab.discard');
  static const loading = AutomationId('outbox-lab.loading');
  static const error = AutomationId('outbox-lab.error');
}

abstract final class OutboxStorageRecoveryAutomationIds {
  static const status = AutomationId('outbox-storage-recovery.status');
  static const error = AutomationId('outbox-storage-recovery.error');
  static const loading = AutomationId('outbox-storage-recovery.loading');
  static const retry = AutomationId('outbox-storage-recovery.retry');
  static const reset = AutomationId('outbox-storage-recovery.reset');
  static const resetDialog = AutomationId('outbox-storage-recovery.reset-dialog');
  static const resetConfirm = AutomationId('outbox-storage-recovery.reset-confirm');
  static const resetCancel = AutomationId('outbox-storage-recovery.reset-cancel');
}

abstract final class ValidationLabAutomationIds {
  static const dataSource = AutomationId('validation-lab.data-source');
  static const workflowApiBaseUrl = AutomationId('validation-lab.workflow-api-base-url');
  static const dataProfile = AutomationId('validation-lab.data-profile');
  static const dataSummary = AutomationId('validation-lab.data-summary');
  static const sendOutcome = AutomationId('validation-lab.send-outcome');
  static const pending = AutomationId('validation-lab.pending');
  static const feedbackFixture = AutomationId('validation-lab.feedback.fixture');
  static const feedbackRun = AutomationId('validation-lab.feedback.run');
  static const feedbackStatus = AutomationId('validation-lab.feedback.status');
  static const apiBaseUrl = AutomationId('validation-lab.api.base-url');
  static const apiPayload = AutomationId('validation-lab.api.payload');
  static const apiGzip = AutomationId('validation-lab.api.gzip');
  static const apiDelay = AutomationId('validation-lab.api.delay');
  static const apiRun = AutomationId('validation-lab.api.run');
  static const apiStatus = AutomationId('validation-lab.api.status');
}

abstract final class LargeListLabAutomationIds {
  static const status = AutomationId('large-list-lab.status');
  static const recordCount = AutomationId('large-list-lab.record-count');
  static const endReached = AutomationId('large-list-lab.end-reached');
  static const load = AutomationId('large-list-lab.load');
  static const loading = AutomationId('large-list-lab.loading');
  static const jumpToEnd = AutomationId('large-list-lab.jump-to-end');
  static const row = AutomationId('large-list-lab.row');
}

abstract final class InventoryAutomationIds {
  static const list = AutomationId('inventory.list');
  static const listItem = AutomationId('inventory.list.item');
  static const flowBack = AutomationId('inventory.flow.back');
  static const scanOpen = AutomationId('inventory.scan.open');
  static const scanSheet = AutomationId('inventory.scan.sheet');
  static const scanViewport = AutomationId('inventory.scan.viewport');
  static const scanResult = AutomationId('inventory.scan.result');
  static const scanConfirm = AutomationId('inventory.scan.confirm');
  static const scanCancel = AutomationId('inventory.scan.cancel');
  static const scanDismiss = AutomationId('inventory.scan.dismiss');
  static const scanLoading = AutomationId('inventory.scan.loading');
  static const scanError = AutomationId('inventory.scan.error');
  static const editForm = AutomationId('inventory.edit.form');
  static const editValue = AutomationId('inventory.edit.value');
  static const editConfirm = AutomationId('inventory.edit.confirm');
  static const editCancel = AutomationId('inventory.edit.cancel');
  static const editError = AutomationId('inventory.edit.error');
  static const reviewContent = AutomationId('inventory.review.content');
  static const reviewBack = AutomationId('inventory.review.back');
  static const reviewSubmit = AutomationId('inventory.review.submit');
  static const submitLoading = AutomationId('inventory.submit.loading');
  static const submitSuccess = AutomationId('inventory.submit.success');
  static const submitError = AutomationId('inventory.submit.error');
  static const submitFinish = AutomationId('inventory.submit.finish');
}

abstract final class FeedbackAutomationIds {
  static const loading = AutomationId('feedback.loading');
  static const error = AutomationId('feedback.error');
  static const errorRetry = AutomationId('feedback.error.retry');
  static const dialog = AutomationId('feedback.dialog');
  static const dialogConfirm = AutomationId('feedback.dialog.confirm');
  static const dialogCancel = AutomationId('feedback.dialog.cancel');
}

abstract final class OverlayAutomationIds {
  static const global = AutomationId('overlay.global');
  static const primary = AutomationId('overlay.global.primary');
  static const secondary = AutomationId('overlay.global.secondary');
}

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
