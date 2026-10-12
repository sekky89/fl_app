import 'package:design_system/design_system.dart' as ds;

/// Identifiers that establish which screen is currently visible.
abstract final class ScreenSemanticIds {
  /// Startup failure screen root.
  static const startupFailure = ds.SemanticId('screen.startup-failure');

  /// Authentication screen root.
  static const login = ds.SemanticId('screen.login');

  /// Workflow menu screen root.
  static const menu = ds.SemanticId('screen.menu');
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

/// Stable startup failure and recovery controls.
abstract final class StartupFailureSemanticIds {
  /// Startup failure feedback.
  static const error = ds.SemanticId('startup.failure');

  /// Startup retry action.
  static const retry = ds.SemanticId('startup.failure.retry');

  /// Startup authentication recovery action.
  static const signOut = ds.SemanticId('startup.failure.sign-out');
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

/// Inventory of fixed application identifiers used to detect collisions.

/// Stable logistics controls and observable operation states.
abstract final class LogisticsSemanticIds {
  /// Logistics approve count observable control.
  static const approveCount = ds.SemanticId('logistics.approve_count');

  /// Logistics change reservation observable control.
  static const changeReservation = ds.SemanticId('logistics.change_reservation');

  /// Logistics confirm work observable control.
  static const confirmWork = ds.SemanticId('logistics.confirm_work');

  /// Logistics container observable control.
  static const container = ds.SemanticId('logistics.container');

  /// Logistics count quantity observable control.
  static const countQuantity = ds.SemanticId('logistics.count_quantity');

  /// Logistics create lot observable control.
  static const createLot = ds.SemanticId('logistics.create_lot');

  /// Logistics csv code observable control.
  static const csvCode = ds.SemanticId('logistics.csv_code');

  /// Logistics csv content observable control.
  static const csvContent = ds.SemanticId('logistics.csv_content');

  /// Logistics csv file name observable control.
  static const csvFileName = ds.SemanticId('logistics.csv_file_name');

  /// Logistics csv mapping observable control.
  static const csvMapping = ds.SemanticId('logistics.csv_mapping');

  /// Logistics csv name observable control.
  static const csvName = ds.SemanticId('logistics.csv_name');

  /// Logistics delivery observable control.
  static const delivery = ds.SemanticId('logistics.delivery');

  /// Logistics destination observable control.
  static const destination = ds.SemanticId('logistics.destination');

  /// Logistics destination location observable control.
  static const destinationLocation = ds.SemanticId('logistics.destination_location');

  /// Logistics import csv observable control.
  static const importCsv = ds.SemanticId('logistics.import_csv');

  /// Logistics item search observable control.
  static const itemSearch = ds.SemanticId('logistics.item_search');

  /// Logistics load csv settings observable control.
  static const loadCsvSettings = ds.SemanticId('logistics.load_csv_settings');

  /// Logistics load items observable control.
  static const loadItems = ds.SemanticId('logistics.load_items');

  /// Logistics lot observable control.
  static const lot = ds.SemanticId('logistics.lot');

  /// Logistics office observable control.
  static const office = ds.SemanticId('logistics.office');

  /// Logistics owner observable control.
  static const owner = ds.SemanticId('logistics.owner');

  /// Logistics partner observable control.
  static const partner = ds.SemanticId('logistics.partner');

  /// Logistics prepare work observable control.
  static const prepareWork = ds.SemanticId('logistics.prepare_work');

  /// Logistics print copies observable control.
  static const printCopies = ds.SemanticId('logistics.print_copies');

  /// Logistics print label observable control.
  static const printLabel = ds.SemanticId('logistics.print_label');

  /// Logistics record count observable control.
  static const recordCount = ds.SemanticId('logistics.record_count');

  /// Logistics refresh import observable control.
  static const refreshImport = ds.SemanticId('logistics.refresh_import');

  /// Logistics refresh stock observable control.
  static const refreshStock = ds.SemanticId('logistics.refresh_stock');

  /// Logistics reservation quantity observable control.
  static const reservationQuantity = ds.SemanticId('logistics.reservation_quantity');

  /// Logistics reservation targets observable control.
  static const reservationTargets = ds.SemanticId('logistics.reservation_targets');

  /// Logistics reserve stock observable control.
  static const reserveStock = ds.SemanticId('logistics.reserve_stock');

  /// Logistics save csv setting observable control.
  static const saveCsvSetting = ds.SemanticId('logistics.save_csv_setting');

  /// Logistics select csv file observable control.
  static const selectCsvFile = ds.SemanticId('logistics.select_csv_file');

  /// Logistics skip records observable control.
  static const skipRecords = ds.SemanticId('logistics.skip_records');

  /// Logistics source location observable control.
  static const sourceLocation = ds.SemanticId('logistics.source_location');

  /// Logistics start count observable control.
  static const startCount = ds.SemanticId('logistics.start_count');

  /// Logistics stock owner observable control.
  static const stockOwner = ds.SemanticId('logistics.stock_owner');

  /// Logistics stock quantity observable control.
  static const stockQuantity = ds.SemanticId('logistics.stock_quantity');

  /// Logistics stock status observable control.
  static const stockStatus = ds.SemanticId('logistics.stock_status');

  /// Logistics voucher type observable control.
  static const voucherType = ds.SemanticId('logistics.voucher_type');

  /// Logistics work quantity observable control.
  static const workQuantity = ds.SemanticId('logistics.work_quantity');

  /// Logistics screen observable control.
  static const screen = ds.SemanticId('logistics.screen');

  /// Logistics error observable control.
  static const error = ds.SemanticId('logistics.error');

  /// Logistics success observable control.
  static const success = ds.SemanticId('logistics.success');

  /// Logistics candidate observable control.
  static const candidate = ds.SemanticId('logistics.candidate');

  /// Logistics stock observable control.
  static const stock = ds.SemanticId('logistics.stock');

  /// Stable row identity without embedding quantity, labels or personal data.
  static ds.SemanticId stockRow(int stockBalanceId) {
    assert(stockBalanceId > 0, 'Stock row identity must be positive');
    return ds.SemanticId('logistics.stock.row.$stockBalanceId');
  }

  /// Logistics importStatus observable control.
  static const importStatus = ds.SemanticId('logistics.importStatus');
}

/// Catalog of application automation identifiers.
abstract final class SemanticIds {
  /// All fixed identifiers; dynamically indexed identifiers are supplied separately.
  static const all = <ds.SemanticId>[
    ScreenSemanticIds.startupFailure,
    ScreenSemanticIds.login,
    ScreenSemanticIds.menu,
    LoginSemanticIds.form,
    LoginSemanticIds.submit,
    LoginSemanticIds.loading,
    LoginSemanticIds.sessionLoading,
    LoginSemanticIds.error,
    LoginSemanticIds.configurationLogout,
    StartupFailureSemanticIds.error,
    StartupFailureSemanticIds.retry,
    StartupFailureSemanticIds.signOut,
    MenuSemanticIds.list,
    MenuSemanticIds.option,
    MenuSemanticIds.loading,
    MenuSemanticIds.error,
    MenuSemanticIds.logout,
    FeedbackSemanticIds.loading,
    FeedbackSemanticIds.error,
    FeedbackSemanticIds.errorRetry,
    FeedbackSemanticIds.dialog,
    FeedbackSemanticIds.dialogConfirm,
    FeedbackSemanticIds.dialogCancel,
    LogisticsSemanticIds.approveCount,
    LogisticsSemanticIds.changeReservation,
    LogisticsSemanticIds.confirmWork,
    LogisticsSemanticIds.container,
    LogisticsSemanticIds.countQuantity,
    LogisticsSemanticIds.createLot,
    LogisticsSemanticIds.csvCode,
    LogisticsSemanticIds.csvContent,
    LogisticsSemanticIds.csvFileName,
    LogisticsSemanticIds.csvMapping,
    LogisticsSemanticIds.csvName,
    LogisticsSemanticIds.delivery,
    LogisticsSemanticIds.destination,
    LogisticsSemanticIds.destinationLocation,
    LogisticsSemanticIds.importCsv,
    LogisticsSemanticIds.itemSearch,
    LogisticsSemanticIds.loadCsvSettings,
    LogisticsSemanticIds.loadItems,
    LogisticsSemanticIds.lot,
    LogisticsSemanticIds.office,
    LogisticsSemanticIds.owner,
    LogisticsSemanticIds.partner,
    LogisticsSemanticIds.prepareWork,
    LogisticsSemanticIds.printCopies,
    LogisticsSemanticIds.printLabel,
    LogisticsSemanticIds.recordCount,
    LogisticsSemanticIds.refreshImport,
    LogisticsSemanticIds.refreshStock,
    LogisticsSemanticIds.reservationQuantity,
    LogisticsSemanticIds.reservationTargets,
    LogisticsSemanticIds.reserveStock,
    LogisticsSemanticIds.saveCsvSetting,
    LogisticsSemanticIds.selectCsvFile,
    LogisticsSemanticIds.skipRecords,
    LogisticsSemanticIds.sourceLocation,
    LogisticsSemanticIds.startCount,
    LogisticsSemanticIds.stockOwner,
    LogisticsSemanticIds.stockQuantity,
    LogisticsSemanticIds.stockStatus,
    LogisticsSemanticIds.voucherType,
    LogisticsSemanticIds.workQuantity,
    LogisticsSemanticIds.screen,
    LogisticsSemanticIds.error,
    LogisticsSemanticIds.success,
    LogisticsSemanticIds.candidate,
    LogisticsSemanticIds.stock,
    LogisticsSemanticIds.importStatus,
  ];
}
