# 実装・検証レポート（2026-07-20）

## 結論

今回、ホスト上で自動化できるPoC品質ゲート、生成物同期、Outboxのlogout境界、時刻注入、HTTP処理の性能境界を
実装・検証した。HTTP性能はDart AOTに加え、Pixel 10 Pro Android emulatorのFlutter profile modeで32条件を各3回、
合計96サンプル取得した。後者はmobile runtime上の暫定証拠だが、emulator固有の描画負荷が支配的であり、
実機のApp Hang／ANR／frame jank／native main-thread blockの合否や最終性能baselineには使用しない。

iOSはApple Developer未登録で実機署名を準備できないため、実機profile計測を保留した。iOS SimulatorはFlutterの
profile mode対象外であるため、debug modeで同じ96サンプルを診断採取した。これは接続、成果物、runtime monitorの
動作確認に限定し、性能baselineには使用しない。

性能の数値、条件、raw dataは
[HTTP応答処理・isolate閾値 計測レポート](http-performance-measurement-2026-07-20.md)を正とする。

## 検証環境

| 項目 | 値 |
| --- | --- |
| Host | Apple Silicon、macOS 26.5.2 (25F84) |
| Flutter | 3.44.6 stable |
| Dart | 3.12.2 stable、macos_arm64 |
| Go | 1.26.5 darwin/arm64 |
| iOS device | iPad／iPhoneをwireless検出。Apple Developer未登録のためDevelopment Certificate／provisioningを準備できず、install前に停止 |
| iOS Simulator | iPhone 17 Simulator／iOS 26.5でdebug diagnostic 96サンプル完走。profile mode非対応 |
| Android device | Pixel 10 Pro emulatorでprofile modeを実行。実機baselineは未取得 |

## 今回実装した検証基盤

| 項目 | 実装・証跡 | 状態 |
| --- | --- | --- |
| HTTP profile入口 | `flutter drive --profile`を使うHTTP性能専用integration-test driverへ分離 | 実装済み |
| HTTP処理分解 | wait、Dio response transform、生成model変換、展開後byte数、isolate対象期待をNDJSON化 | 実装済み |
| Runtime負荷 | event-loop遅延、16／50／100／250 ms超過、測定windowでfilterしたFrameTiming、jank、build／raster最大値 | Android emulator暫定値を取得・実機値未取得 |
| 大量データ | 2,000件のSliver lazy build／disposeと5,000件HTTP responseを自動検証 | 確認済み |
| Outbox logout | in-flight同期の停止完了後に対象ユーザーqueueだけを破棄。cancel／失敗時はsession維持 | blocking senderで確認済み |
| 時刻 | productionの`DateTime.now()`直接参照を除去し、replaceable ClockからUTC instantを生成 | 確認済み |
| Dart analyzer | strict-casts／strict-inference／strict-raw-typesと合意済みlintを有効化 | analyze 0件 |
| l10n | 日英ARB key、locale、placeholder、metadata、空文字、生成Dart同期 | 自動化済み |
| OpenAPI生成 | 入力と生成Dart clientのhash manifest、Go strict server生成差分 | 自動化済み |

## 自動検証結果

`mise run verify:poc`により、以下を一つのgateとして実行する。

- 全workspaceのanalyze
- business app、design system、image recognition、生成API client、Go mock APIのtest
- 生成Dart clientとstrict Go mockの5,000件結合test
- Web build
- OpenAPI構造validation
- Dart／Go API生成物同期
- 日英l10nと生成物同期
- repository Codex設定validation

追加のfocused testでは、Outboxのユーザー分離とlogout、固定Clock、HTTP runtime monitor、画面外validation focus、
202 operation完了待ち、idempotent replayを確認した。

## 性能評価の要点

- 5,000件・展開後約1.77 MBのDio response transform中央値は41.7〜163.1 msだった。この区間はstream消費、
  transport実装による展開、isolate handoff、JSON decodeを含み得るため、JSON decode単体の値ではない。
- OpenAPI生成model変換中央値は43.8〜120.8 msで、background decode後も呼出isolate側のCPUリスクとして残る。
- 注入した250 ms server delayはwait中央値約264〜285 msへ現れ、response transformへ直接加算されなかった。
- 50 KiB thresholdはsmall payloadをmain isolate、large payloadをbackground対象へ分ける暫定値として維持する。
- host AOTの3反復ではthreshold間の分散が大きく、50 KiBと100 KiBの優劣は確定しない。
- Android emulatorのprofile再計測ではprovenance付き96サンプルを取得した。691 frame中662 frameが固定16.667 ms budgetを超え、
  small payloadでも172／172 frameがjank扱いになったため、FrameTimingはharnessの連続描画とemulator負荷に支配されている。
  この値をHTTP処理が誘発したframe dropとは断定しない。
- 24／96サンプルは計測window内の`frameCount`が0だった。`deliveredFrameTimingCount`は別に記録しているが、
  これらのsample単独から「jankなし」または「blockなし」とは判定しない。
- iOS Simulator debugでも96サンプルを取得し、event-loop遅延の最大は127.0 ms、250 ms以上は0件だった。一方で
  786 frame中777 frameが固定16.667 ms budgetを超え、35サンプルは`frameCount=0`だった。debug runtime、Simulator、
  連続描画harnessの影響が大きいため、観測中に250 ms blockを再現しなかったという診断事実以上には解釈しない。

## 未検証／外部条件待ち

| 優先度 | 項目 | 理由／解除条件 |
| --- | --- | --- |
| 高 | iOS HTTP／音声／Hapticのframe、main thread、Hangs | Apple Developer登録後にDevelopment Team、証明書、provisioning、端末trustを設定。Simulator debug値は代替baselineにしない |
| 解消済み | macOS Flutter profileの依存解決 | 2026-08-23にPatrol 4.9.0へ更新し、4.7.1の`PatrolImpl` Swift module問題を上流修正へ置換。mobile実機profile基準は別途必要 |
| 高 | Android ANR／frame／permission／復帰 | emulator profileは暫定証拠のみ。USB debuggingとADB認可後のPixel 10実機でbaselineを取得 |
| 高 | 生成model変換からstate更新、first frameまで | iOS／Android実機profile traceとFrameTimingを取得し、idle/control条件との差分で評価 |
| 中 | gzip wire byte／展開CPUの独立計測 | transport／native metricを追加 |
| 中 | Auth0 WebView、Crashlytics symbolication | tenant、Firebase、署名、配布credentialを設定 |
| 中 | 本番画像認識SDKのcamera lifecycle／性能 | SDK導入後に実機測定 |
| 低 | local date-time／date-only、通貨型 | 業務API契約とUI要件の具体化待ち |

## 継続実装の優先順

1. USB debuggingとADB認可後のPixel 10実機で、同じprofile matrixとidle/control条件を取得する。
2. Apple Developer登録後にiOS signingを設定し、保存済みprofile commandを同一条件で再実行する。
3. PatrolのmacOS packaging問題を解消するか、Patrolをmobile専用test packageへ分離する。
4. native dev／stg／prodとfnox profileの対応を定義し、組み合わせvalidationを自動化する。
5. Auth0実adapter、Crashlytics adapter、release telemetry正規化を接続する。

未完了項目の詳細とチェック状態は[実装・検証バックログ](../implementation_verification_backlog.md)を参照する。
