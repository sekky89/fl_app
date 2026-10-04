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
  /// In ja, this message translates to:
  /// **'Camel'**
  String get appTitle;

  /// No description provided for @loginTitle.
  ///
  /// In ja, this message translates to:
  /// **'おかえりなさい'**
  String get loginTitle;

  /// No description provided for @loginDescription.
  ///
  /// In ja, this message translates to:
  /// **'ログインすると利用可能な業務メニューを読み込みます。'**
  String get loginDescription;

  /// No description provided for @loginAction.
  ///
  /// In ja, this message translates to:
  /// **'ログイン'**
  String get loginAction;

  /// No description provided for @loadingSession.
  ///
  /// In ja, this message translates to:
  /// **'業務情報を読み込んでいます'**
  String get loadingSession;

  /// No description provided for @menuTitle.
  ///
  /// In ja, this message translates to:
  /// **'業務メニュー'**
  String get menuTitle;

  /// No description provided for @menuGreeting.
  ///
  /// In ja, this message translates to:
  /// **'こんにちは、{name}さん'**
  String menuGreeting(String name);

  /// No description provided for @menuDescription.
  ///
  /// In ja, this message translates to:
  /// **'開始する業務を選択してください。'**
  String get menuDescription;

  /// No description provided for @logout.
  ///
  /// In ja, this message translates to:
  /// **'ログアウト'**
  String get logout;

  /// No description provided for @retry.
  ///
  /// In ja, this message translates to:
  /// **'再試行'**
  String get retry;

  /// No description provided for @configurationError.
  ///
  /// In ja, this message translates to:
  /// **'業務設定を読み込めませんでした。'**
  String get configurationError;

  /// No description provided for @stepOneCaption.
  ///
  /// In ja, this message translates to:
  /// **'ステップ 1 / 2'**
  String get stepOneCaption;

  /// No description provided for @stepTwoCaption.
  ///
  /// In ja, this message translates to:
  /// **'ステップ 2 / 2'**
  String get stepTwoCaption;

  /// No description provided for @itemsCount.
  ///
  /// In ja, this message translates to:
  /// **'{count}件'**
  String itemsCount(int count);

  /// No description provided for @emptyList.
  ///
  /// In ja, this message translates to:
  /// **'表示する項目がありません。'**
  String get emptyList;

  /// No description provided for @loadError.
  ///
  /// In ja, this message translates to:
  /// **'一覧を読み込めませんでした。'**
  String get loadError;

  /// No description provided for @selectedCount.
  ///
  /// In ja, this message translates to:
  /// **'{count}件選択中'**
  String selectedCount(int count);

  /// No description provided for @previewAction.
  ///
  /// In ja, this message translates to:
  /// **'アクションを確認'**
  String get previewAction;

  /// No description provided for @previewMessage.
  ///
  /// In ja, this message translates to:
  /// **'実行処理はAPI契約の確定後に接続します。'**
  String get previewMessage;

  /// No description provided for @workflowSummary.
  ///
  /// In ja, this message translates to:
  /// **'棚を選択 → 商品をカウント → 確認して送信'**
  String get workflowSummary;

  /// No description provided for @inventorySelectShelfTitle.
  ///
  /// In ja, this message translates to:
  /// **'棚を選択'**
  String get inventorySelectShelfTitle;

  /// No description provided for @inventorySelectShelfDescription.
  ///
  /// In ja, this message translates to:
  /// **'棚卸する棚を選択してください。'**
  String get inventorySelectShelfDescription;

  /// No description provided for @inventoryShelfLocations.
  ///
  /// In ja, this message translates to:
  /// **'{count}ロケーション'**
  String inventoryShelfLocations(int count);

  /// No description provided for @inventoryCountingTitle.
  ///
  /// In ja, this message translates to:
  /// **'商品をカウント'**
  String get inventoryCountingTitle;

  /// No description provided for @inventoryCountingDescription.
  ///
  /// In ja, this message translates to:
  /// **'商品をスキャンするか、実数量を入力してください。'**
  String get inventoryCountingDescription;

  /// No description provided for @inventoryExpectedQuantity.
  ///
  /// In ja, this message translates to:
  /// **'予定: {quantity} {unit}'**
  String inventoryExpectedQuantity(int quantity, String unit);

  /// No description provided for @inventoryCountedQuantity.
  ///
  /// In ja, this message translates to:
  /// **'実数量'**
  String get inventoryCountedQuantity;

  /// No description provided for @inventorySimulateScan.
  ///
  /// In ja, this message translates to:
  /// **'スキャンを再現'**
  String get inventorySimulateScan;

  /// No description provided for @inventoryScanTitle.
  ///
  /// In ja, this message translates to:
  /// **'商品をスキャン'**
  String get inventoryScanTitle;

  /// No description provided for @inventoryScanFixtureDescription.
  ///
  /// In ja, this message translates to:
  /// **'Webプレビュー: 固定のスキャンイベントを再生して認識フローを確認できます。'**
  String get inventoryScanFixtureDescription;

  /// No description provided for @inventoryScanViewport.
  ///
  /// In ja, this message translates to:
  /// **'スキャナープレビュー'**
  String get inventoryScanViewport;

  /// No description provided for @inventoryScanReplayFixture.
  ///
  /// In ja, this message translates to:
  /// **'次の固定イベントを再生'**
  String get inventoryScanReplayFixture;

  /// No description provided for @inventoryScanClose.
  ///
  /// In ja, this message translates to:
  /// **'スキャナーを閉じる'**
  String get inventoryScanClose;

  /// No description provided for @inventoryScanReady.
  ///
  /// In ja, this message translates to:
  /// **'スキャンできます'**
  String get inventoryScanReady;

  /// No description provided for @inventoryScanPermissionChecking.
  ///
  /// In ja, this message translates to:
  /// **'カメラ権限を確認しています…'**
  String get inventoryScanPermissionChecking;

  /// No description provided for @inventoryScanPermissionDenied.
  ///
  /// In ja, this message translates to:
  /// **'スキャンにはカメラ権限が必要です。'**
  String get inventoryScanPermissionDenied;

  /// No description provided for @inventoryScanPermissionSettings.
  ///
  /// In ja, this message translates to:
  /// **'カメラ権限がブロックされています。システム設定でカメラへのアクセスを許可してください。'**
  String get inventoryScanPermissionSettings;

  /// No description provided for @inventoryScanAccepted.
  ///
  /// In ja, this message translates to:
  /// **'読み取った商品を加算しました。'**
  String get inventoryScanAccepted;

  /// No description provided for @inventoryScanDuplicate.
  ///
  /// In ja, this message translates to:
  /// **'このスキャンイベントは処理済みです。'**
  String get inventoryScanDuplicate;

  /// No description provided for @inventoryScanInvalid.
  ///
  /// In ja, this message translates to:
  /// **'スキャン結果を読み取れませんでした。'**
  String get inventoryScanInvalid;

  /// No description provided for @inventoryScanUnknown.
  ///
  /// In ja, this message translates to:
  /// **'この棚にない商品です。'**
  String get inventoryScanUnknown;

  /// No description provided for @inventoryScanFailure.
  ///
  /// In ja, this message translates to:
  /// **'スキャナーが中断されました。閉じて開き直してください。'**
  String get inventoryScanFailure;

  /// No description provided for @inventoryReviewAction.
  ///
  /// In ja, this message translates to:
  /// **'棚卸結果を確認'**
  String get inventoryReviewAction;

  /// No description provided for @inventoryQuantityRequired.
  ///
  /// In ja, this message translates to:
  /// **'すべての商品の数量を入力してください。'**
  String get inventoryQuantityRequired;

  /// No description provided for @inventoryQuantityInvalidFormat.
  ///
  /// In ja, this message translates to:
  /// **'数量は整数で入力してください。'**
  String get inventoryQuantityInvalidFormat;

  /// No description provided for @inventoryQuantityNegative.
  ///
  /// In ja, this message translates to:
  /// **'数量は0以上で入力してください。'**
  String get inventoryQuantityNegative;

  /// No description provided for @inventoryServerQuantityRejected.
  ///
  /// In ja, this message translates to:
  /// **'サーバーで数量を受け付けられませんでした。先頭の対象数量を確認して再送してください。'**
  String get inventoryServerQuantityRejected;

  /// No description provided for @inventoryReviewTitle.
  ///
  /// In ja, this message translates to:
  /// **'棚卸結果の確認'**
  String get inventoryReviewTitle;

  /// No description provided for @inventoryReviewDescription.
  ///
  /// In ja, this message translates to:
  /// **'送信前に数量を確認してください。'**
  String get inventoryReviewDescription;

  /// No description provided for @inventorySubmit.
  ///
  /// In ja, this message translates to:
  /// **'棚卸結果を送信'**
  String get inventorySubmit;

  /// No description provided for @inventorySubmitting.
  ///
  /// In ja, this message translates to:
  /// **'棚卸結果を送信しています'**
  String get inventorySubmitting;

  /// No description provided for @inventorySubmitSuccess.
  ///
  /// In ja, this message translates to:
  /// **'棚卸結果を送信しました。'**
  String get inventorySubmitSuccess;

  /// No description provided for @inventorySubmitFailure.
  ///
  /// In ja, this message translates to:
  /// **'棚卸結果を送信できませんでした。'**
  String get inventorySubmitFailure;

  /// No description provided for @inventorySubmitExpired.
  ///
  /// In ja, this message translates to:
  /// **'送信結果を確認できません。以前の送信が反映された可能性があります。棚卸データを更新して結果を確認してください。'**
  String get inventorySubmitExpired;

  /// No description provided for @inventorySubmitExpiredExit.
  ///
  /// In ja, this message translates to:
  /// **'メニューに戻る'**
  String get inventorySubmitExpiredExit;

  /// No description provided for @inventoryFinish.
  ///
  /// In ja, this message translates to:
  /// **'棚卸を終了'**
  String get inventoryFinish;

  /// No description provided for @inventoryDiscardTitle.
  ///
  /// In ja, this message translates to:
  /// **'入力内容を破棄しますか？'**
  String get inventoryDiscardTitle;

  /// No description provided for @inventoryDiscardMessage.
  ///
  /// In ja, this message translates to:
  /// **'この棚に入力した数量は破棄されます。'**
  String get inventoryDiscardMessage;

  /// No description provided for @discard.
  ///
  /// In ja, this message translates to:
  /// **'破棄'**
  String get discard;

  /// No description provided for @cancel.
  ///
  /// In ja, this message translates to:
  /// **'キャンセル'**
  String get cancel;

  /// No description provided for @backToEdit.
  ///
  /// In ja, this message translates to:
  /// **'編集に戻る'**
  String get backToEdit;

  /// No description provided for @tabbedListSearchTitle.
  ///
  /// In ja, this message translates to:
  /// **'項目一覧'**
  String get tabbedListSearchTitle;

  /// No description provided for @tabbedListSearchBack.
  ///
  /// In ja, this message translates to:
  /// **'戻る'**
  String get tabbedListSearchBack;

  /// No description provided for @tabbedListSearchHint.
  ///
  /// In ja, this message translates to:
  /// **'項目を検索'**
  String get tabbedListSearchHint;

  /// No description provided for @tabbedListSearchMoreFilters.
  ///
  /// In ja, this message translates to:
  /// **'その他の絞り込み'**
  String get tabbedListSearchMoreFilters;

  /// No description provided for @tabbedListSearchFilterAll.
  ///
  /// In ja, this message translates to:
  /// **'すべて'**
  String get tabbedListSearchFilterAll;

  /// No description provided for @tabbedListSearchFilterActive.
  ///
  /// In ja, this message translates to:
  /// **'有効'**
  String get tabbedListSearchFilterActive;

  /// No description provided for @tabbedListSearchFilterArchived.
  ///
  /// In ja, this message translates to:
  /// **'アーカイブ'**
  String get tabbedListSearchFilterArchived;

  /// No description provided for @tabbedListSearchTabRecent.
  ///
  /// In ja, this message translates to:
  /// **'最近'**
  String get tabbedListSearchTabRecent;

  /// No description provided for @tabbedListSearchTabAssigned.
  ///
  /// In ja, this message translates to:
  /// **'担当'**
  String get tabbedListSearchTabAssigned;

  /// No description provided for @tabbedListSearchTabAll.
  ///
  /// In ja, this message translates to:
  /// **'すべて'**
  String get tabbedListSearchTabAll;

  /// No description provided for @tabbedListSearchReset.
  ///
  /// In ja, this message translates to:
  /// **'条件をリセット'**
  String get tabbedListSearchReset;

  /// No description provided for @tabbedListSearchApply.
  ///
  /// In ja, this message translates to:
  /// **'検索条件を適用'**
  String get tabbedListSearchApply;

  /// No description provided for @tabbedListSearchProgress.
  ///
  /// In ja, this message translates to:
  /// **'進捗'**
  String get tabbedListSearchProgress;

  /// No description provided for @tabbedListSearchItem.
  ///
  /// In ja, this message translates to:
  /// **'項目 {number}'**
  String tabbedListSearchItem(int number);

  /// No description provided for @tabbedListSearchSupportingDescription.
  ///
  /// In ja, this message translates to:
  /// **'補足説明'**
  String get tabbedListSearchSupportingDescription;

  /// No description provided for @tabbedListSearchAdditionalDetails.
  ///
  /// In ja, this message translates to:
  /// **'追加情報'**
  String get tabbedListSearchAdditionalDetails;

  /// No description provided for @acknowledge.
  ///
  /// In ja, this message translates to:
  /// **'OK'**
  String get acknowledge;

  /// No description provided for @globalAuthenticationExpiredTitle.
  ///
  /// In ja, this message translates to:
  /// **'セッションの有効期限が切れました'**
  String get globalAuthenticationExpiredTitle;

  /// No description provided for @globalAuthenticationExpiredMessage.
  ///
  /// In ja, this message translates to:
  /// **'続けるには再度ログインしてください。'**
  String get globalAuthenticationExpiredMessage;

  /// No description provided for @globalMaintenanceTitle.
  ///
  /// In ja, this message translates to:
  /// **'メンテナンス中です'**
  String get globalMaintenanceTitle;

  /// No description provided for @globalMaintenanceMessage.
  ///
  /// In ja, this message translates to:
  /// **'メンテナンスのため一時的にサービスを利用できません。'**
  String get globalMaintenanceMessage;

  /// No description provided for @globalForceUpdateTitle.
  ///
  /// In ja, this message translates to:
  /// **'アップデートが必要です'**
  String get globalForceUpdateTitle;

  /// No description provided for @globalForceUpdateMessage.
  ///
  /// In ja, this message translates to:
  /// **'続けるには最新版をインストールしてください。'**
  String get globalForceUpdateMessage;

  /// No description provided for @globalServiceUnavailableTitle.
  ///
  /// In ja, this message translates to:
  /// **'サービスを利用できません'**
  String get globalServiceUnavailableTitle;

  /// No description provided for @globalServiceUnavailableMessage.
  ///
  /// In ja, this message translates to:
  /// **'一時的にサービスを利用できません。時間をおいて再度お試しください。'**
  String get globalServiceUnavailableMessage;

  /// No description provided for @globalFatalInitializationTitle.
  ///
  /// In ja, this message translates to:
  /// **'アプリを起動できませんでした'**
  String get globalFatalInitializationTitle;

  /// No description provided for @globalFatalInitializationMessage.
  ///
  /// In ja, this message translates to:
  /// **'アプリを終了して再度お試しください。'**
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
