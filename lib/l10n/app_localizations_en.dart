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
  String get workflowSummary => 'Select shelf → Count items → Review and submit';

  @override
  String get inventorySelectShelfTitle => 'Select a shelf';

  @override
  String get inventorySelectShelfDescription => 'Choose the shelf you want to count.';

  @override
  String inventoryShelfLocations(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count locations', one: '1 location');
    return '$_temp0';
  }

  @override
  String get inventoryCountingTitle => 'Count items';

  @override
  String get inventoryCountingDescription => 'Scan an item or enter the counted quantity.';

  @override
  String inventoryExpectedQuantity(int quantity, String unit) {
    return 'Expected: $quantity $unit';
  }

  @override
  String get inventoryCountedQuantity => 'Counted quantity';

  @override
  String get inventorySimulateScan => 'Simulate scan';

  @override
  String get inventoryScanTitle => 'Scan an item';

  @override
  String get inventoryScanFixtureDescription =>
      'Web preview: replay deterministic scan events to verify the recognition flow.';

  @override
  String get inventoryScanViewport => 'Scanner preview';

  @override
  String get inventoryScanReplayFixture => 'Replay next fixture event';

  @override
  String get inventoryScanClose => 'Close scanner';

  @override
  String get inventoryScanReady => 'Scanner ready';

  @override
  String get inventoryScanPermissionChecking => 'Checking camera permission…';

  @override
  String get inventoryScanPermissionDenied => 'Camera permission is required to scan items.';

  @override
  String get inventoryScanPermissionSettings => 'Camera permission is blocked. Allow camera access in system settings.';

  @override
  String get inventoryScanAccepted => 'The scanned item was added.';

  @override
  String get inventoryScanDuplicate => 'This scan event was already processed.';

  @override
  String get inventoryScanInvalid => 'The scan result could not be read.';

  @override
  String get inventoryScanUnknown => 'The scanned item is not on this shelf.';

  @override
  String get inventoryScanFailure => 'The scanner was interrupted. Close and reopen it to retry.';

  @override
  String get inventoryReviewAction => 'Review count';

  @override
  String get inventoryQuantityRequired => 'Enter a quantity for every item.';

  @override
  String get inventoryQuantityInvalidFormat => 'Enter the quantity as a whole number.';

  @override
  String get inventoryQuantityNegative => 'Quantity cannot be negative.';

  @override
  String get inventoryServerQuantityRejected =>
      'The server rejected a quantity. Review the first quantity and submit again.';

  @override
  String get inventoryReviewTitle => 'Review inventory count';

  @override
  String get inventoryReviewDescription => 'Confirm the quantities before submitting.';

  @override
  String get inventorySubmit => 'Submit count';

  @override
  String get inventorySubmitting => 'Submitting inventory count';

  @override
  String get inventorySubmitSuccess => 'Inventory count submitted.';

  @override
  String get inventorySubmitFailure => 'The inventory count could not be submitted.';

  @override
  String get inventorySubmitExpired =>
      'The submission result is unknown. Your earlier submission may have been applied. Refresh the inventory data and check the result before starting again.';

  @override
  String get inventorySubmitExpiredExit => 'Return to menu';

  @override
  String get inventoryFinish => 'Finish inventory count';

  @override
  String get inventoryDiscardTitle => 'Discard your changes?';

  @override
  String get inventoryDiscardMessage => 'The quantities entered for this shelf will be discarded.';

  @override
  String get discard => 'Discard';

  @override
  String get cancel => 'Cancel';

  @override
  String get backToEdit => 'Back to edit';

  @override
  String get tabbedListSearchTitle => 'Items';

  @override
  String get tabbedListSearchBack => 'Back';

  @override
  String get tabbedListSearchHint => 'Search items';

  @override
  String get tabbedListSearchMoreFilters => 'More filters';

  @override
  String get tabbedListSearchFilterAll => 'All';

  @override
  String get tabbedListSearchFilterActive => 'Active';

  @override
  String get tabbedListSearchFilterArchived => 'Archived';

  @override
  String get tabbedListSearchTabRecent => 'Recent';

  @override
  String get tabbedListSearchTabAssigned => 'Assigned';

  @override
  String get tabbedListSearchTabAll => 'All';

  @override
  String get tabbedListSearchReset => 'Reset filters';

  @override
  String get tabbedListSearchApply => 'Apply filters';

  @override
  String get tabbedListSearchProgress => 'Progress';

  @override
  String tabbedListSearchItem(int number) {
    return 'Item $number';
  }

  @override
  String get tabbedListSearchSupportingDescription => 'Supporting description';

  @override
  String get tabbedListSearchAdditionalDetails => 'Additional details';

  @override
  String get acknowledge => 'OK';

  @override
  String get globalAuthenticationExpiredTitle => 'Session expired';

  @override
  String get globalAuthenticationExpiredMessage => 'Sign in again to continue.';

  @override
  String get globalMaintenanceTitle => 'Maintenance in progress';

  @override
  String get globalMaintenanceMessage => 'The service is temporarily unavailable due to maintenance.';

  @override
  String get globalForceUpdateTitle => 'Update required';

  @override
  String get globalForceUpdateMessage => 'Install the latest version to continue.';

  @override
  String get globalServiceUnavailableTitle => 'Service unavailable';

  @override
  String get globalServiceUnavailableMessage => 'The service is temporarily unavailable. Try again later.';

  @override
  String get globalFatalInitializationTitle => 'Could not start the app';

  @override
  String get globalFatalInitializationMessage => 'Close the app and try again.';
}
