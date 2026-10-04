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
  String get workflowSummary => '棚を選択 → 商品をカウント → 確認して送信';

  @override
  String get inventorySelectShelfTitle => '棚を選択';

  @override
  String get inventorySelectShelfDescription => '棚卸する棚を選択してください。';

  @override
  String inventoryShelfLocations(int count) {
    return '$countロケーション';
  }

  @override
  String get inventoryCountingTitle => '商品をカウント';

  @override
  String get inventoryCountingDescription => '商品をスキャンするか、実数量を入力してください。';

  @override
  String inventoryExpectedQuantity(int quantity, String unit) {
    return '予定: $quantity $unit';
  }

  @override
  String get inventoryCountedQuantity => '実数量';

  @override
  String get inventorySimulateScan => 'スキャンを再現';

  @override
  String get inventoryScanTitle => '商品をスキャン';

  @override
  String get inventoryScanFixtureDescription => 'Webプレビュー: 固定のスキャンイベントを再生して認識フローを確認できます。';

  @override
  String get inventoryScanViewport => 'スキャナープレビュー';

  @override
  String get inventoryScanReplayFixture => '次の固定イベントを再生';

  @override
  String get inventoryScanClose => 'スキャナーを閉じる';

  @override
  String get inventoryScanReady => 'スキャンできます';

  @override
  String get inventoryScanPermissionChecking => 'カメラ権限を確認しています…';

  @override
  String get inventoryScanPermissionDenied => 'スキャンにはカメラ権限が必要です。';

  @override
  String get inventoryScanPermissionSettings => 'カメラ権限がブロックされています。システム設定でカメラへのアクセスを許可してください。';

  @override
  String get inventoryScanAccepted => '読み取った商品を加算しました。';

  @override
  String get inventoryScanDuplicate => 'このスキャンイベントは処理済みです。';

  @override
  String get inventoryScanInvalid => 'スキャン結果を読み取れませんでした。';

  @override
  String get inventoryScanUnknown => 'この棚にない商品です。';

  @override
  String get inventoryScanFailure => 'スキャナーが中断されました。閉じて開き直してください。';

  @override
  String get inventoryReviewAction => '棚卸結果を確認';

  @override
  String get inventoryQuantityRequired => 'すべての商品の数量を入力してください。';

  @override
  String get inventoryQuantityInvalidFormat => '数量は整数で入力してください。';

  @override
  String get inventoryQuantityNegative => '数量は0以上で入力してください。';

  @override
  String get inventoryServerQuantityRejected => 'サーバーで数量を受け付けられませんでした。先頭の対象数量を確認して再送してください。';

  @override
  String get inventoryReviewTitle => '棚卸結果の確認';

  @override
  String get inventoryReviewDescription => '送信前に数量を確認してください。';

  @override
  String get inventorySubmit => '棚卸結果を送信';

  @override
  String get inventorySubmitting => '棚卸結果を送信しています';

  @override
  String get inventorySubmitSuccess => '棚卸結果を送信しました。';

  @override
  String get inventorySubmitFailure => '棚卸結果を送信できませんでした。';

  @override
  String get inventorySubmitExpired => '送信結果を確認できません。以前の送信が反映された可能性があります。棚卸データを更新して結果を確認してください。';

  @override
  String get inventorySubmitExpiredExit => 'メニューに戻る';

  @override
  String get inventoryFinish => '棚卸を終了';

  @override
  String get inventoryDiscardTitle => '入力内容を破棄しますか？';

  @override
  String get inventoryDiscardMessage => 'この棚に入力した数量は破棄されます。';

  @override
  String get discard => '破棄';

  @override
  String get cancel => 'キャンセル';

  @override
  String get backToEdit => '編集に戻る';

  @override
  String get tabbedListSearchTitle => '項目一覧';

  @override
  String get tabbedListSearchBack => '戻る';

  @override
  String get tabbedListSearchHint => '項目を検索';

  @override
  String get tabbedListSearchMoreFilters => 'その他の絞り込み';

  @override
  String get tabbedListSearchFilterAll => 'すべて';

  @override
  String get tabbedListSearchFilterActive => '有効';

  @override
  String get tabbedListSearchFilterArchived => 'アーカイブ';

  @override
  String get tabbedListSearchTabRecent => '最近';

  @override
  String get tabbedListSearchTabAssigned => '担当';

  @override
  String get tabbedListSearchTabAll => 'すべて';

  @override
  String get tabbedListSearchReset => '条件をリセット';

  @override
  String get tabbedListSearchApply => '検索条件を適用';

  @override
  String get tabbedListSearchProgress => '進捗';

  @override
  String tabbedListSearchItem(int number) {
    return '項目 $number';
  }

  @override
  String get tabbedListSearchSupportingDescription => '補足説明';

  @override
  String get tabbedListSearchAdditionalDetails => '追加情報';

  @override
  String get acknowledge => 'OK';

  @override
  String get globalAuthenticationExpiredTitle => 'セッションの有効期限が切れました';

  @override
  String get globalAuthenticationExpiredMessage => '続けるには再度ログインしてください。';

  @override
  String get globalMaintenanceTitle => 'メンテナンス中です';

  @override
  String get globalMaintenanceMessage => 'メンテナンスのため一時的にサービスを利用できません。';

  @override
  String get globalForceUpdateTitle => 'アップデートが必要です';

  @override
  String get globalForceUpdateMessage => '続けるには最新版をインストールしてください。';

  @override
  String get globalServiceUnavailableTitle => 'サービスを利用できません';

  @override
  String get globalServiceUnavailableMessage => '一時的にサービスを利用できません。時間をおいて再度お試しください。';

  @override
  String get globalFatalInitializationTitle => 'アプリを起動できませんでした';

  @override
  String get globalFatalInitializationMessage => 'アプリを終了して再度お試しください。';
}
