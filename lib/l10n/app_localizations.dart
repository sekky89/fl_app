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

  /// No description provided for @logoutFailed.
  ///
  /// In ja, this message translates to:
  /// **'ログアウトできませんでした。もう一度お試しください。'**
  String get logoutFailed;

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

  /// No description provided for @logisticsRetryLoading.
  ///
  /// In ja, this message translates to:
  /// **'読み込みを再試行'**
  String get logisticsRetryLoading;

  /// No description provided for @logisticsPartner.
  ///
  /// In ja, this message translates to:
  /// **'取引先'**
  String get logisticsPartner;

  /// No description provided for @logisticsOffice.
  ///
  /// In ja, this message translates to:
  /// **'事業所'**
  String get logisticsOffice;

  /// No description provided for @logisticsDeliveryDestination.
  ///
  /// In ja, this message translates to:
  /// **'配送先'**
  String get logisticsDeliveryDestination;

  /// No description provided for @logisticsContainerSorting.
  ///
  /// In ja, this message translates to:
  /// **'容器仕分'**
  String get logisticsContainerSorting;

  /// No description provided for @logisticsShowItems.
  ///
  /// In ja, this message translates to:
  /// **'商品一覧を表示'**
  String get logisticsShowItems;

  /// No description provided for @logisticsNoItemsToDisplaySelectFilters.
  ///
  /// In ja, this message translates to:
  /// **'条件を選択して商品一覧を表示してください。対象がない場合は一覧が空になります。'**
  String get logisticsNoItemsToDisplaySelectFilters;

  /// No description provided for @logisticsSearchItems.
  ///
  /// In ja, this message translates to:
  /// **'商品検索'**
  String get logisticsSearchItems;

  /// No description provided for @logisticsReturnToTheItemListAnd.
  ///
  /// In ja, this message translates to:
  /// **'一覧へ戻って商品を選択してください。'**
  String get logisticsReturnToTheItemListAnd;

  /// No description provided for @logisticsPlanned.
  ///
  /// In ja, this message translates to:
  /// **'予定'**
  String get logisticsPlanned;

  /// No description provided for @logisticsUpstreamReceivingWorkOrder.
  ///
  /// In ja, this message translates to:
  /// **'対応する入荷作業指示'**
  String get logisticsUpstreamReceivingWorkOrder;

  /// No description provided for @logisticsPrepareWork.
  ///
  /// In ja, this message translates to:
  /// **'作業指示を準備'**
  String get logisticsPrepareWork;

  /// No description provided for @logisticsCopies.
  ///
  /// In ja, this message translates to:
  /// **'印刷枚数'**
  String get logisticsCopies;

  /// No description provided for @logisticsPrintLabel.
  ///
  /// In ja, this message translates to:
  /// **'ラベルを印刷'**
  String get logisticsPrintLabel;

  /// No description provided for @logisticsQuantityCompleted.
  ///
  /// In ja, this message translates to:
  /// **'実績数量'**
  String get logisticsQuantityCompleted;

  /// No description provided for @logisticsStockOwner.
  ///
  /// In ja, this message translates to:
  /// **'荷主'**
  String get logisticsStockOwner;

  /// No description provided for @logisticsLot.
  ///
  /// In ja, this message translates to:
  /// **'ロット'**
  String get logisticsLot;

  /// No description provided for @logisticsCreateUnnamedLot.
  ///
  /// In ja, this message translates to:
  /// **'無名ロットを新規作成'**
  String get logisticsCreateUnnamedLot;

  /// No description provided for @logisticsStockStatus.
  ///
  /// In ja, this message translates to:
  /// **'在庫状態'**
  String get logisticsStockStatus;

  /// No description provided for @logisticsSourceLocation.
  ///
  /// In ja, this message translates to:
  /// **'移動元ロケーション'**
  String get logisticsSourceLocation;

  /// No description provided for @logisticsDestinationLocation.
  ///
  /// In ja, this message translates to:
  /// **'移動先ロケーション'**
  String get logisticsDestinationLocation;

  /// No description provided for @logisticsContainerIdentifier.
  ///
  /// In ja, this message translates to:
  /// **'容器識別コード'**
  String get logisticsContainerIdentifier;

  /// No description provided for @logisticsLoadMatchingReservations.
  ///
  /// In ja, this message translates to:
  /// **'対応する引当を表示'**
  String get logisticsLoadMatchingReservations;

  /// No description provided for @logisticsReservationWhenReserved.
  ///
  /// In ja, this message translates to:
  /// **'引当（引当済みの場合に指定）'**
  String get logisticsReservationWhenReserved;

  /// No description provided for @logisticsItemQuantityAndDeliveryDestinationChecked.
  ///
  /// In ja, this message translates to:
  /// **'商品・数量・配送先を確認しました'**
  String get logisticsItemQuantityAndDeliveryDestinationChecked;

  /// No description provided for @logisticsShipmentCheckIsRequired.
  ///
  /// In ja, this message translates to:
  /// **'出荷チェックが必要です。'**
  String get logisticsShipmentCheckIsRequired;

  /// No description provided for @logisticsConfirmResult.
  ///
  /// In ja, this message translates to:
  /// **'実績を確定'**
  String get logisticsConfirmResult;

  /// No description provided for @logisticsRefreshStock.
  ///
  /// In ja, this message translates to:
  /// **'在庫を更新'**
  String get logisticsRefreshStock;

  /// No description provided for @logisticsOnHandReservedAvailable.
  ///
  /// In ja, this message translates to:
  /// **'現物 / 引当 / 引当可能'**
  String get logisticsOnHandReservedAvailable;

  /// No description provided for @logisticsQuantity.
  ///
  /// In ja, this message translates to:
  /// **'数量'**
  String get logisticsQuantity;

  /// No description provided for @logisticsLoadReservationTargets.
  ///
  /// In ja, this message translates to:
  /// **'引当先を表示'**
  String get logisticsLoadReservationTargets;

  /// No description provided for @logisticsVoucherDetail.
  ///
  /// In ja, this message translates to:
  /// **'伝票明細'**
  String get logisticsVoucherDetail;

  /// No description provided for @logisticsReserveStock.
  ///
  /// In ja, this message translates to:
  /// **'在庫を引当'**
  String get logisticsReserveStock;

  /// No description provided for @logisticsStartInventoryCount.
  ///
  /// In ja, this message translates to:
  /// **'棚卸を開始'**
  String get logisticsStartInventoryCount;

  /// No description provided for @logisticsReservations.
  ///
  /// In ja, this message translates to:
  /// **'引当'**
  String get logisticsReservations;

  /// No description provided for @logisticsConsumed.
  ///
  /// In ja, this message translates to:
  /// **'消化'**
  String get logisticsConsumed;

  /// No description provided for @logisticsReleased.
  ///
  /// In ja, this message translates to:
  /// **'解除済み'**
  String get logisticsReleased;

  /// No description provided for @logisticsRelease.
  ///
  /// In ja, this message translates to:
  /// **'解除'**
  String get logisticsRelease;

  /// No description provided for @logisticsNewReservedQuantity.
  ///
  /// In ja, this message translates to:
  /// **'変更後の引当数量'**
  String get logisticsNewReservedQuantity;

  /// No description provided for @logisticsChangeReservation.
  ///
  /// In ja, this message translates to:
  /// **'引当数量を変更'**
  String get logisticsChangeReservation;

  /// No description provided for @logisticsInventoryCounts.
  ///
  /// In ja, this message translates to:
  /// **'棚卸'**
  String get logisticsInventoryCounts;

  /// No description provided for @logisticsStock.
  ///
  /// In ja, this message translates to:
  /// **'在庫'**
  String get logisticsStock;

  /// No description provided for @logisticsBaselineCounted.
  ///
  /// In ja, this message translates to:
  /// **'帳簿 / 計数'**
  String get logisticsBaselineCounted;

  /// No description provided for @logisticsUncounted.
  ///
  /// In ja, this message translates to:
  /// **'未計数'**
  String get logisticsUncounted;

  /// No description provided for @logisticsApproved.
  ///
  /// In ja, this message translates to:
  /// **'承認済み'**
  String get logisticsApproved;

  /// No description provided for @logisticsDifference.
  ///
  /// In ja, this message translates to:
  /// **'差異'**
  String get logisticsDifference;

  /// No description provided for @logisticsCountedQuantityZeroAllowed.
  ///
  /// In ja, this message translates to:
  /// **'実地数量（ゼロ可）'**
  String get logisticsCountedQuantityZeroAllowed;

  /// No description provided for @logisticsSaveCount.
  ///
  /// In ja, this message translates to:
  /// **'計数結果を保存'**
  String get logisticsSaveCount;

  /// No description provided for @logisticsApproveDifferenceAndAdjustStock.
  ///
  /// In ja, this message translates to:
  /// **'差異を承認して在庫調整'**
  String get logisticsApproveDifferenceAndAdjustStock;

  /// No description provided for @logisticsLoadCsvSettings.
  ///
  /// In ja, this message translates to:
  /// **'CSV設定を表示'**
  String get logisticsLoadCsvSettings;

  /// No description provided for @logisticsNewSetting.
  ///
  /// In ja, this message translates to:
  /// **'新規設定'**
  String get logisticsNewSetting;

  /// No description provided for @logisticsSettingCode.
  ///
  /// In ja, this message translates to:
  /// **'設定コード'**
  String get logisticsSettingCode;

  /// No description provided for @logisticsSettingName.
  ///
  /// In ja, this message translates to:
  /// **'設定名称'**
  String get logisticsSettingName;

  /// No description provided for @logisticsVoucherType.
  ///
  /// In ja, this message translates to:
  /// **'伝票種別'**
  String get logisticsVoucherType;

  /// No description provided for @logisticsReceipt.
  ///
  /// In ja, this message translates to:
  /// **'入荷予定'**
  String get logisticsReceipt;

  /// No description provided for @logisticsShipment.
  ///
  /// In ja, this message translates to:
  /// **'出荷予定'**
  String get logisticsShipment;

  /// No description provided for @logisticsPutaway.
  ///
  /// In ja, this message translates to:
  /// **'入庫'**
  String get logisticsPutaway;

  /// No description provided for @logisticsPicking.
  ///
  /// In ja, this message translates to:
  /// **'出庫'**
  String get logisticsPicking;

  /// No description provided for @logisticsSkipInitialRecords.
  ///
  /// In ja, this message translates to:
  /// **'先頭読み飛ばしレコード数'**
  String get logisticsSkipInitialRecords;

  /// No description provided for @logisticsColumnMappingOneBasedColumnNumber.
  ///
  /// In ja, this message translates to:
  /// **'列割当（1始まりの列番号。使用しない項目は空欄）'**
  String get logisticsColumnMappingOneBasedColumnNumber;

  /// No description provided for @logisticsSaveSetting.
  ///
  /// In ja, this message translates to:
  /// **'設定を保存'**
  String get logisticsSaveSetting;

  /// No description provided for @logisticsSelectCsvFile.
  ///
  /// In ja, this message translates to:
  /// **'CSVファイルを選択'**
  String get logisticsSelectCsvFile;

  /// No description provided for @logisticsMaximum2MibAnd200Records.
  ///
  /// In ja, this message translates to:
  /// **'最大2 MiB・200レコード。貼り付け内容はUTF-8で送信します。'**
  String get logisticsMaximum2MibAnd200Records;

  /// No description provided for @logisticsFileEncoding.
  ///
  /// In ja, this message translates to:
  /// **'ファイルの文字コード'**
  String get logisticsFileEncoding;

  /// No description provided for @logisticsCsvFilename.
  ///
  /// In ja, this message translates to:
  /// **'CSVファイル名'**
  String get logisticsCsvFilename;

  /// No description provided for @logisticsCsvContent.
  ///
  /// In ja, this message translates to:
  /// **'CSV内容'**
  String get logisticsCsvContent;

  /// No description provided for @logisticsUploadAndImportCsv.
  ///
  /// In ja, this message translates to:
  /// **'CSVを送信して取り込み'**
  String get logisticsUploadAndImportCsv;

  /// No description provided for @logisticsImport.
  ///
  /// In ja, this message translates to:
  /// **'取込'**
  String get logisticsImport;

  /// No description provided for @logisticsImportFailedCheckTheCsvAnd.
  ///
  /// In ja, this message translates to:
  /// **'取り込みに失敗しました。CSVと列割当を確認してください。'**
  String get logisticsImportFailedCheckTheCsvAnd;

  /// No description provided for @logisticsRefreshImportStatus.
  ///
  /// In ja, this message translates to:
  /// **'取込状態を更新'**
  String get logisticsRefreshImportStatus;

  /// No description provided for @logisticsCheckTheRequiredSelectionsAndQuantity.
  ///
  /// In ja, this message translates to:
  /// **'必要な選択項目と数量を確認してください。'**
  String get logisticsCheckTheRequiredSelectionsAndQuantity;

  /// No description provided for @logisticsTheOperationFailedRetryOrReload.
  ///
  /// In ja, this message translates to:
  /// **'処理に失敗しました。再試行するか、内容が変更された場合は再取得してください。'**
  String get logisticsTheOperationFailedRetryOrReload;

  /// No description provided for @logisticsWorkOrderIsReady.
  ///
  /// In ja, this message translates to:
  /// **'作業指示を準備しました。'**
  String get logisticsWorkOrderIsReady;

  /// No description provided for @logisticsCsvSubmittedCheckImportStatus.
  ///
  /// In ja, this message translates to:
  /// **'CSVを送信しました。取込状態を確認してください。'**
  String get logisticsCsvSubmittedCheckImportStatus;

  /// No description provided for @logisticsSavedSuccessfully.
  ///
  /// In ja, this message translates to:
  /// **'保存しました。'**
  String get logisticsSavedSuccessfully;

  /// No description provided for @logisticsReceiving.
  ///
  /// In ja, this message translates to:
  /// **'入荷'**
  String get logisticsReceiving;

  /// No description provided for @logisticsLabeling.
  ///
  /// In ja, this message translates to:
  /// **'ラベル貼付'**
  String get logisticsLabeling;

  /// No description provided for @logisticsSorting.
  ///
  /// In ja, this message translates to:
  /// **'仕分'**
  String get logisticsSorting;

  /// No description provided for @logisticsShipping.
  ///
  /// In ja, this message translates to:
  /// **'出荷'**
  String get logisticsShipping;

  /// No description provided for @logisticsStockReservationsAndInventoryCounts.
  ///
  /// In ja, this message translates to:
  /// **'在庫・引当・棚卸'**
  String get logisticsStockReservationsAndInventoryCounts;

  /// No description provided for @logisticsCsvSettingsAndImports.
  ///
  /// In ja, this message translates to:
  /// **'CSV設定・取り込み'**
  String get logisticsCsvSettingsAndImports;

  /// No description provided for @logisticsVoucherNumber.
  ///
  /// In ja, this message translates to:
  /// **'伝票番号'**
  String get logisticsVoucherNumber;

  /// No description provided for @logisticsPlannedShipmentDate.
  ///
  /// In ja, this message translates to:
  /// **'出荷予定日'**
  String get logisticsPlannedShipmentDate;

  /// No description provided for @logisticsPlannedReceiptDate.
  ///
  /// In ja, this message translates to:
  /// **'入荷予定日'**
  String get logisticsPlannedReceiptDate;

  /// No description provided for @logisticsPlannedWorkDate.
  ///
  /// In ja, this message translates to:
  /// **'作業予定日'**
  String get logisticsPlannedWorkDate;

  /// No description provided for @logisticsOriginOfficeId.
  ///
  /// In ja, this message translates to:
  /// **'配送元事業所ID'**
  String get logisticsOriginOfficeId;

  /// No description provided for @logisticsDestinationOfficeId.
  ///
  /// In ja, this message translates to:
  /// **'配送先事業所ID'**
  String get logisticsDestinationOfficeId;

  /// No description provided for @logisticsFinalDestinationOfficeId.
  ///
  /// In ja, this message translates to:
  /// **'最終配送先事業所ID'**
  String get logisticsFinalDestinationOfficeId;

  /// No description provided for @logisticsRemarks.
  ///
  /// In ja, this message translates to:
  /// **'備考'**
  String get logisticsRemarks;

  /// No description provided for @logisticsItemVariantId.
  ///
  /// In ja, this message translates to:
  /// **'商品バリエーションID'**
  String get logisticsItemVariantId;

  /// No description provided for @logisticsPackageQuantity.
  ///
  /// In ja, this message translates to:
  /// **'荷姿数量'**
  String get logisticsPackageQuantity;

  /// No description provided for @logisticsLooseQuantity.
  ///
  /// In ja, this message translates to:
  /// **'バラ数量'**
  String get logisticsLooseQuantity;

  /// No description provided for @logisticsUnitsPerPackage.
  ///
  /// In ja, this message translates to:
  /// **'入数'**
  String get logisticsUnitsPerPackage;

  /// No description provided for @logisticsUnitWeight.
  ///
  /// In ja, this message translates to:
  /// **'単位重量'**
  String get logisticsUnitWeight;

  /// No description provided for @logisticsTransactionLineNumber.
  ///
  /// In ja, this message translates to:
  /// **'取引明細番号'**
  String get logisticsTransactionLineNumber;

  /// No description provided for @logisticsLogisticsStockType.
  ///
  /// In ja, this message translates to:
  /// **'物流在庫区分'**
  String get logisticsLogisticsStockType;

  /// No description provided for @logisticsTransactionImportKey.
  ///
  /// In ja, this message translates to:
  /// **'取引取込キー'**
  String get logisticsTransactionImportKey;

  /// No description provided for @logisticsVoucherImportKey.
  ///
  /// In ja, this message translates to:
  /// **'伝票取込キー'**
  String get logisticsVoucherImportKey;

  /// No description provided for @logisticsDetailImportKey.
  ///
  /// In ja, this message translates to:
  /// **'明細取込キー'**
  String get logisticsDetailImportKey;

  /// No description provided for @logisticsRefreshWorkProgress.
  ///
  /// In ja, this message translates to:
  /// **'作業進捗を再取得'**
  String get logisticsRefreshWorkProgress;

  /// No description provided for @logisticsImportPendingUpload.
  ///
  /// In ja, this message translates to:
  /// **'ファイル送信待ち'**
  String get logisticsImportPendingUpload;

  /// No description provided for @logisticsImportQueued.
  ///
  /// In ja, this message translates to:
  /// **'取り込み待ち'**
  String get logisticsImportQueued;

  /// No description provided for @logisticsImportProcessing.
  ///
  /// In ja, this message translates to:
  /// **'取り込み中'**
  String get logisticsImportProcessing;

  /// No description provided for @logisticsImportCompleted.
  ///
  /// In ja, this message translates to:
  /// **'取り込み完了'**
  String get logisticsImportCompleted;

  /// No description provided for @logisticsImportFailed.
  ///
  /// In ja, this message translates to:
  /// **'取り込み失敗'**
  String get logisticsImportFailed;

  /// No description provided for @logisticsImportUnknown.
  ///
  /// In ja, this message translates to:
  /// **'状態を再取得してください'**
  String get logisticsImportUnknown;

  /// No description provided for @logisticsErrorExecutionConflict.
  ///
  /// In ja, this message translates to:
  /// **'作業順序、予定の残数量、対象在庫と引当を確認してください。作業進捗を再取得してから再試行してください。'**
  String get logisticsErrorExecutionConflict;

  /// No description provided for @logisticsErrorVersionConflict.
  ///
  /// In ja, this message translates to:
  /// **'他の操作で内容が更新されました。最新の内容を再取得し、変更内容を確認してから保存してください。'**
  String get logisticsErrorVersionConflict;

  /// No description provided for @logisticsErrorCountConflict.
  ///
  /// In ja, this message translates to:
  /// **'棚卸の開始後に対象在庫が動きました。最新の在庫を再取得し、対象を選び直して新しい棚卸を開始してください。'**
  String get logisticsErrorCountConflict;

  /// No description provided for @logisticsErrorReservationTransferred.
  ///
  /// In ja, this message translates to:
  /// **'この引当は次の工程へ引き継がれています。数量を変更する場合は現在の引当を解除し、現在の在庫へ引き当て直してください。'**
  String get logisticsErrorReservationTransferred;

  /// No description provided for @logisticsErrorInProgress.
  ///
  /// In ja, this message translates to:
  /// **'同じ操作を処理中です。しばらく待ってから、内容を変えずに再試行してください。'**
  String get logisticsErrorInProgress;

  /// No description provided for @logisticsErrorExpiredOperation.
  ///
  /// In ja, this message translates to:
  /// **'この操作の再送期限が過ぎました。先の処理が完了している可能性があります。作業進捗・在庫・取込状態を再取得して結果を確認してから、新しい操作を開始してください。'**
  String get logisticsErrorExpiredOperation;

  /// No description provided for @logisticsErrorUnexpected.
  ///
  /// In ja, this message translates to:
  /// **'予期しない問題が発生しました。操作結果を再取得して確認し、問題が続く場合は管理者へ連絡してください。'**
  String get logisticsErrorUnexpected;

  /// No description provided for @logisticsDiscardUnsavedSetting.
  ///
  /// In ja, this message translates to:
  /// **'未保存の設定変更を破棄しますか？'**
  String get logisticsDiscardUnsavedSetting;

  /// No description provided for @logisticsChangeImportScope.
  ///
  /// In ja, this message translates to:
  /// **'設定・ファイル・取込状態をクリアして対象を変更しますか？'**
  String get logisticsChangeImportScope;

  /// No description provided for @logisticsNext.
  ///
  /// In ja, this message translates to:
  /// **'次へ'**
  String get logisticsNext;

  /// No description provided for @logisticsPrintDialogOpened.
  ///
  /// In ja, this message translates to:
  /// **'印刷設定を開きました。ラベリング実績は別途確認してください。'**
  String get logisticsPrintDialogOpened;

  /// No description provided for @logisticsSearchChoices.
  ///
  /// In ja, this message translates to:
  /// **'候補を検索'**
  String get logisticsSearchChoices;

  /// No description provided for @logisticsLabelingUnavailableForContainerSorting.
  ///
  /// In ja, this message translates to:
  /// **'この作業計画はコンテナ仕分のため、仕分ラベルの印刷・ラベリング実績登録はできません。'**
  String get logisticsLabelingUnavailableForContainerSorting;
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
