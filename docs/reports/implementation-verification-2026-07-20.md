# 実装・検証レポート（2026-07-20）

## 結論

今回、ホスト上で自動化できるPoC品質ゲート、生成物同期、Outboxのlogout境界、時刻注入を実装・検証した。

## 検証環境

| 項目 | 値 |
| --- | --- |
| Host | Apple Silicon、macOS 26.5.2 (25F84) |
| Flutter | 3.44.6 stable |
| Dart | 3.12.2 stable、macos_arm64 |
| Go | 1.26.5 darwin/arm64 |
| iOS device | iPad／iPhoneをwireless検出。Apple Developer未登録のためDevelopment Certificate／provisioningを準備できず、install前に停止 |

## 今回実装した検証基盤

| 項目 | 実装・証跡 | 状態 |
| --- | --- | --- |
| Outbox logout | in-flight同期の停止完了後に対象ユーザーqueueだけを破棄。cancel／失敗時はsession維持 | blocking senderで確認済み |
| 時刻 | productionの`DateTime.now()`直接参照を除去し、replaceable ClockからUTC instantを生成 | 確認済み |
| Dart analyzer | strict-casts／strict-inference／strict-raw-typesと合意済みlintを有効化 | analyze 0件 |
| l10n | 日英ARB key、locale、placeholder、metadata、空文字、生成Dart同期 | 自動化済み |
| OpenAPI生成 | 入力と生成Dart clientのhash manifest、Go strict server生成差分 | 自動化済み |

## 自動検証結果

`mise run verify:poc`により、以下を一つのgateとして実行する。

- 全workspaceのanalyze
- business app、design system、image recognition、生成API client、Go mock APIのtest
- 生成Dart clientとstrict Go mockの結合test
- Web build
- OpenAPI構造validation
- Dart／Go API生成物同期
- 日英l10nと生成物同期
- repository Codex設定validation

追加のfocused testでは、Outboxのユーザー分離とlogout、固定Clock、画面外validation focus、
202 operation完了待ち、idempotent replayを確認した。

## 未検証／外部条件待ち

| 優先度 | 項目 | 理由／解除条件 |
| --- | --- | --- |
| 高 | iOS音声／Hapticのframe、main thread、Hangs | Apple Developer登録後にDevelopment Team、証明書、provisioning、端末trustを設定。Simulator debug値は代替baselineにしない |
| 解消済み | macOS Flutter profileの依存解決 | 2026-08-23にPatrol 4.9.0へ更新し、4.7.1の`PatrolImpl` Swift module問題を上流修正へ置換。mobile実機profile基準は別途必要 |
| 高 | Android ANR／frame／permission／復帰 | emulator profileは暫定証拠のみ。USB debuggingとADB認可後のPixel 10実機でbaselineを取得 |
| 中 | Auth0 WebView、Crashlytics symbolication | tenant、Firebase、署名、配布credentialを設定 |
| 中 | 本番画像認識SDKのcamera lifecycle／性能 | SDK導入後に実機測定 |
| 低 | local date-time／date-only、通貨型 | 業務API契約とUI要件の具体化待ち |

## 継続実装の優先順

1. USB debuggingとADB認可後にPixel 10実機でnative integrationを検証する。
2. Apple Developer登録後にiOS signingを設定し、iOS実機でnative integrationを検証する。
3. PatrolのmacOS packaging問題を解消するか、Patrolをmobile専用test packageへ分離する。
4. native dev／stg／prodとfnox profileの対応を定義し、組み合わせvalidationを自動化する。
5. Auth0実adapter、Crashlytics adapter、release telemetry正規化を接続する。

未完了項目の詳細とチェック状態は[実装・検証バックログ](../implementation_verification_backlog.md)を参照する。
