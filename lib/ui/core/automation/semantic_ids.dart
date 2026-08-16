import 'package:design_system/design_system.dart' as ds;

/// Identifiers that establish which screen is currently visible.
abstract final class ScreenSemanticIds {
  static const splash = ds.SemanticId('screen.splash');
  static const login = ds.SemanticId('screen.login');
  static const menu = ds.SemanticId('screen.menu');
  static const inventoryList = ds.SemanticId('screen.inventory.list');
  static const inventoryScan = ds.SemanticId('screen.inventory.scan');
  static const inventoryEdit = ds.SemanticId('screen.inventory.edit');
  static const inventoryReview = ds.SemanticId('screen.inventory.review');
  static const inventorySubmit = ds.SemanticId('screen.inventory.submit');
  static const validationLab = ds.SemanticId('screen.validation-lab');
  static const outboxLab = ds.SemanticId('screen.outbox-lab');
  static const outboxStorageRecovery = ds.SemanticId('screen.outbox-storage-recovery');
  static const largeListLab = ds.SemanticId('screen.large-list-lab');
  static const tabbedListSearch = ds.SemanticId('screen.tabbed-list-search');
}

abstract final class LoginSemanticIds {
  static const form = ds.SemanticId('login.form');
  static const submit = ds.SemanticId('login.submit');
  static const loading = ds.SemanticId('login.loading');
  static const sessionLoading = ds.SemanticId('session.loading');
  static const error = ds.SemanticId('session.configuration_error');
  static const configurationLogout = ds.SemanticId('session.configuration_error.logout');
}

abstract final class SplashSemanticIds {
  static const status = ds.SemanticId('splash.status');
  static const loading = ds.SemanticId('splash.loading');
  static const error = ds.SemanticId('splash.error');
  static const retry = ds.SemanticId('splash.retry');
  static const signOut = ds.SemanticId('splash.sign-out');
}

abstract final class MenuSemanticIds {
  static const list = ds.SemanticId('menu.list');
  static const option = ds.SemanticId('menu.option');
  static const loading = ds.SemanticId('menu.loading');
  static const error = ds.SemanticId('menu.error');
  static const validationLab = ds.SemanticId('menu.validation-lab');
  static const outboxLab = ds.SemanticId('menu.outbox-lab');
  static const largeListLab = ds.SemanticId('menu.large-list-lab');
  static const logout = ds.SemanticId('menu.logout');
}

abstract final class OutboxLabSemanticIds {
  static const status = ds.SemanticId('outbox-lab.status');
  static const pendingCount = ds.SemanticId('outbox-lab.pending-count');
  static const failedCount = ds.SemanticId('outbox-lab.failed-count');
  static const synchronizing = ds.SemanticId('outbox-lab.synchronizing');
  static const failedList = ds.SemanticId('outbox-lab.failed-list');
  static const failedItem = ds.SemanticId('outbox-lab.failed-item');
  static const retry = ds.SemanticId('outbox-lab.retry');
  static const discard = ds.SemanticId('outbox-lab.discard');
  static const loading = ds.SemanticId('outbox-lab.loading');
  static const error = ds.SemanticId('outbox-lab.error');
}

abstract final class OutboxStorageRecoverySemanticIds {
  static const status = ds.SemanticId('outbox-storage-recovery.status');
  static const error = ds.SemanticId('outbox-storage-recovery.error');
  static const loading = ds.SemanticId('outbox-storage-recovery.loading');
  static const retry = ds.SemanticId('outbox-storage-recovery.retry');
  static const reset = ds.SemanticId('outbox-storage-recovery.reset');
  static const resetDialog = ds.SemanticId('outbox-storage-recovery.reset-dialog');
  static const resetConfirm = ds.SemanticId('outbox-storage-recovery.reset-confirm');
  static const resetCancel = ds.SemanticId('outbox-storage-recovery.reset-cancel');
}

abstract final class ValidationLabSemanticIds {
  static const dataSource = ds.SemanticId('validation-lab.data-source');
  static const workflowApiBaseUrl = ds.SemanticId('validation-lab.workflow-api-base-url');
  static const dataProfile = ds.SemanticId('validation-lab.data-profile');
  static const dataSummary = ds.SemanticId('validation-lab.data-summary');
  static const sendOutcome = ds.SemanticId('validation-lab.send-outcome');
  static const pending = ds.SemanticId('validation-lab.pending');
  static const feedbackFixture = ds.SemanticId('validation-lab.feedback.fixture');
  static const feedbackRun = ds.SemanticId('validation-lab.feedback.run');
  static const feedbackStatus = ds.SemanticId('validation-lab.feedback.status');
  static const apiBaseUrl = ds.SemanticId('validation-lab.api.base-url');
  static const apiPayload = ds.SemanticId('validation-lab.api.payload');
  static const apiGzip = ds.SemanticId('validation-lab.api.gzip');
  static const apiDelay = ds.SemanticId('validation-lab.api.delay');
  static const apiRun = ds.SemanticId('validation-lab.api.run');
  static const apiStatus = ds.SemanticId('validation-lab.api.status');
}

abstract final class LargeListLabSemanticIds {
  static const status = ds.SemanticId('large-list-lab.status');
  static const recordCount = ds.SemanticId('large-list-lab.record-count');
  static const endReached = ds.SemanticId('large-list-lab.end-reached');
  static const load = ds.SemanticId('large-list-lab.load');
  static const loading = ds.SemanticId('large-list-lab.loading');
  static const jumpToEnd = ds.SemanticId('large-list-lab.jump-to-end');
  static const row = ds.SemanticId('large-list-lab.row');
}

abstract final class TabbedListSearchSemanticIds {
  static const back = ds.SemanticId('tabbed-list-search.back');
  static const search = ds.SemanticId('tabbed-list-search.search');
  static const moreFilters = ds.SemanticId('tabbed-list-search.more-filters');
  static const reset = ds.SemanticId('tabbed-list-search.reset');
  static const apply = ds.SemanticId('tabbed-list-search.apply');

  static ds.SemanticId progress(int index) => ds.SemanticId('tabbed-list-search.progress.$index');
}

abstract final class InventorySemanticIds {
  static const list = ds.SemanticId('inventory.list');
  static const listItem = ds.SemanticId('inventory.list.item');
  static const flowBack = ds.SemanticId('inventory.flow.back');
  static const scanOpen = ds.SemanticId('inventory.scan.open');
  static const scanSheet = ds.SemanticId('inventory.scan.sheet');
  static const scanViewport = ds.SemanticId('inventory.scan.viewport');
  static const scanResult = ds.SemanticId('inventory.scan.result');
  static const scanConfirm = ds.SemanticId('inventory.scan.confirm');
  static const scanCancel = ds.SemanticId('inventory.scan.cancel');
  static const scanDismiss = ds.SemanticId('inventory.scan.dismiss');
  static const scanLoading = ds.SemanticId('inventory.scan.loading');
  static const scanError = ds.SemanticId('inventory.scan.error');
  static const editForm = ds.SemanticId('inventory.edit.form');
  static const editValue = ds.SemanticId('inventory.edit.value');
  static const editConfirm = ds.SemanticId('inventory.edit.confirm');
  static const editCancel = ds.SemanticId('inventory.edit.cancel');
  static const editError = ds.SemanticId('inventory.edit.error');
  static const reviewContent = ds.SemanticId('inventory.review.content');
  static const reviewBack = ds.SemanticId('inventory.review.back');
  static const reviewSubmit = ds.SemanticId('inventory.review.submit');
  static const submitLoading = ds.SemanticId('inventory.submit.loading');
  static const submitSuccess = ds.SemanticId('inventory.submit.success');
  static const submitError = ds.SemanticId('inventory.submit.error');
  static const submitFinish = ds.SemanticId('inventory.submit.finish');
}

abstract final class FeedbackSemanticIds {
  static const loading = ds.SemanticId('feedback.loading');
  static const error = ds.SemanticId('feedback.error');
  static const errorRetry = ds.SemanticId('feedback.error.retry');
  static const dialog = ds.SemanticId('feedback.dialog');
  static const dialogConfirm = ds.SemanticId('feedback.dialog.confirm');
  static const dialogCancel = ds.SemanticId('feedback.dialog.cancel');
}

abstract final class OverlaySemanticIds {
  static const global = ds.SemanticId('overlay.global');
  static const primary = ds.SemanticId('overlay.global.primary');
  static const secondary = ds.SemanticId('overlay.global.secondary');
}

abstract final class SemanticIds {
  static const all = <ds.SemanticId>[
    ScreenSemanticIds.splash,
    ScreenSemanticIds.login,
    ScreenSemanticIds.menu,
    ScreenSemanticIds.inventoryList,
    ScreenSemanticIds.inventoryScan,
    ScreenSemanticIds.inventoryEdit,
    ScreenSemanticIds.inventoryReview,
    ScreenSemanticIds.inventorySubmit,
    ScreenSemanticIds.validationLab,
    ScreenSemanticIds.outboxLab,
    ScreenSemanticIds.outboxStorageRecovery,
    ScreenSemanticIds.largeListLab,
    ScreenSemanticIds.tabbedListSearch,
    LoginSemanticIds.form,
    LoginSemanticIds.submit,
    LoginSemanticIds.loading,
    LoginSemanticIds.sessionLoading,
    LoginSemanticIds.error,
    LoginSemanticIds.configurationLogout,
    SplashSemanticIds.status,
    SplashSemanticIds.loading,
    SplashSemanticIds.error,
    SplashSemanticIds.retry,
    SplashSemanticIds.signOut,
    MenuSemanticIds.list,
    MenuSemanticIds.option,
    MenuSemanticIds.loading,
    MenuSemanticIds.error,
    MenuSemanticIds.validationLab,
    MenuSemanticIds.outboxLab,
    MenuSemanticIds.largeListLab,
    MenuSemanticIds.logout,
    OutboxLabSemanticIds.status,
    OutboxLabSemanticIds.pendingCount,
    OutboxLabSemanticIds.failedCount,
    OutboxLabSemanticIds.synchronizing,
    OutboxLabSemanticIds.failedList,
    OutboxLabSemanticIds.failedItem,
    OutboxLabSemanticIds.retry,
    OutboxLabSemanticIds.discard,
    OutboxLabSemanticIds.loading,
    OutboxLabSemanticIds.error,
    OutboxStorageRecoverySemanticIds.status,
    OutboxStorageRecoverySemanticIds.error,
    OutboxStorageRecoverySemanticIds.loading,
    OutboxStorageRecoverySemanticIds.retry,
    OutboxStorageRecoverySemanticIds.reset,
    OutboxStorageRecoverySemanticIds.resetDialog,
    OutboxStorageRecoverySemanticIds.resetConfirm,
    OutboxStorageRecoverySemanticIds.resetCancel,
    ValidationLabSemanticIds.dataSource,
    ValidationLabSemanticIds.workflowApiBaseUrl,
    ValidationLabSemanticIds.dataProfile,
    ValidationLabSemanticIds.dataSummary,
    ValidationLabSemanticIds.sendOutcome,
    ValidationLabSemanticIds.pending,
    ValidationLabSemanticIds.feedbackFixture,
    ValidationLabSemanticIds.feedbackRun,
    ValidationLabSemanticIds.feedbackStatus,
    ValidationLabSemanticIds.apiBaseUrl,
    ValidationLabSemanticIds.apiPayload,
    ValidationLabSemanticIds.apiGzip,
    ValidationLabSemanticIds.apiDelay,
    ValidationLabSemanticIds.apiRun,
    ValidationLabSemanticIds.apiStatus,
    LargeListLabSemanticIds.status,
    LargeListLabSemanticIds.recordCount,
    LargeListLabSemanticIds.endReached,
    LargeListLabSemanticIds.load,
    LargeListLabSemanticIds.loading,
    LargeListLabSemanticIds.jumpToEnd,
    LargeListLabSemanticIds.row,
    TabbedListSearchSemanticIds.back,
    TabbedListSearchSemanticIds.search,
    TabbedListSearchSemanticIds.moreFilters,
    TabbedListSearchSemanticIds.reset,
    TabbedListSearchSemanticIds.apply,
    InventorySemanticIds.list,
    InventorySemanticIds.listItem,
    InventorySemanticIds.flowBack,
    InventorySemanticIds.scanOpen,
    InventorySemanticIds.scanSheet,
    InventorySemanticIds.scanViewport,
    InventorySemanticIds.scanResult,
    InventorySemanticIds.scanConfirm,
    InventorySemanticIds.scanCancel,
    InventorySemanticIds.scanDismiss,
    InventorySemanticIds.scanLoading,
    InventorySemanticIds.scanError,
    InventorySemanticIds.editForm,
    InventorySemanticIds.editValue,
    InventorySemanticIds.editConfirm,
    InventorySemanticIds.editCancel,
    InventorySemanticIds.editError,
    InventorySemanticIds.reviewContent,
    InventorySemanticIds.reviewBack,
    InventorySemanticIds.reviewSubmit,
    InventorySemanticIds.submitLoading,
    InventorySemanticIds.submitSuccess,
    InventorySemanticIds.submitError,
    InventorySemanticIds.submitFinish,
    FeedbackSemanticIds.loading,
    FeedbackSemanticIds.error,
    FeedbackSemanticIds.errorRetry,
    FeedbackSemanticIds.dialog,
    FeedbackSemanticIds.dialogConfirm,
    FeedbackSemanticIds.dialogCancel,
    OverlaySemanticIds.global,
    OverlaySemanticIds.primary,
    OverlaySemanticIds.secondary,
  ];
}
