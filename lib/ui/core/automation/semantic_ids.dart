import 'package:design_system/design_system.dart' as ds;

/// Identifiers that establish which screen is currently visible.
abstract final class ScreenSemanticIds {
  /// Startup screen root.
  static const splash = ds.SemanticId('screen.splash');

  /// Authentication screen root.
  static const login = ds.SemanticId('screen.login');

  /// Workflow menu screen root.
  static const menu = ds.SemanticId('screen.menu');

  /// Shelf-selection screen root.
  static const inventoryList = ds.SemanticId('screen.inventory.list');

  /// Recognition screen root.
  static const inventoryScan = ds.SemanticId('screen.inventory.scan');

  /// Quantity-editing screen root.
  static const inventoryEdit = ds.SemanticId('screen.inventory.edit');

  /// Count review screen root.
  static const inventoryReview = ds.SemanticId('screen.inventory.review');

  /// Submission feedback screen root.
  static const inventorySubmit = ds.SemanticId('screen.inventory.submit');

  /// Tabbed search screen root.
  static const tabbedListSearch = ds.SemanticId('screen.tabbed-list-search');
}

/// Stable controls and observable states for authentication and session loading.
abstract final class LoginSemanticIds {
  /// Authentication form container.
  static const form = ds.SemanticId('login.form');

  /// Authentication submit action.
  static const submit = ds.SemanticId('login.submit');

  /// Authentication progress indicator.
  static const loading = ds.SemanticId('login.loading');

  /// Login-session configuration progress.
  static const sessionLoading = ds.SemanticId('session.loading');

  /// Invalid session-configuration feedback.
  static const error = ds.SemanticId('session.configuration_error');

  /// Logout recovery action after a configuration failure.
  static const configurationLogout = ds.SemanticId('session.configuration_error.logout');
}

/// Stable startup progress, failure, and recovery controls.
abstract final class SplashSemanticIds {
  /// Observable startup status.
  static const status = ds.SemanticId('splash.status');

  /// Startup loading indicator.
  static const loading = ds.SemanticId('splash.loading');

  /// Startup failure feedback.
  static const error = ds.SemanticId('splash.error');

  /// Startup retry action.
  static const retry = ds.SemanticId('splash.retry');

  /// Startup authentication recovery action.
  static const signOut = ds.SemanticId('splash.sign-out');
}

/// Stable workflow menu controls and loading feedback.
abstract final class MenuSemanticIds {
  /// Workflow menu list.
  static const list = ds.SemanticId('menu.list');

  /// Individual workflow choice.
  static const option = ds.SemanticId('menu.option');

  /// Menu loading feedback.
  static const loading = ds.SemanticId('menu.loading');

  /// Menu failure feedback.
  static const error = ds.SemanticId('menu.error');

  /// Session logout action.
  static const logout = ds.SemanticId('menu.logout');
}

/// Stable search controls and indexed list progress markers.
abstract final class TabbedListSearchSemanticIds {
  /// Search screen back action.
  static const back = ds.SemanticId('tabbed-list-search.back');

  /// Search text input.
  static const search = ds.SemanticId('tabbed-list-search.search');

  /// Additional filter control.
  static const moreFilters = ds.SemanticId('tabbed-list-search.more-filters');

  /// Draft and applied filter reset action.
  static const reset = ds.SemanticId('tabbed-list-search.reset');

  /// Explicit filter application action.
  static const apply = ds.SemanticId('tabbed-list-search.apply');

  /// Row progress identity scoped by its current list index.
  static ds.SemanticId progress(int index) => ds.SemanticId('tabbed-list-search.progress.$index');
}

/// Stable counting, recognition, review, and submission controls.
abstract final class InventorySemanticIds {
  /// Shelf-choice list.
  static const list = ds.SemanticId('inventory.list');

  /// Individual shelf-choice row.
  static const listItem = ds.SemanticId('inventory.list.item');

  /// Inventory flow back action.
  static const flowBack = ds.SemanticId('inventory.flow.back');

  /// Open recognition surface action.
  static const scanOpen = ds.SemanticId('inventory.scan.open');

  /// Recognition bottom-sheet root.
  static const scanSheet = ds.SemanticId('inventory.scan.sheet');

  /// Camera or fixture recognition viewport.
  static const scanViewport = ds.SemanticId('inventory.scan.viewport');

  /// Observable recognition result.
  static const scanResult = ds.SemanticId('inventory.scan.result');

  /// Accepted-scan confirmation action.
  static const scanConfirm = ds.SemanticId('inventory.scan.confirm');

  /// Scan cancellation action.
  static const scanCancel = ds.SemanticId('inventory.scan.cancel');

  /// Recognition sheet dismissal action.
  static const scanDismiss = ds.SemanticId('inventory.scan.dismiss');

  /// Recognition permission or startup progress.
  static const scanLoading = ds.SemanticId('inventory.scan.loading');

  /// Recognition failure feedback.
  static const scanError = ds.SemanticId('inventory.scan.error');

  /// Quantity input form container.
  static const editForm = ds.SemanticId('inventory.edit.form');

  /// Individual quantity text input.
  static const editValue = ds.SemanticId('inventory.edit.value');

  /// Quantity confirmation action.
  static const editConfirm = ds.SemanticId('inventory.edit.confirm');

  /// Quantity cancellation action.
  static const editCancel = ds.SemanticId('inventory.edit.cancel');

  /// Quantity validation feedback.
  static const editError = ds.SemanticId('inventory.edit.error');

  /// Reviewed count content.
  static const reviewContent = ds.SemanticId('inventory.review.content');

  /// Return-to-counting action.
  static const reviewBack = ds.SemanticId('inventory.review.back');

  /// Count submission action.
  static const reviewSubmit = ds.SemanticId('inventory.review.submit');

  /// Submission progress feedback.
  static const submitLoading = ds.SemanticId('inventory.submit.loading');

  /// Confirmed submission feedback.
  static const submitSuccess = ds.SemanticId('inventory.submit.success');

  /// Submission failure feedback.
  static const submitError = ds.SemanticId('inventory.submit.error');

  /// Expired operation exit action.
  static const submitExpiredExit = ds.SemanticId('inventory.submit.expired.exit');

  /// Completed-flow exit action.
  static const submitFinish = ds.SemanticId('inventory.submit.finish');
}

/// Stable identifiers for shared loading, errors, and confirmation dialogs.
abstract final class FeedbackSemanticIds {
  /// Shared loading feedback.
  static const loading = ds.SemanticId('feedback.loading');

  /// Shared error feedback.
  static const error = ds.SemanticId('feedback.error');

  /// Shared error retry action.
  static const errorRetry = ds.SemanticId('feedback.error.retry');

  /// Confirmation dialog root.
  static const dialog = ds.SemanticId('feedback.dialog');

  /// Affirmative confirmation action.
  static const dialogConfirm = ds.SemanticId('feedback.dialog.confirm');

  /// Dismissal confirmation action.
  static const dialogCancel = ds.SemanticId('feedback.dialog.cancel');
}

/// Stable controls for application-wide blocking notifications.
abstract final class OverlaySemanticIds {
  /// Application-wide blocking notification root.
  static const global = ds.SemanticId('overlay.global');

  /// Primary global notification action.
  static const primary = ds.SemanticId('overlay.global.primary');

  /// Secondary global notification action.
  static const secondary = ds.SemanticId('overlay.global.secondary');
}

/// Inventory of fixed application identifiers used to detect collisions.
abstract final class SemanticIds {
  /// All fixed identifiers; dynamically indexed identifiers are supplied separately.
  static const all = <ds.SemanticId>[
    ScreenSemanticIds.splash,
    ScreenSemanticIds.login,
    ScreenSemanticIds.menu,
    ScreenSemanticIds.inventoryList,
    ScreenSemanticIds.inventoryScan,
    ScreenSemanticIds.inventoryEdit,
    ScreenSemanticIds.inventoryReview,
    ScreenSemanticIds.inventorySubmit,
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
    MenuSemanticIds.logout,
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
    InventorySemanticIds.submitExpiredExit,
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
