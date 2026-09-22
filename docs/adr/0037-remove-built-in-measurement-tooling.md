# ADR 0037: アプリ内の恒常的な計測器を削除する

- Status: Accepted
- Date: 2026-09-22
- Supersedes: ADR 0027のperformance loggerに関する決定

## 文脈

HTTP処理時間、response byte数、Dart Timeline、専用fixtureを収集する計測器は、過去のPoC検証のために追加された。その検証完了後も通常アプリのdebug composition、mock API、テスト、レポートへ実装が残り、現行機能との境界が不明確になっていた。

## 決定

- 専用API client、HTTP timing／byte計測、performance logger、Timeline traceをアプリから削除する。
- 通常のrequest／response／errorを確認するTalker Dio diagnosticsと、型付きエラーログ、Crashlytics連携は維持する。
- OpenAPI mock serverは通常のfixture／エラー応答確認用toolとして維持し、measurement固有のhealth endpoint、大量payload、gzip、delay制御を削除する。
- 過去のHTTP計測レポートと生データ、存在しないentrypointへの参照をrepositoryから削除する。
- 将来性能検証が必要になった場合は、対象、端末、build mode、成功条件を定義した期限付きの検証変更として導入し、通常アプリへ恒常的に残さない。

## 却下案

- 未参照の計測コードだけを削除し、debug時のHTTP計測を残す案は、通常アプリへ計測責務を残し続けるため採用しない。
- 過去の成果物をrepository内へ保管し続ける案は、現行toolとして誤認されるため採用しない。

## 帰結

- debug時もAPI timing、response byte数、Dart Timelineの自動収集は行わない。
- 通常のDioログとエラー観測は維持される。
- mock APIは小規模な決定的fixtureとエラー応答の確認に用途を限定する。

## 検証

- production source、test、mise task、mock API、現行文書にmeasurement固有の実装や参照が残っていないことを検索で確認する。
- 通常API clientのrequest／response／error diagnosticsとdecode失敗ログのテストを維持する。

## 再評価条件

- 実機性能について明確な受入基準を伴う新しい検証要件が確定した場合。
