// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Camel';

  @override
  String get loginTitle => 'おかえりなさい';

  @override
  String get loginDescription => 'ログインすると利用可能な業務メニューを読み込みます。';

  @override
  String get loginAction => 'ログイン';

  @override
  String get loadingSession => '業務情報を読み込んでいます';

  @override
  String get menuTitle => '業務メニュー';

  @override
  String menuGreeting(String name) {
    return 'こんにちは、$nameさん';
  }

  @override
  String get menuDescription => '開始する業務を選択してください。';

  @override
  String get logout => 'ログアウト';

  @override
  String get logoutFailed => 'ログアウトできませんでした。もう一度お試しください。';

  @override
  String get retry => '再試行';

  @override
  String get configurationError => '業務設定を読み込めませんでした。';

  @override
  String get stepOneCaption => 'ステップ 1 / 2';

  @override
  String get stepTwoCaption => 'ステップ 2 / 2';

  @override
  String itemsCount(int count) {
    return '$count件';
  }

  @override
  String get emptyList => '表示する項目がありません。';

  @override
  String get loadError => '一覧を読み込めませんでした。';

  @override
  String selectedCount(int count) {
    return '$count件選択中';
  }

  @override
  String get previewAction => 'アクションを確認';

  @override
  String get previewMessage => '実行処理はAPI契約の確定後に接続します。';

  @override
  String get discard => '破棄';

  @override
  String get cancel => 'キャンセル';

  @override
  String get backToEdit => '編集に戻る';

  @override
  String get globalServiceUnavailableTitle => 'サービスを利用できません';

  @override
  String get globalServiceUnavailableMessage => '一時的にサービスを利用できません。時間をおいて再度お試しください。';

  @override
  String get globalFatalInitializationTitle => 'アプリを起動できませんでした';

  @override
  String get globalFatalInitializationMessage => 'アプリを終了して再度お試しください。';

  @override
  String get logisticsRetryLoading => '読み込みを再試行';

  @override
  String get logisticsPartner => '取引先';

  @override
  String get logisticsOffice => '事業所';

  @override
  String get logisticsDeliveryDestination => '配送先';

  @override
  String get logisticsContainerSorting => '容器仕分';

  @override
  String get logisticsShowItems => '商品一覧を表示';

  @override
  String get logisticsNoItemsToDisplaySelectFilters => '条件を選択して商品一覧を表示してください。対象がない場合は一覧が空になります。';

  @override
  String get logisticsSearchItems => '商品検索';

  @override
  String get logisticsReturnToTheItemListAnd => '一覧へ戻って商品を選択してください。';

  @override
  String get logisticsPlanned => '予定';

  @override
  String get logisticsUpstreamReceivingWorkOrder => '対応する入荷作業指示';

  @override
  String get logisticsPrepareWork => '作業指示を準備';

  @override
  String get logisticsCopies => '印刷枚数';

  @override
  String get logisticsPrintLabel => 'ラベルを印刷';

  @override
  String get logisticsQuantityCompleted => '実績数量';

  @override
  String get logisticsStockOwner => '荷主';

  @override
  String get logisticsLot => 'ロット';

  @override
  String get logisticsCreateUnnamedLot => '無名ロットを新規作成';

  @override
  String get logisticsStockStatus => '在庫状態';

  @override
  String get logisticsSourceLocation => '移動元ロケーション';

  @override
  String get logisticsDestinationLocation => '移動先ロケーション';

  @override
  String get logisticsContainerIdentifier => '容器識別コード';

  @override
  String get logisticsLoadMatchingReservations => '対応する引当を表示';

  @override
  String get logisticsReservationWhenReserved => '引当（引当済みの場合に指定）';

  @override
  String get logisticsItemQuantityAndDeliveryDestinationChecked => '商品・数量・配送先を確認しました';

  @override
  String get logisticsShipmentCheckIsRequired => '出荷チェックが必要です。';

  @override
  String get logisticsConfirmResult => '実績を確定';

  @override
  String get logisticsRefreshStock => '在庫を更新';

  @override
  String get logisticsOnHandReservedAvailable => '現物 / 引当 / 引当可能';

  @override
  String get logisticsQuantity => '数量';

  @override
  String get logisticsLoadReservationTargets => '引当先を表示';

  @override
  String get logisticsVoucherDetail => '伝票明細';

  @override
  String get logisticsReserveStock => '在庫を引当';

  @override
  String get logisticsStartInventoryCount => '棚卸を開始';

  @override
  String get logisticsReservations => '引当';

  @override
  String get logisticsConsumed => '消化';

  @override
  String get logisticsReleased => '解除済み';

  @override
  String get logisticsRelease => '解除';

  @override
  String get logisticsNewReservedQuantity => '変更後の引当数量';

  @override
  String get logisticsChangeReservation => '引当数量を変更';

  @override
  String get logisticsInventoryCounts => '棚卸';

  @override
  String get logisticsStock => '在庫';

  @override
  String get logisticsBaselineCounted => '帳簿 / 計数';

  @override
  String get logisticsUncounted => '未計数';

  @override
  String get logisticsApproved => '承認済み';

  @override
  String get logisticsDifference => '差異';

  @override
  String get logisticsCountedQuantityZeroAllowed => '実地数量（ゼロ可）';

  @override
  String get logisticsSaveCount => '計数結果を保存';

  @override
  String get logisticsApproveDifferenceAndAdjustStock => '差異を承認して在庫調整';

  @override
  String get logisticsLoadCsvSettings => 'CSV設定を表示';

  @override
  String get logisticsNewSetting => '新規設定';

  @override
  String get logisticsSettingCode => '設定コード';

  @override
  String get logisticsSettingName => '設定名称';

  @override
  String get logisticsVoucherType => '伝票種別';

  @override
  String get logisticsReceipt => '入荷予定';

  @override
  String get logisticsShipment => '出荷予定';

  @override
  String get logisticsPutaway => '入庫';

  @override
  String get logisticsPicking => '出庫';

  @override
  String get logisticsSkipInitialRecords => '先頭読み飛ばしレコード数';

  @override
  String get logisticsColumnMappingOneBasedColumnNumber => '列割当（1始まりの列番号。使用しない項目は空欄）';

  @override
  String get logisticsSaveSetting => '設定を保存';

  @override
  String get logisticsSelectCsvFile => 'CSVファイルを選択';

  @override
  String get logisticsMaximum2MibAnd200Records => '最大2 MiB・200レコード。貼り付け内容はUTF-8で送信します。';

  @override
  String get logisticsFileEncoding => 'ファイルの文字コード';

  @override
  String get logisticsCsvFilename => 'CSVファイル名';

  @override
  String get logisticsCsvContent => 'CSV内容';

  @override
  String get logisticsUploadAndImportCsv => 'CSVを送信して取り込み';

  @override
  String get logisticsImport => '取込';

  @override
  String get logisticsImportFailedCheckTheCsvAnd => '取り込みに失敗しました。CSVと列割当を確認してください。';

  @override
  String get logisticsRefreshImportStatus => '取込状態を更新';

  @override
  String get logisticsCheckTheRequiredSelectionsAndQuantity => '必要な選択項目と数量を確認してください。';

  @override
  String get logisticsTheOperationFailedRetryOrReload => '処理に失敗しました。再試行するか、内容が変更された場合は再取得してください。';

  @override
  String get logisticsWorkOrderIsReady => '作業指示を準備しました。';

  @override
  String get logisticsCsvSubmittedCheckImportStatus => 'CSVを送信しました。取込状態を確認してください。';

  @override
  String get logisticsSavedSuccessfully => '保存しました。';

  @override
  String get logisticsReceiving => '入荷';

  @override
  String get logisticsLabeling => 'ラベル貼付';

  @override
  String get logisticsSorting => '仕分';

  @override
  String get logisticsShipping => '出荷';

  @override
  String get logisticsStockReservationsAndInventoryCounts => '在庫・引当・棚卸';

  @override
  String get logisticsCsvSettingsAndImports => 'CSV設定・取り込み';

  @override
  String get logisticsVoucherNumber => '伝票番号';

  @override
  String get logisticsPlannedShipmentDate => '出荷予定日';

  @override
  String get logisticsPlannedReceiptDate => '入荷予定日';

  @override
  String get logisticsPlannedWorkDate => '作業予定日';

  @override
  String get logisticsOriginOfficeId => '配送元事業所ID';

  @override
  String get logisticsDestinationOfficeId => '配送先事業所ID';

  @override
  String get logisticsFinalDestinationOfficeId => '最終配送先事業所ID';

  @override
  String get logisticsRemarks => '備考';

  @override
  String get logisticsItemVariantId => '商品バリエーションID';

  @override
  String get logisticsPackageQuantity => '荷姿数量';

  @override
  String get logisticsLooseQuantity => 'バラ数量';

  @override
  String get logisticsUnitsPerPackage => '入数';

  @override
  String get logisticsUnitWeight => '単位重量';

  @override
  String get logisticsTransactionLineNumber => '取引明細番号';

  @override
  String get logisticsLogisticsStockType => '物流在庫区分';

  @override
  String get logisticsTransactionImportKey => '取引取込キー';

  @override
  String get logisticsVoucherImportKey => '伝票取込キー';

  @override
  String get logisticsDetailImportKey => '明細取込キー';

  @override
  String get logisticsRefreshWorkProgress => '作業進捗を再取得';

  @override
  String get logisticsImportPendingUpload => 'ファイル送信待ち';

  @override
  String get logisticsImportQueued => '取り込み待ち';

  @override
  String get logisticsImportProcessing => '取り込み中';

  @override
  String get logisticsImportCompleted => '取り込み完了';

  @override
  String get logisticsImportFailed => '取り込み失敗';

  @override
  String get logisticsImportUnknown => '状態を再取得してください';

  @override
  String get logisticsErrorExecutionConflict => '作業順序、予定の残数量、対象在庫と引当を確認してください。作業進捗を再取得してから再試行してください。';

  @override
  String get logisticsErrorVersionConflict => '他の操作で内容が更新されました。最新の内容を再取得し、変更内容を確認してから保存してください。';

  @override
  String get logisticsErrorCountConflict => '棚卸の開始後に対象在庫が動きました。最新の在庫を再取得し、対象を選び直して新しい棚卸を開始してください。';

  @override
  String get logisticsErrorReservationTransferred => 'この引当は次の工程へ引き継がれています。数量を変更する場合は現在の引当を解除し、現在の在庫へ引き当て直してください。';

  @override
  String get logisticsErrorInProgress => '同じ操作を処理中です。しばらく待ってから、内容を変えずに再試行してください。';

  @override
  String get logisticsErrorExpiredOperation =>
      'この操作の再送期限が過ぎました。先の処理が完了している可能性があります。作業進捗・在庫・取込状態を再取得して結果を確認してから、新しい操作を開始してください。';

  @override
  String get logisticsErrorUnexpected => '予期しない問題が発生しました。操作結果を再取得して確認し、問題が続く場合は管理者へ連絡してください。';

  @override
  String get logisticsDiscardUnsavedSetting => '未保存の設定変更を破棄しますか？';

  @override
  String get logisticsChangeImportScope => '設定・ファイル・取込状態をクリアして対象を変更しますか？';

  @override
  String get logisticsNext => '次へ';

  @override
  String get logisticsPrintDialogOpened => '印刷設定を開きました。ラベリング実績は別途確認してください。';

  @override
  String get logisticsSearchChoices => '候補を検索';

  @override
  String get logisticsLabelingUnavailableForContainerSorting => 'この作業計画はコンテナ仕分のため、仕分ラベルの印刷・ラベリング実績登録はできません。';
}
