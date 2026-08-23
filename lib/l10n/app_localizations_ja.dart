// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'FieldFlow';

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
  String get inventorySubmitQueued => 'オフラインのため送信を予約しました。';

  @override
  String get inventorySubmitFailure => '棚卸結果を送信できませんでした。';

  @override
  String get inventoryOutboxCapacityExceeded => '未送信データの保存上限に達したため送信できません。通信状態を確認してから再試行してください。';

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
  String get validationLabTitle => 'Validation Lab';

  @override
  String get largeListLabTitle => '大量リスト検証';

  @override
  String get largeListLabDescription => '全行を一度に構築せず、最大10万件の決定的データを読み込んで表示とスクロールを確認します。';

  @override
  String get largeListLabLoad => '選択件数を読み込む';

  @override
  String get largeListLabJumpToEnd => '最終レコードへ移動';

  @override
  String get largeListLabIdle => '件数を選択して読み込んでください';

  @override
  String get largeListLabLoading => 'レコードを読み込んでいます';

  @override
  String get largeListLabReady => 'レコードを表示できます';

  @override
  String get largeListLabEndReached => '最終レコードへ到達しました';

  @override
  String get largeListLabEndNotReached => '最終レコードへ未到達です';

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
  String get validationLabDescription => '次回のログインセッションで使用する決定的fixtureを選択します。進行中の業務データは変化しません。';

  @override
  String get validationLabDataProfile => '棚卸データ量';

  @override
  String get validationLabDataSource => '棚卸データソース';

  @override
  String get validationLabDataSourceFixture => 'アプリ内fixture';

  @override
  String get validationLabDataSourceMockApi => 'Strict mock API';

  @override
  String get validationLabWorkflowApiBaseUrl => '業務Mock APIのベースURL';

  @override
  String get validationLabProfileSmall => '小規模';

  @override
  String get validationLabProfileMedium => '標準';

  @override
  String get validationLabProfileLarge => '大量';

  @override
  String validationLabProfileSummary(int shelves, int products) {
    return '$shelves棚／$products商品';
  }

  @override
  String get validationLabSendOutcome => '更新送信の振る舞い';

  @override
  String get validationLabSendOnlineSuccess => 'オンライン成功';

  @override
  String get validationLabSendOffline => 'オフライン（後で送信）';

  @override
  String get validationLabSendTransientFailure => '一時的なサーバー障害';

  @override
  String get validationLabSendPessimisticLockConflict => '悲観ロック競合（再試行可能）';

  @override
  String get validationLabSendDataConflict => '永続的なデータ競合';

  @override
  String get validationLabSendServerValidation => 'サーバー数量Validation';

  @override
  String get validationLabPendingNotice => 'logout後、次回login時にこの選択を反映します。';

  @override
  String get validationLabFeedbackTitle => 'スキャナーフィードバック検証';

  @override
  String get validationLabFeedbackDescription => '決定的なスキャン確定を1回実行し、フィードバック開始までの時間を計測します。';

  @override
  String get validationLabFeedbackNone => 'フィードバックなし';

  @override
  String get validationLabFeedbackAudioOnly => '音声のみ';

  @override
  String get validationLabFeedbackHapticOnly => 'Hapticのみ';

  @override
  String get validationLabFeedbackAudioAndHaptic => '音声とHaptic';

  @override
  String get validationLabFeedbackRun => 'フィードバック検証を実行';

  @override
  String get validationLabFeedbackIdle => '実行できます';

  @override
  String get validationLabFeedbackRunning => '実行中';

  @override
  String get validationLabFeedbackCompleted => '完了';

  @override
  String get validationLabFeedbackFailed => '失敗';

  @override
  String get validationLabApiTitle => 'HTTPレスポンス性能検証';

  @override
  String get validationLabApiDescription => 'ローカルのstrict mock APIを呼び出し、非同期待ち、レスポンス変換、生成モデル変換の時間を分離します。';

  @override
  String get validationLabApiBaseUrl => 'Mock APIのベースURL';

  @override
  String get validationLabApiPayload => 'レスポンス量';

  @override
  String get validationLabApiGzip => 'gzipレスポンスを使用';

  @override
  String get validationLabApiDelay => 'サーバー遅延';

  @override
  String get validationLabApiRun => 'HTTP検証を実行';

  @override
  String get validationLabApiIdle => 'HTTP検証を実行できます';

  @override
  String get validationLabApiRunning => 'HTTP検証を実行中';

  @override
  String get validationLabApiCompleted => 'HTTP検証が完了しました';

  @override
  String get validationLabApiFailed => 'HTTP検証に失敗しました。Mock APIのURLとサーバーログを確認してください。';

  @override
  String validationLabApiResult(int items, int bytes, String totalMs, String waitMs, String decodeMs, String modelMs) {
    return '$items件／$bytes bytes／全体 $totalMs ms／非同期待ち $waitMs ms／decode $decodeMs ms／model $modelMs ms';
  }

  @override
  String get logoutPendingTitle => '未送信の更新を破棄しますか？';

  @override
  String logoutPendingMessage(int count) {
    return '未送信の更新が$count件あります。ログアウトすると破棄されます。';
  }

  @override
  String get logoutDiscardAndContinue => '破棄してログアウト';

  @override
  String get logoutQueueError => '未送信の更新を確認または破棄できませんでした。';

  @override
  String get outboxLabTitle => 'Outbox状態';

  @override
  String get outboxLabDescription => '現在のログインセッションに保存された更新を確認、操作できます。';

  @override
  String outboxPendingCount(int count) {
    return '送信待ち: $count件';
  }

  @override
  String outboxFailedCount(int count) {
    return '失敗: $count件';
  }

  @override
  String get outboxSynchronizing => '同期中';

  @override
  String get outboxIdle => '同期停止中';

  @override
  String get outboxFailedOperations => '失敗した更新';

  @override
  String get outboxNoFailures => '失敗した更新はありません。';

  @override
  String outboxOperationSummary(String type, int attempts) {
    return '$type・試行$attempts回';
  }

  @override
  String outboxFailureCode(String code) {
    return '失敗コード: $code';
  }

  @override
  String get outboxRetryOperation => '更新を再試行';

  @override
  String get outboxDiscardOperation => '更新を破棄';

  @override
  String get outboxDiscardTitle => '失敗した更新を破棄しますか？';

  @override
  String get outboxDiscardMessage => '確認すると保存された更新を削除します。';

  @override
  String get outboxLoadError => 'Outbox状態を読み込めませんでした。';

  @override
  String get outboxActionError => 'Outboxの操作を完了できませんでした。';

  @override
  String get outboxRecoveryTitle => '未送信データの復旧';

  @override
  String get outboxRecoveryChecking => '未送信データを確認しています';

  @override
  String get outboxRecoveryResetting => '破損したデータを隔離して再構築しています';

  @override
  String get outboxRecoveryCorruptTitle => '未送信データを読み込めません';

  @override
  String get outboxRecoveryCorruptMessage => '端末内の未送信データが破損している可能性があります。再試行しても復旧しない場合は、データを隔離して空の送信キューへ戻せます。';

  @override
  String get outboxRecoveryUnavailableTitle => '未送信データを確認できません';

  @override
  String get outboxRecoveryUnavailableMessage => '端末ストレージを一時的に利用できません。データを破棄せず、時間をおいて再試行してください。';

  @override
  String get outboxRecoveryResetFailedTitle => '未送信データを再構築できませんでした';

  @override
  String get outboxRecoveryResetFailedMessage => '破損したデータは自動削除されていません。再試行するか、端末ストレージを確認してください。';

  @override
  String get outboxRecoveryReset => '未送信データを隔離して再構築';

  @override
  String get outboxRecoveryResetDialogTitle => '未送信データを破棄しますか？';

  @override
  String get outboxRecoveryResetDialogMessage => '続行すると、この端末の未送信更新は送信できなくなります。破損ファイルは自動削除や自動送信をせず、調査用として端末内に隔離されます。';

  @override
  String get outboxRecoveryResetConfirm => '破棄して再構築';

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
