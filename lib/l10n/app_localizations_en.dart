// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Camel';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginDescription => 'Sign in to load the workflows available to you.';

  @override
  String get loginAction => 'Sign in';

  @override
  String get loadingSession => 'Loading your workspace';

  @override
  String get menuTitle => 'Work menu';

  @override
  String menuGreeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get menuDescription => 'Choose a workflow to begin.';

  @override
  String get logout => 'Sign out';

  @override
  String get logoutFailed => 'Could not sign out. Please try again.';

  @override
  String get retry => 'Try again';

  @override
  String get configurationError => 'Could not load the work configuration.';

  @override
  String get stepOneCaption => 'Step 1 of 2';

  @override
  String get stepTwoCaption => 'Step 2 of 2';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get emptyList => 'There are no items to display.';

  @override
  String get loadError => 'The list could not be loaded.';

  @override
  String selectedCount(int count) {
    return '$count selected';
  }

  @override
  String get previewAction => 'Preview action';

  @override
  String get previewMessage => 'Action execution will be connected after its API contract is finalized.';

  @override
  String get discard => 'Discard';

  @override
  String get cancel => 'Cancel';

  @override
  String get backToEdit => 'Back to edit';

  @override
  String get globalServiceUnavailableTitle => 'Service unavailable';

  @override
  String get globalServiceUnavailableMessage => 'The service is temporarily unavailable. Try again later.';

  @override
  String get globalFatalInitializationTitle => 'Could not start the app';

  @override
  String get globalFatalInitializationMessage => 'Close the app and try again.';

  @override
  String get logisticsRetryLoading => 'Retry loading';

  @override
  String get logisticsPartner => 'Partner';

  @override
  String get logisticsOffice => 'Office';

  @override
  String get logisticsDeliveryDestination => 'Delivery destination';

  @override
  String get logisticsContainerSorting => 'Container sorting';

  @override
  String get logisticsShowItems => 'Show items';

  @override
  String get logisticsNoItemsToDisplaySelectFilters => 'No items to display. Select filters and load.';

  @override
  String get logisticsSearchItems => 'Search items';

  @override
  String get logisticsReturnToTheItemListAnd => 'Return to the item list and select an item.';

  @override
  String get logisticsPlanned => 'Planned';

  @override
  String get logisticsUpstreamReceivingWorkOrder => 'Upstream receiving work order';

  @override
  String get logisticsPrepareWork => 'Prepare work';

  @override
  String get logisticsCopies => 'Copies';

  @override
  String get logisticsPrintLabel => 'Print label';

  @override
  String get logisticsQuantityCompleted => 'Quantity completed';

  @override
  String get logisticsStockOwner => 'Stock owner';

  @override
  String get logisticsLot => 'Lot';

  @override
  String get logisticsCreateUnnamedLot => 'Create unnamed lot';

  @override
  String get logisticsStockStatus => 'Stock status';

  @override
  String get logisticsSourceLocation => 'Source location';

  @override
  String get logisticsDestinationLocation => 'Destination location';

  @override
  String get logisticsContainerIdentifier => 'Container identifier';

  @override
  String get logisticsLoadMatchingReservations => 'Load matching reservations';

  @override
  String get logisticsReservationWhenReserved => 'Reservation (when reserved)';

  @override
  String get logisticsItemQuantityAndDeliveryDestinationChecked => 'Item, quantity and delivery destination checked';

  @override
  String get logisticsShipmentCheckIsRequired => 'Shipment check is required.';

  @override
  String get logisticsConfirmResult => 'Confirm result';

  @override
  String get logisticsRefreshStock => 'Refresh stock';

  @override
  String get logisticsOnHandReservedAvailable => 'On hand / reserved / available';

  @override
  String get logisticsQuantity => 'Quantity';

  @override
  String get logisticsLoadReservationTargets => 'Load reservation targets';

  @override
  String get logisticsVoucherDetail => 'Voucher detail';

  @override
  String get logisticsReserveStock => 'Reserve stock';

  @override
  String get logisticsStartInventoryCount => 'Start inventory count';

  @override
  String get logisticsReservations => 'Reservations';

  @override
  String get logisticsConsumed => 'Consumed';

  @override
  String get logisticsReleased => 'Released';

  @override
  String get logisticsRelease => 'Release';

  @override
  String get logisticsNewReservedQuantity => 'New reserved quantity';

  @override
  String get logisticsChangeReservation => 'Change reservation';

  @override
  String get logisticsInventoryCounts => 'Inventory counts';

  @override
  String get logisticsStock => 'Stock';

  @override
  String get logisticsBaselineCounted => 'Baseline / counted';

  @override
  String get logisticsUncounted => 'Uncounted';

  @override
  String get logisticsApproved => 'Approved';

  @override
  String get logisticsDifference => 'Difference';

  @override
  String get logisticsCountedQuantityZeroAllowed => 'Counted quantity (zero allowed)';

  @override
  String get logisticsSaveCount => 'Save count';

  @override
  String get logisticsApproveDifferenceAndAdjustStock => 'Approve difference and adjust stock';

  @override
  String get logisticsLoadCsvSettings => 'Load CSV settings';

  @override
  String get logisticsNewSetting => 'New setting';

  @override
  String get logisticsSettingCode => 'Setting code';

  @override
  String get logisticsSettingName => 'Setting name';

  @override
  String get logisticsVoucherType => 'Voucher type';

  @override
  String get logisticsReceipt => 'Receipt';

  @override
  String get logisticsShipment => 'Shipment';

  @override
  String get logisticsPutaway => 'Putaway';

  @override
  String get logisticsPicking => 'Picking';

  @override
  String get logisticsSkipInitialRecords => 'Skip initial records';

  @override
  String get logisticsColumnMappingOneBasedColumnNumber =>
      'Column mapping (one-based column number; leave unused fields blank)';

  @override
  String get logisticsSaveSetting => 'Save setting';

  @override
  String get logisticsSelectCsvFile => 'Select CSV file';

  @override
  String get logisticsMaximum2MibAnd200Records => 'Maximum 2 MiB and 200 records. Pasted content uses UTF-8.';

  @override
  String get logisticsFileEncoding => 'File encoding';

  @override
  String get logisticsCsvFilename => 'CSV filename';

  @override
  String get logisticsCsvContent => 'CSV content';

  @override
  String get logisticsUploadAndImportCsv => 'Upload and import CSV';

  @override
  String get logisticsImport => 'Import';

  @override
  String get logisticsImportFailedCheckTheCsvAnd => 'Import failed. Check the CSV and mapping.';

  @override
  String get logisticsRefreshImportStatus => 'Refresh import status';

  @override
  String get logisticsCheckTheRequiredSelectionsAndQuantity => 'Check the required selections and quantity.';

  @override
  String get logisticsTheOperationFailedRetryOrReload =>
      'The operation failed. Retry, or reload when the data has changed.';

  @override
  String get logisticsWorkOrderIsReady => 'Work order is ready.';

  @override
  String get logisticsCsvSubmittedCheckImportStatus => 'CSV submitted. Check import status.';

  @override
  String get logisticsSavedSuccessfully => 'Saved successfully.';

  @override
  String get logisticsReceiving => 'Receiving';

  @override
  String get logisticsLabeling => 'Labeling';

  @override
  String get logisticsSorting => 'Sorting';

  @override
  String get logisticsShipping => 'Shipping';

  @override
  String get logisticsStockReservationsAndInventoryCounts => 'Stock, reservations and inventory counts';

  @override
  String get logisticsCsvSettingsAndImports => 'CSV settings and imports';

  @override
  String get logisticsVoucherNumber => 'Voucher number';

  @override
  String get logisticsPlannedShipmentDate => 'Planned shipment date';

  @override
  String get logisticsPlannedReceiptDate => 'Planned receipt date';

  @override
  String get logisticsPlannedWorkDate => 'Planned work date';

  @override
  String get logisticsOriginOfficeId => 'Origin office ID';

  @override
  String get logisticsDestinationOfficeId => 'Destination office ID';

  @override
  String get logisticsFinalDestinationOfficeId => 'Final destination office ID';

  @override
  String get logisticsRemarks => 'Remarks';

  @override
  String get logisticsItemVariantId => 'Item variant ID';

  @override
  String get logisticsPackageQuantity => 'Package quantity';

  @override
  String get logisticsLooseQuantity => 'Loose quantity';

  @override
  String get logisticsUnitsPerPackage => 'Units per package';

  @override
  String get logisticsUnitWeight => 'Unit weight';

  @override
  String get logisticsTransactionLineNumber => 'Transaction line number';

  @override
  String get logisticsLogisticsStockType => 'Logistics stock type';

  @override
  String get logisticsTransactionImportKey => 'Transaction import key';

  @override
  String get logisticsVoucherImportKey => 'Voucher import key';

  @override
  String get logisticsDetailImportKey => 'Detail import key';

  @override
  String get logisticsRefreshWorkProgress => 'Refresh work progress';

  @override
  String get logisticsImportPendingUpload => 'Waiting for file';

  @override
  String get logisticsImportQueued => 'Queued';

  @override
  String get logisticsImportProcessing => 'Importing';

  @override
  String get logisticsImportCompleted => 'Completed';

  @override
  String get logisticsImportFailed => 'Failed';

  @override
  String get logisticsImportUnknown => 'Refresh status';

  @override
  String get logisticsErrorExecutionConflict =>
      'Check the required prior work, remaining planned quantity, stock and reservation. Refresh work progress before retrying.';

  @override
  String get logisticsErrorVersionConflict =>
      'Another operation changed this record. Reload it and review your changes before saving.';

  @override
  String get logisticsErrorCountConflict =>
      'Stock moved after this count began. Reload the stock, select it again and start a new inventory count.';

  @override
  String get logisticsErrorReservationTransferred =>
      'This reservation has moved to the next work step. To change its quantity, release it and reserve the current stock again.';

  @override
  String get logisticsErrorInProgress =>
      'The same operation is still processing. Wait, then retry without changing its contents.';

  @override
  String get logisticsErrorExpiredOperation =>
      'The retry period for this operation has expired. It may already have completed. Refresh the work, stock or import status and verify the result before starting a new operation.';

  @override
  String get logisticsErrorUnexpected =>
      'An unexpected problem occurred. Reload and verify the operation result. Contact your administrator if the problem continues.';

  @override
  String get logisticsDiscardUnsavedSetting => 'Discard unsaved setting changes?';

  @override
  String get logisticsChangeImportScope => 'Clear the current setting, file and import status to change scope?';

  @override
  String get logisticsNext => 'Next';

  @override
  String get logisticsPrintDialogOpened => 'The print dialog was opened. Confirm labeling work separately.';

  @override
  String get logisticsSearchChoices => 'Search choices';

  @override
  String get logisticsLabelingUnavailableForContainerSorting =>
      'This work plan uses container sorting. Label printing and labeling results are unavailable.';
}
