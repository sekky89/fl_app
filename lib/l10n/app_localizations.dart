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
  /// **'FieldFlow'**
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

  /// No description provided for @inventorySubmitQueued.
  ///
  /// In ja, this message translates to:
  /// **'オフラインのため送信を予約しました。'**
  String get inventorySubmitQueued;

  /// No description provided for @inventorySubmitFailure.
  ///
  /// In ja, this message translates to:
  /// **'棚卸結果を送信できませんでした。'**
  String get inventorySubmitFailure;

  /// No description provided for @inventoryOutboxCapacityExceeded.
  ///
  /// In ja, this message translates to:
  /// **'未送信データの保存上限に達したため送信できません。通信状態を確認してから再試行してください。'**
  String get inventoryOutboxCapacityExceeded;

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

  /// No description provided for @validationLabTitle.
  ///
  /// In ja, this message translates to:
  /// **'Validation Lab'**
  String get validationLabTitle;

  /// No description provided for @largeListLabTitle.
  ///
  /// In ja, this message translates to:
  /// **'大量リスト検証'**
  String get largeListLabTitle;

  /// No description provided for @largeListLabDescription.
  ///
  /// In ja, this message translates to:
  /// **'全行を一度に構築せず、最大10万件の決定的データを読み込んで表示とスクロールを確認します。'**
  String get largeListLabDescription;

  /// No description provided for @largeListLabLoad.
  ///
  /// In ja, this message translates to:
  /// **'選択件数を読み込む'**
  String get largeListLabLoad;

  /// No description provided for @largeListLabJumpToEnd.
  ///
  /// In ja, this message translates to:
  /// **'最終レコードへ移動'**
  String get largeListLabJumpToEnd;

  /// No description provided for @largeListLabIdle.
  ///
  /// In ja, this message translates to:
  /// **'件数を選択して読み込んでください'**
  String get largeListLabIdle;

  /// No description provided for @largeListLabLoading.
  ///
  /// In ja, this message translates to:
  /// **'レコードを読み込んでいます'**
  String get largeListLabLoading;

  /// No description provided for @largeListLabReady.
  ///
  /// In ja, this message translates to:
  /// **'レコードを表示できます'**
  String get largeListLabReady;

  /// No description provided for @largeListLabEndReached.
  ///
  /// In ja, this message translates to:
  /// **'最終レコードへ到達しました'**
  String get largeListLabEndReached;

  /// No description provided for @largeListLabEndNotReached.
  ///
  /// In ja, this message translates to:
  /// **'最終レコードへ未到達です'**
  String get largeListLabEndNotReached;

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

  /// No description provided for @validationLabDescription.
  ///
  /// In ja, this message translates to:
  /// **'次回のログインセッションで使用する決定的fixtureを選択します。進行中の業務データは変化しません。'**
  String get validationLabDescription;

  /// No description provided for @validationLabDataProfile.
  ///
  /// In ja, this message translates to:
  /// **'棚卸データ量'**
  String get validationLabDataProfile;

  /// No description provided for @validationLabDataSource.
  ///
  /// In ja, this message translates to:
  /// **'棚卸データソース'**
  String get validationLabDataSource;

  /// No description provided for @validationLabDataSourceFixture.
  ///
  /// In ja, this message translates to:
  /// **'アプリ内fixture'**
  String get validationLabDataSourceFixture;

  /// No description provided for @validationLabDataSourceMockApi.
  ///
  /// In ja, this message translates to:
  /// **'Strict mock API'**
  String get validationLabDataSourceMockApi;

  /// No description provided for @validationLabWorkflowApiBaseUrl.
  ///
  /// In ja, this message translates to:
  /// **'業務Mock APIのベースURL'**
  String get validationLabWorkflowApiBaseUrl;

  /// No description provided for @validationLabProfileSmall.
  ///
  /// In ja, this message translates to:
  /// **'小規模'**
  String get validationLabProfileSmall;

  /// No description provided for @validationLabProfileMedium.
  ///
  /// In ja, this message translates to:
  /// **'標準'**
  String get validationLabProfileMedium;

  /// No description provided for @validationLabProfileLarge.
  ///
  /// In ja, this message translates to:
  /// **'大量'**
  String get validationLabProfileLarge;

  /// No description provided for @validationLabProfileSummary.
  ///
  /// In ja, this message translates to:
  /// **'{shelves}棚／{products}商品'**
  String validationLabProfileSummary(int shelves, int products);

  /// No description provided for @validationLabSendOutcome.
  ///
  /// In ja, this message translates to:
  /// **'更新送信の振る舞い'**
  String get validationLabSendOutcome;

  /// No description provided for @validationLabSendOnlineSuccess.
  ///
  /// In ja, this message translates to:
  /// **'オンライン成功'**
  String get validationLabSendOnlineSuccess;

  /// No description provided for @validationLabSendOffline.
  ///
  /// In ja, this message translates to:
  /// **'オフライン（後で送信）'**
  String get validationLabSendOffline;

  /// No description provided for @validationLabSendTransientFailure.
  ///
  /// In ja, this message translates to:
  /// **'一時的なサーバー障害'**
  String get validationLabSendTransientFailure;

  /// No description provided for @validationLabSendPessimisticLockConflict.
  ///
  /// In ja, this message translates to:
  /// **'悲観ロック競合（再試行可能）'**
  String get validationLabSendPessimisticLockConflict;

  /// No description provided for @validationLabSendDataConflict.
  ///
  /// In ja, this message translates to:
  /// **'永続的なデータ競合'**
  String get validationLabSendDataConflict;

  /// No description provided for @validationLabSendServerValidation.
  ///
  /// In ja, this message translates to:
  /// **'サーバー数量Validation'**
  String get validationLabSendServerValidation;

  /// No description provided for @validationLabPendingNotice.
  ///
  /// In ja, this message translates to:
  /// **'logout後、次回login時にこの選択を反映します。'**
  String get validationLabPendingNotice;

  /// No description provided for @validationLabFeedbackTitle.
  ///
  /// In ja, this message translates to:
  /// **'スキャナーフィードバック検証'**
  String get validationLabFeedbackTitle;

  /// No description provided for @validationLabFeedbackDescription.
  ///
  /// In ja, this message translates to:
  /// **'決定的なスキャン確定を1回実行し、フィードバック開始までの時間を計測します。'**
  String get validationLabFeedbackDescription;

  /// No description provided for @validationLabFeedbackNone.
  ///
  /// In ja, this message translates to:
  /// **'フィードバックなし'**
  String get validationLabFeedbackNone;

  /// No description provided for @validationLabFeedbackAudioOnly.
  ///
  /// In ja, this message translates to:
  /// **'音声のみ'**
  String get validationLabFeedbackAudioOnly;

  /// No description provided for @validationLabFeedbackHapticOnly.
  ///
  /// In ja, this message translates to:
  /// **'Hapticのみ'**
  String get validationLabFeedbackHapticOnly;

  /// No description provided for @validationLabFeedbackAudioAndHaptic.
  ///
  /// In ja, this message translates to:
  /// **'音声とHaptic'**
  String get validationLabFeedbackAudioAndHaptic;

  /// No description provided for @validationLabFeedbackRun.
  ///
  /// In ja, this message translates to:
  /// **'フィードバック検証を実行'**
  String get validationLabFeedbackRun;

  /// No description provided for @validationLabFeedbackIdle.
  ///
  /// In ja, this message translates to:
  /// **'実行できます'**
  String get validationLabFeedbackIdle;

  /// No description provided for @validationLabFeedbackRunning.
  ///
  /// In ja, this message translates to:
  /// **'実行中'**
  String get validationLabFeedbackRunning;

  /// No description provided for @validationLabFeedbackCompleted.
  ///
  /// In ja, this message translates to:
  /// **'完了'**
  String get validationLabFeedbackCompleted;

  /// No description provided for @validationLabFeedbackFailed.
  ///
  /// In ja, this message translates to:
  /// **'失敗'**
  String get validationLabFeedbackFailed;

  /// No description provided for @validationLabApiTitle.
  ///
  /// In ja, this message translates to:
  /// **'HTTPレスポンス性能検証'**
  String get validationLabApiTitle;

  /// No description provided for @validationLabApiDescription.
  ///
  /// In ja, this message translates to:
  /// **'ローカルのstrict mock APIを呼び出し、非同期待ち、レスポンス変換、生成モデル変換の時間を分離します。'**
  String get validationLabApiDescription;

  /// No description provided for @validationLabApiBaseUrl.
  ///
  /// In ja, this message translates to:
  /// **'Mock APIのベースURL'**
  String get validationLabApiBaseUrl;

  /// No description provided for @validationLabApiPayload.
  ///
  /// In ja, this message translates to:
  /// **'レスポンス量'**
  String get validationLabApiPayload;

  /// No description provided for @validationLabApiGzip.
  ///
  /// In ja, this message translates to:
  /// **'gzipレスポンスを使用'**
  String get validationLabApiGzip;

  /// No description provided for @validationLabApiDelay.
  ///
  /// In ja, this message translates to:
  /// **'サーバー遅延'**
  String get validationLabApiDelay;

  /// No description provided for @validationLabApiRun.
  ///
  /// In ja, this message translates to:
  /// **'HTTP検証を実行'**
  String get validationLabApiRun;

  /// No description provided for @validationLabApiIdle.
  ///
  /// In ja, this message translates to:
  /// **'HTTP検証を実行できます'**
  String get validationLabApiIdle;

  /// No description provided for @validationLabApiRunning.
  ///
  /// In ja, this message translates to:
  /// **'HTTP検証を実行中'**
  String get validationLabApiRunning;

  /// No description provided for @validationLabApiCompleted.
  ///
  /// In ja, this message translates to:
  /// **'HTTP検証が完了しました'**
  String get validationLabApiCompleted;

  /// No description provided for @validationLabApiFailed.
  ///
  /// In ja, this message translates to:
  /// **'HTTP検証に失敗しました。Mock APIのURLとサーバーログを確認してください。'**
  String get validationLabApiFailed;

  /// No description provided for @validationLabApiResult.
  ///
  /// In ja, this message translates to:
  /// **'{items}件／{bytes} bytes／全体 {totalMs} ms／非同期待ち {waitMs} ms／decode {decodeMs} ms／model {modelMs} ms'**
  String validationLabApiResult(int items, int bytes, String totalMs, String waitMs, String decodeMs, String modelMs);

  /// No description provided for @logoutPendingTitle.
  ///
  /// In ja, this message translates to:
  /// **'未送信の更新を破棄しますか？'**
  String get logoutPendingTitle;

  /// No description provided for @logoutPendingMessage.
  ///
  /// In ja, this message translates to:
  /// **'未送信の更新が{count}件あります。ログアウトすると破棄されます。'**
  String logoutPendingMessage(int count);

  /// No description provided for @logoutDiscardAndContinue.
  ///
  /// In ja, this message translates to:
  /// **'破棄してログアウト'**
  String get logoutDiscardAndContinue;

  /// No description provided for @logoutQueueError.
  ///
  /// In ja, this message translates to:
  /// **'未送信の更新を確認または破棄できませんでした。'**
  String get logoutQueueError;

  /// No description provided for @outboxLabTitle.
  ///
  /// In ja, this message translates to:
  /// **'Outbox状態'**
  String get outboxLabTitle;

  /// No description provided for @outboxLabDescription.
  ///
  /// In ja, this message translates to:
  /// **'現在のログインセッションに保存された更新を確認、操作できます。'**
  String get outboxLabDescription;

  /// No description provided for @outboxPendingCount.
  ///
  /// In ja, this message translates to:
  /// **'送信待ち: {count}件'**
  String outboxPendingCount(int count);

  /// No description provided for @outboxFailedCount.
  ///
  /// In ja, this message translates to:
  /// **'失敗: {count}件'**
  String outboxFailedCount(int count);

  /// No description provided for @outboxSynchronizing.
  ///
  /// In ja, this message translates to:
  /// **'同期中'**
  String get outboxSynchronizing;

  /// No description provided for @outboxIdle.
  ///
  /// In ja, this message translates to:
  /// **'同期停止中'**
  String get outboxIdle;

  /// No description provided for @outboxFailedOperations.
  ///
  /// In ja, this message translates to:
  /// **'失敗した更新'**
  String get outboxFailedOperations;

  /// No description provided for @outboxNoFailures.
  ///
  /// In ja, this message translates to:
  /// **'失敗した更新はありません。'**
  String get outboxNoFailures;

  /// No description provided for @outboxOperationSummary.
  ///
  /// In ja, this message translates to:
  /// **'{type}・試行{attempts}回'**
  String outboxOperationSummary(String type, int attempts);

  /// No description provided for @outboxFailureCode.
  ///
  /// In ja, this message translates to:
  /// **'失敗コード: {code}'**
  String outboxFailureCode(String code);

  /// No description provided for @outboxRetryOperation.
  ///
  /// In ja, this message translates to:
  /// **'更新を再試行'**
  String get outboxRetryOperation;

  /// No description provided for @outboxDiscardOperation.
  ///
  /// In ja, this message translates to:
  /// **'更新を破棄'**
  String get outboxDiscardOperation;

  /// No description provided for @outboxDiscardTitle.
  ///
  /// In ja, this message translates to:
  /// **'失敗した更新を破棄しますか？'**
  String get outboxDiscardTitle;

  /// No description provided for @outboxDiscardMessage.
  ///
  /// In ja, this message translates to:
  /// **'確認すると保存された更新を削除します。'**
  String get outboxDiscardMessage;

  /// No description provided for @outboxLoadError.
  ///
  /// In ja, this message translates to:
  /// **'Outbox状態を読み込めませんでした。'**
  String get outboxLoadError;

  /// No description provided for @outboxActionError.
  ///
  /// In ja, this message translates to:
  /// **'Outboxの操作を完了できませんでした。'**
  String get outboxActionError;

  /// No description provided for @outboxRecoveryTitle.
  ///
  /// In ja, this message translates to:
  /// **'未送信データの復旧'**
  String get outboxRecoveryTitle;

  /// No description provided for @outboxRecoveryChecking.
  ///
  /// In ja, this message translates to:
  /// **'未送信データを確認しています'**
  String get outboxRecoveryChecking;

  /// No description provided for @outboxRecoveryResetting.
  ///
  /// In ja, this message translates to:
  /// **'破損したデータを隔離して再構築しています'**
  String get outboxRecoveryResetting;

  /// No description provided for @outboxRecoveryCorruptTitle.
  ///
  /// In ja, this message translates to:
  /// **'未送信データを読み込めません'**
  String get outboxRecoveryCorruptTitle;

  /// No description provided for @outboxRecoveryCorruptMessage.
  ///
  /// In ja, this message translates to:
  /// **'端末内の未送信データが破損している可能性があります。再試行しても復旧しない場合は、データを隔離して空の送信キューへ戻せます。'**
  String get outboxRecoveryCorruptMessage;

  /// No description provided for @outboxRecoveryUnavailableTitle.
  ///
  /// In ja, this message translates to:
  /// **'未送信データを確認できません'**
  String get outboxRecoveryUnavailableTitle;

  /// No description provided for @outboxRecoveryUnavailableMessage.
  ///
  /// In ja, this message translates to:
  /// **'端末ストレージを一時的に利用できません。データを破棄せず、時間をおいて再試行してください。'**
  String get outboxRecoveryUnavailableMessage;

  /// No description provided for @outboxRecoveryResetFailedTitle.
  ///
  /// In ja, this message translates to:
  /// **'未送信データを再構築できませんでした'**
  String get outboxRecoveryResetFailedTitle;

  /// No description provided for @outboxRecoveryResetFailedMessage.
  ///
  /// In ja, this message translates to:
  /// **'破損したデータは自動削除されていません。再試行するか、端末ストレージを確認してください。'**
  String get outboxRecoveryResetFailedMessage;

  /// No description provided for @outboxRecoveryReset.
  ///
  /// In ja, this message translates to:
  /// **'未送信データを隔離して再構築'**
  String get outboxRecoveryReset;

  /// No description provided for @outboxRecoveryResetDialogTitle.
  ///
  /// In ja, this message translates to:
  /// **'未送信データを破棄しますか？'**
  String get outboxRecoveryResetDialogTitle;

  /// No description provided for @outboxRecoveryResetDialogMessage.
  ///
  /// In ja, this message translates to:
  /// **'続行すると、この端末の未送信更新は送信できなくなります。破損ファイルは自動削除や自動送信をせず、調査用として端末内に隔離されます。'**
  String get outboxRecoveryResetDialogMessage;

  /// No description provided for @outboxRecoveryResetConfirm.
  ///
  /// In ja, this message translates to:
  /// **'破棄して再構築'**
  String get outboxRecoveryResetConfirm;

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
