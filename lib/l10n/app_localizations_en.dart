// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'FieldFlow';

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
  String get inventorySubmitQueued => 'You are offline. Submission was queued.';

  @override
  String get inventorySubmitFailure => 'The inventory count could not be submitted.';

  @override
  String get inventoryOutboxCapacityExceeded =>
      'The pending operation storage limit has been reached. Check connectivity and try again.';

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
  String get validationLabTitle => 'Validation Lab';

  @override
  String get largeListLabTitle => 'Large list lab';

  @override
  String get largeListLabDescription =>
      'Load and scroll deterministic datasets of up to 100,000 records without building every row.';

  @override
  String get largeListLabLoad => 'Load selected size';

  @override
  String get largeListLabJumpToEnd => 'Jump to last record';

  @override
  String get largeListLabIdle => 'Select a size and load records';

  @override
  String get largeListLabLoading => 'Loading records';

  @override
  String get largeListLabReady => 'Records ready';

  @override
  String get largeListLabEndReached => 'Last record reached';

  @override
  String get largeListLabEndNotReached => 'Last record not reached';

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
  String get validationLabDescription =>
      'Choose deterministic fixtures for the next login session. The active business flow will not change.';

  @override
  String get validationLabDataProfile => 'Inventory data volume';

  @override
  String get validationLabDataSource => 'Inventory data source';

  @override
  String get validationLabDataSourceFixture => 'In-process fixture';

  @override
  String get validationLabDataSourceMockApi => 'Strict mock API';

  @override
  String get validationLabWorkflowApiBaseUrl => 'Workflow mock API base URL';

  @override
  String get validationLabProfileSmall => 'Small';

  @override
  String get validationLabProfileMedium => 'Medium';

  @override
  String get validationLabProfileLarge => 'Large';

  @override
  String validationLabProfileSummary(int shelves, int products) {
    return '$shelves shelves / $products products';
  }

  @override
  String get validationLabSendOutcome => 'Update send behavior';

  @override
  String get validationLabSendOnlineSuccess => 'Online success';

  @override
  String get validationLabSendOffline => 'Offline (queue for later)';

  @override
  String get validationLabSendTransientFailure => 'Temporary server failure';

  @override
  String get validationLabSendPessimisticLockConflict => 'Pessimistic lock conflict (retryable)';

  @override
  String get validationLabSendDataConflict => 'Permanent data conflict';

  @override
  String get validationLabSendServerValidation => 'Server quantity validation';

  @override
  String get validationLabPendingNotice => 'This selection will be applied after logout and the next login.';

  @override
  String get validationLabFeedbackTitle => 'Scanner feedback probe';

  @override
  String get validationLabFeedbackDescription =>
      'Trigger one deterministic scan decision and measure its feedback latency.';

  @override
  String get validationLabFeedbackNone => 'No feedback';

  @override
  String get validationLabFeedbackAudioOnly => 'Audio only';

  @override
  String get validationLabFeedbackHapticOnly => 'Haptic only';

  @override
  String get validationLabFeedbackAudioAndHaptic => 'Audio and Haptic';

  @override
  String get validationLabFeedbackRun => 'Run feedback probe';

  @override
  String get validationLabFeedbackIdle => 'Probe ready';

  @override
  String get validationLabFeedbackRunning => 'Probe running';

  @override
  String get validationLabFeedbackCompleted => 'Probe completed';

  @override
  String get validationLabFeedbackFailed => 'Probe failed';

  @override
  String get validationLabApiTitle => 'HTTP response performance probe';

  @override
  String get validationLabApiDescription =>
      'Call the local strict mock API and separate asynchronous wait, response transform, and generated model conversion time.';

  @override
  String get validationLabApiBaseUrl => 'Mock API base URL';

  @override
  String get validationLabApiPayload => 'Response payload';

  @override
  String get validationLabApiGzip => 'Use gzip response';

  @override
  String get validationLabApiDelay => 'Server delay';

  @override
  String get validationLabApiRun => 'Run HTTP probe';

  @override
  String get validationLabApiIdle => 'HTTP probe ready';

  @override
  String get validationLabApiRunning => 'HTTP probe running';

  @override
  String get validationLabApiCompleted => 'HTTP probe completed';

  @override
  String get validationLabApiFailed => 'HTTP probe failed. Check the mock API URL and server log.';

  @override
  String validationLabApiResult(int items, int bytes, String totalMs, String waitMs, String decodeMs, String modelMs) {
    return '$items items / $bytes bytes / total $totalMs ms / async wait $waitMs ms / decode $decodeMs ms / model $modelMs ms';
  }

  @override
  String get logoutPendingTitle => 'Discard unsent updates?';

  @override
  String logoutPendingMessage(int count) {
    return '$count unsent updates remain. Signing out will discard them.';
  }

  @override
  String get logoutDiscardAndContinue => 'Discard and sign out';

  @override
  String get logoutQueueError => 'The unsent updates could not be checked or discarded.';

  @override
  String get outboxLabTitle => 'Outbox status';

  @override
  String get outboxLabDescription => 'Inspect and control updates stored for the current login session.';

  @override
  String outboxPendingCount(int count) {
    return 'Pending: $count';
  }

  @override
  String outboxFailedCount(int count) {
    return 'Failed: $count';
  }

  @override
  String get outboxSynchronizing => 'Synchronization in progress';

  @override
  String get outboxIdle => 'Synchronization idle';

  @override
  String get outboxFailedOperations => 'Failed updates';

  @override
  String get outboxNoFailures => 'There are no failed updates.';

  @override
  String outboxOperationSummary(String type, int attempts) {
    return '$type · $attempts attempts';
  }

  @override
  String outboxFailureCode(String code) {
    return 'Failure code: $code';
  }

  @override
  String get outboxRetryOperation => 'Retry update';

  @override
  String get outboxDiscardOperation => 'Discard update';

  @override
  String get outboxDiscardTitle => 'Discard this failed update?';

  @override
  String get outboxDiscardMessage => 'The stored update will be deleted after confirmation.';

  @override
  String get outboxLoadError => 'Outbox status could not be loaded.';

  @override
  String get outboxActionError => 'The outbox operation could not be completed.';

  @override
  String get outboxRecoveryTitle => 'Unsent data recovery';

  @override
  String get outboxRecoveryChecking => 'Checking unsent data';

  @override
  String get outboxRecoveryResetting => 'Quarantining damaged data and rebuilding storage';

  @override
  String get outboxRecoveryCorruptTitle => 'Unsent data could not be read';

  @override
  String get outboxRecoveryCorruptMessage =>
      'The unsent data on this device may be damaged. If retry does not recover it, you can quarantine the data and start with an empty send queue.';

  @override
  String get outboxRecoveryUnavailableTitle => 'Unsent data could not be checked';

  @override
  String get outboxRecoveryUnavailableMessage =>
      'Device storage is temporarily unavailable. Retry later without discarding the data.';

  @override
  String get outboxRecoveryResetFailedTitle => 'Unsent data could not be rebuilt';

  @override
  String get outboxRecoveryResetFailedMessage =>
      'The damaged data was not deleted automatically. Retry or check the device storage.';

  @override
  String get outboxRecoveryReset => 'Quarantine unsent data and rebuild';

  @override
  String get outboxRecoveryResetDialogTitle => 'Discard unsent data?';

  @override
  String get outboxRecoveryResetDialogMessage =>
      'Continuing makes the unsent updates on this device unavailable for sending. Damaged files remain quarantined on the device for investigation and are never deleted or sent automatically.';

  @override
  String get outboxRecoveryResetConfirm => 'Discard and rebuild';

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
