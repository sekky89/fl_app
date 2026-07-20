import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('ja')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'FieldFlow'**
  String get appTitle;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginTitle;

  /// No description provided for @loginDescription.
  ///
  /// In en, this message translates to:
  /// **'Sign in to load the workflows available to you.'**
  String get loginDescription;

  /// No description provided for @loginAction.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginAction;

  /// No description provided for @loadingSession.
  ///
  /// In en, this message translates to:
  /// **'Loading your workspace'**
  String get loadingSession;

  /// No description provided for @menuTitle.
  ///
  /// In en, this message translates to:
  /// **'Work menu'**
  String get menuTitle;

  /// No description provided for @menuGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String menuGreeting(String name);

  /// No description provided for @menuDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose a workflow to begin.'**
  String get menuDescription;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get logout;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @configurationError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the work configuration.'**
  String get configurationError;

  /// No description provided for @stepOneCaption.
  ///
  /// In en, this message translates to:
  /// **'Step 1 of 2'**
  String get stepOneCaption;

  /// No description provided for @stepTwoCaption.
  ///
  /// In en, this message translates to:
  /// **'Step 2 of 2'**
  String get stepTwoCaption;

  /// No description provided for @itemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No items} =1{1 item} other{{count} items}}'**
  String itemsCount(int count);

  /// No description provided for @emptyList.
  ///
  /// In en, this message translates to:
  /// **'There are no items to display.'**
  String get emptyList;

  /// No description provided for @loadError.
  ///
  /// In en, this message translates to:
  /// **'The list could not be loaded.'**
  String get loadError;

  /// No description provided for @selectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String selectedCount(int count);

  /// No description provided for @previewAction.
  ///
  /// In en, this message translates to:
  /// **'Preview action'**
  String get previewAction;

  /// No description provided for @previewMessage.
  ///
  /// In en, this message translates to:
  /// **'Action execution will be connected after its API contract is finalized.'**
  String get previewMessage;

  /// No description provided for @workflowSummary.
  ///
  /// In en, this message translates to:
  /// **'Select shelf → Count items → Review and submit'**
  String get workflowSummary;

  /// No description provided for @inventorySelectShelfTitle.
  ///
  /// In en, this message translates to:
  /// **'Select a shelf'**
  String get inventorySelectShelfTitle;

  /// No description provided for @inventorySelectShelfDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose the shelf you want to count.'**
  String get inventorySelectShelfDescription;

  /// No description provided for @inventoryShelfLocations.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 location} other{{count} locations}}'**
  String inventoryShelfLocations(int count);

  /// No description provided for @inventoryCountingTitle.
  ///
  /// In en, this message translates to:
  /// **'Count items'**
  String get inventoryCountingTitle;

  /// No description provided for @inventoryCountingDescription.
  ///
  /// In en, this message translates to:
  /// **'Scan an item or enter the counted quantity.'**
  String get inventoryCountingDescription;

  /// No description provided for @inventoryExpectedQuantity.
  ///
  /// In en, this message translates to:
  /// **'Expected: {quantity} {unit}'**
  String inventoryExpectedQuantity(int quantity, String unit);

  /// No description provided for @inventoryCountedQuantity.
  ///
  /// In en, this message translates to:
  /// **'Counted quantity'**
  String get inventoryCountedQuantity;

  /// No description provided for @inventorySimulateScan.
  ///
  /// In en, this message translates to:
  /// **'Simulate scan'**
  String get inventorySimulateScan;

  /// No description provided for @inventoryScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan an item'**
  String get inventoryScanTitle;

  /// No description provided for @inventoryScanFixtureDescription.
  ///
  /// In en, this message translates to:
  /// **'Web preview: replay deterministic scan events to verify the recognition flow.'**
  String get inventoryScanFixtureDescription;

  /// No description provided for @inventoryScanViewport.
  ///
  /// In en, this message translates to:
  /// **'Scanner preview'**
  String get inventoryScanViewport;

  /// No description provided for @inventoryScanReplayFixture.
  ///
  /// In en, this message translates to:
  /// **'Replay next fixture event'**
  String get inventoryScanReplayFixture;

  /// No description provided for @inventoryScanClose.
  ///
  /// In en, this message translates to:
  /// **'Close scanner'**
  String get inventoryScanClose;

  /// No description provided for @inventoryScanReady.
  ///
  /// In en, this message translates to:
  /// **'Scanner ready'**
  String get inventoryScanReady;

  /// No description provided for @inventoryScanAccepted.
  ///
  /// In en, this message translates to:
  /// **'The scanned item was added.'**
  String get inventoryScanAccepted;

  /// No description provided for @inventoryScanDuplicate.
  ///
  /// In en, this message translates to:
  /// **'This scan event was already processed.'**
  String get inventoryScanDuplicate;

  /// No description provided for @inventoryScanInvalid.
  ///
  /// In en, this message translates to:
  /// **'The scan result could not be read.'**
  String get inventoryScanInvalid;

  /// No description provided for @inventoryScanUnknown.
  ///
  /// In en, this message translates to:
  /// **'The scanned item is not on this shelf.'**
  String get inventoryScanUnknown;

  /// No description provided for @inventoryScanFailure.
  ///
  /// In en, this message translates to:
  /// **'The scanner was interrupted. Close and reopen it to retry.'**
  String get inventoryScanFailure;

  /// No description provided for @inventoryReviewAction.
  ///
  /// In en, this message translates to:
  /// **'Review count'**
  String get inventoryReviewAction;

  /// No description provided for @inventoryQuantityRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a quantity for every item.'**
  String get inventoryQuantityRequired;

  /// No description provided for @inventoryQuantityNegative.
  ///
  /// In en, this message translates to:
  /// **'Quantity cannot be negative.'**
  String get inventoryQuantityNegative;

  /// No description provided for @inventoryServerQuantityRejected.
  ///
  /// In en, this message translates to:
  /// **'The server rejected a quantity. Review the first quantity and submit again.'**
  String get inventoryServerQuantityRejected;

  /// No description provided for @inventoryReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review inventory count'**
  String get inventoryReviewTitle;

  /// No description provided for @inventoryReviewDescription.
  ///
  /// In en, this message translates to:
  /// **'Confirm the quantities before submitting.'**
  String get inventoryReviewDescription;

  /// No description provided for @inventorySubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit count'**
  String get inventorySubmit;

  /// No description provided for @inventorySubmitting.
  ///
  /// In en, this message translates to:
  /// **'Submitting inventory count'**
  String get inventorySubmitting;

  /// No description provided for @inventorySubmitSuccess.
  ///
  /// In en, this message translates to:
  /// **'Inventory count submitted.'**
  String get inventorySubmitSuccess;

  /// No description provided for @inventorySubmitQueued.
  ///
  /// In en, this message translates to:
  /// **'You are offline. Submission was queued.'**
  String get inventorySubmitQueued;

  /// No description provided for @inventorySubmitFailure.
  ///
  /// In en, this message translates to:
  /// **'The inventory count could not be submitted.'**
  String get inventorySubmitFailure;

  /// No description provided for @inventoryFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish inventory count'**
  String get inventoryFinish;

  /// No description provided for @inventoryDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard your changes?'**
  String get inventoryDiscardTitle;

  /// No description provided for @inventoryDiscardMessage.
  ///
  /// In en, this message translates to:
  /// **'The quantities entered for this shelf will be discarded.'**
  String get inventoryDiscardMessage;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @backToEdit.
  ///
  /// In en, this message translates to:
  /// **'Back to edit'**
  String get backToEdit;

  /// No description provided for @validationLabTitle.
  ///
  /// In en, this message translates to:
  /// **'Validation Lab'**
  String get validationLabTitle;

  /// No description provided for @validationLabDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose deterministic fixtures for the next login session. The active business flow will not change.'**
  String get validationLabDescription;

  /// No description provided for @validationLabDataProfile.
  ///
  /// In en, this message translates to:
  /// **'Inventory data volume'**
  String get validationLabDataProfile;

  /// No description provided for @validationLabDataSource.
  ///
  /// In en, this message translates to:
  /// **'Inventory data source'**
  String get validationLabDataSource;

  /// No description provided for @validationLabDataSourceFixture.
  ///
  /// In en, this message translates to:
  /// **'In-process fixture'**
  String get validationLabDataSourceFixture;

  /// No description provided for @validationLabDataSourceMockApi.
  ///
  /// In en, this message translates to:
  /// **'Strict mock API'**
  String get validationLabDataSourceMockApi;

  /// No description provided for @validationLabWorkflowApiBaseUrl.
  ///
  /// In en, this message translates to:
  /// **'Workflow mock API base URL'**
  String get validationLabWorkflowApiBaseUrl;

  /// No description provided for @validationLabProfileSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get validationLabProfileSmall;

  /// No description provided for @validationLabProfileMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get validationLabProfileMedium;

  /// No description provided for @validationLabProfileLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get validationLabProfileLarge;

  /// No description provided for @validationLabProfileSummary.
  ///
  /// In en, this message translates to:
  /// **'{shelves} shelves / {products} products'**
  String validationLabProfileSummary(int shelves, int products);

  /// No description provided for @validationLabSendOutcome.
  ///
  /// In en, this message translates to:
  /// **'Update send behavior'**
  String get validationLabSendOutcome;

  /// No description provided for @validationLabSendOnlineSuccess.
  ///
  /// In en, this message translates to:
  /// **'Online success'**
  String get validationLabSendOnlineSuccess;

  /// No description provided for @validationLabSendOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline (queue for later)'**
  String get validationLabSendOffline;

  /// No description provided for @validationLabSendTransientFailure.
  ///
  /// In en, this message translates to:
  /// **'Temporary server failure'**
  String get validationLabSendTransientFailure;

  /// No description provided for @validationLabSendPessimisticLockConflict.
  ///
  /// In en, this message translates to:
  /// **'Pessimistic lock conflict (retryable)'**
  String get validationLabSendPessimisticLockConflict;

  /// No description provided for @validationLabSendDataConflict.
  ///
  /// In en, this message translates to:
  /// **'Permanent data conflict'**
  String get validationLabSendDataConflict;

  /// No description provided for @validationLabSendServerValidation.
  ///
  /// In en, this message translates to:
  /// **'Server quantity validation'**
  String get validationLabSendServerValidation;

  /// No description provided for @validationLabPendingNotice.
  ///
  /// In en, this message translates to:
  /// **'This selection will be applied after logout and the next login.'**
  String get validationLabPendingNotice;

  /// No description provided for @validationLabFeedbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Scanner feedback probe'**
  String get validationLabFeedbackTitle;

  /// No description provided for @validationLabFeedbackDescription.
  ///
  /// In en, this message translates to:
  /// **'Trigger one deterministic scan decision and measure its feedback latency.'**
  String get validationLabFeedbackDescription;

  /// No description provided for @validationLabFeedbackNone.
  ///
  /// In en, this message translates to:
  /// **'No feedback'**
  String get validationLabFeedbackNone;

  /// No description provided for @validationLabFeedbackAudioOnly.
  ///
  /// In en, this message translates to:
  /// **'Audio only'**
  String get validationLabFeedbackAudioOnly;

  /// No description provided for @validationLabFeedbackHapticOnly.
  ///
  /// In en, this message translates to:
  /// **'Haptic only'**
  String get validationLabFeedbackHapticOnly;

  /// No description provided for @validationLabFeedbackAudioAndHaptic.
  ///
  /// In en, this message translates to:
  /// **'Audio and Haptic'**
  String get validationLabFeedbackAudioAndHaptic;

  /// No description provided for @validationLabFeedbackRun.
  ///
  /// In en, this message translates to:
  /// **'Run feedback probe'**
  String get validationLabFeedbackRun;

  /// No description provided for @validationLabFeedbackIdle.
  ///
  /// In en, this message translates to:
  /// **'Probe ready'**
  String get validationLabFeedbackIdle;

  /// No description provided for @validationLabFeedbackRunning.
  ///
  /// In en, this message translates to:
  /// **'Probe running'**
  String get validationLabFeedbackRunning;

  /// No description provided for @validationLabFeedbackCompleted.
  ///
  /// In en, this message translates to:
  /// **'Probe completed'**
  String get validationLabFeedbackCompleted;

  /// No description provided for @validationLabFeedbackFailed.
  ///
  /// In en, this message translates to:
  /// **'Probe failed'**
  String get validationLabFeedbackFailed;

  /// No description provided for @validationLabApiTitle.
  ///
  /// In en, this message translates to:
  /// **'HTTP response performance probe'**
  String get validationLabApiTitle;

  /// No description provided for @validationLabApiDescription.
  ///
  /// In en, this message translates to:
  /// **'Call the local strict mock API and separate asynchronous wait, response transform, and generated model conversion time.'**
  String get validationLabApiDescription;

  /// No description provided for @validationLabApiBaseUrl.
  ///
  /// In en, this message translates to:
  /// **'Mock API base URL'**
  String get validationLabApiBaseUrl;

  /// No description provided for @validationLabApiPayload.
  ///
  /// In en, this message translates to:
  /// **'Response payload'**
  String get validationLabApiPayload;

  /// No description provided for @validationLabApiGzip.
  ///
  /// In en, this message translates to:
  /// **'Use gzip response'**
  String get validationLabApiGzip;

  /// No description provided for @validationLabApiDelay.
  ///
  /// In en, this message translates to:
  /// **'Server delay'**
  String get validationLabApiDelay;

  /// No description provided for @validationLabApiRun.
  ///
  /// In en, this message translates to:
  /// **'Run HTTP probe'**
  String get validationLabApiRun;

  /// No description provided for @validationLabApiIdle.
  ///
  /// In en, this message translates to:
  /// **'HTTP probe ready'**
  String get validationLabApiIdle;

  /// No description provided for @validationLabApiRunning.
  ///
  /// In en, this message translates to:
  /// **'HTTP probe running'**
  String get validationLabApiRunning;

  /// No description provided for @validationLabApiCompleted.
  ///
  /// In en, this message translates to:
  /// **'HTTP probe completed'**
  String get validationLabApiCompleted;

  /// No description provided for @validationLabApiFailed.
  ///
  /// In en, this message translates to:
  /// **'HTTP probe failed. Check the mock API URL and server log.'**
  String get validationLabApiFailed;

  /// No description provided for @validationLabApiResult.
  ///
  /// In en, this message translates to:
  /// **'{items} items / {bytes} bytes / total {totalMs} ms / async wait {waitMs} ms / decode {decodeMs} ms / model {modelMs} ms'**
  String validationLabApiResult(int items, int bytes, String totalMs, String waitMs, String decodeMs, String modelMs);

  /// No description provided for @logoutPendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard unsent updates?'**
  String get logoutPendingTitle;

  /// No description provided for @logoutPendingMessage.
  ///
  /// In en, this message translates to:
  /// **'{count} unsent updates remain. Signing out will discard them.'**
  String logoutPendingMessage(int count);

  /// No description provided for @logoutDiscardAndContinue.
  ///
  /// In en, this message translates to:
  /// **'Discard and sign out'**
  String get logoutDiscardAndContinue;

  /// No description provided for @logoutQueueError.
  ///
  /// In en, this message translates to:
  /// **'The unsent updates could not be checked or discarded.'**
  String get logoutQueueError;

  /// No description provided for @outboxLabTitle.
  ///
  /// In en, this message translates to:
  /// **'Outbox status'**
  String get outboxLabTitle;

  /// No description provided for @outboxLabDescription.
  ///
  /// In en, this message translates to:
  /// **'Inspect and control updates stored for the current login session.'**
  String get outboxLabDescription;

  /// No description provided for @outboxPendingCount.
  ///
  /// In en, this message translates to:
  /// **'Pending: {count}'**
  String outboxPendingCount(int count);

  /// No description provided for @outboxFailedCount.
  ///
  /// In en, this message translates to:
  /// **'Failed: {count}'**
  String outboxFailedCount(int count);

  /// No description provided for @outboxSynchronizing.
  ///
  /// In en, this message translates to:
  /// **'Synchronization in progress'**
  String get outboxSynchronizing;

  /// No description provided for @outboxIdle.
  ///
  /// In en, this message translates to:
  /// **'Synchronization idle'**
  String get outboxIdle;

  /// No description provided for @outboxFailedOperations.
  ///
  /// In en, this message translates to:
  /// **'Failed updates'**
  String get outboxFailedOperations;

  /// No description provided for @outboxNoFailures.
  ///
  /// In en, this message translates to:
  /// **'There are no failed updates.'**
  String get outboxNoFailures;

  /// No description provided for @outboxOperationSummary.
  ///
  /// In en, this message translates to:
  /// **'{type} · {attempts} attempts'**
  String outboxOperationSummary(String type, int attempts);

  /// No description provided for @outboxFailureCode.
  ///
  /// In en, this message translates to:
  /// **'Failure code: {code}'**
  String outboxFailureCode(String code);

  /// No description provided for @outboxRetryOperation.
  ///
  /// In en, this message translates to:
  /// **'Retry update'**
  String get outboxRetryOperation;

  /// No description provided for @outboxDiscardOperation.
  ///
  /// In en, this message translates to:
  /// **'Discard update'**
  String get outboxDiscardOperation;

  /// No description provided for @outboxDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard this failed update?'**
  String get outboxDiscardTitle;

  /// No description provided for @outboxDiscardMessage.
  ///
  /// In en, this message translates to:
  /// **'The stored update will be deleted after confirmation.'**
  String get outboxDiscardMessage;

  /// No description provided for @outboxLoadError.
  ///
  /// In en, this message translates to:
  /// **'Outbox status could not be loaded.'**
  String get outboxLoadError;

  /// No description provided for @outboxActionError.
  ///
  /// In en, this message translates to:
  /// **'The outbox operation could not be completed.'**
  String get outboxActionError;

  /// No description provided for @acknowledge.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get acknowledge;

  /// No description provided for @globalAuthenticationExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Session expired'**
  String get globalAuthenticationExpiredTitle;

  /// No description provided for @globalAuthenticationExpiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Sign in again to continue.'**
  String get globalAuthenticationExpiredMessage;

  /// No description provided for @globalMaintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Maintenance in progress'**
  String get globalMaintenanceTitle;

  /// No description provided for @globalMaintenanceMessage.
  ///
  /// In en, this message translates to:
  /// **'The service is temporarily unavailable due to maintenance.'**
  String get globalMaintenanceMessage;

  /// No description provided for @globalForceUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get globalForceUpdateTitle;

  /// No description provided for @globalForceUpdateMessage.
  ///
  /// In en, this message translates to:
  /// **'Install the latest version to continue.'**
  String get globalForceUpdateMessage;

  /// No description provided for @globalServiceUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Service unavailable'**
  String get globalServiceUnavailableTitle;

  /// No description provided for @globalServiceUnavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'The service is temporarily unavailable. Try again later.'**
  String get globalServiceUnavailableMessage;

  /// No description provided for @globalFatalInitializationTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not start the app'**
  String get globalFatalInitializationTitle;

  /// No description provided for @globalFatalInitializationMessage.
  ///
  /// In en, this message translates to:
  /// **'Close the app and try again.'**
  String get globalFatalInitializationMessage;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'ja'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
