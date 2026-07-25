# ADR 0016: HTTP計測をopt-in専用entrypointで構成する

- Status: Accepted
- Date: 2026-07-26
- Supersedes: なし

## 文脈

HTTP response処理のprofile計測用に、独立した
`apps/http_performance_harness`がAndroid／iOS shell、pubspec、testを所有していた。
計測契約とDio instrumentationを`api_runtime`へ集約した後も、独立appはbusiness appと
同じ生成clientを使うための重複したFlutter project構造を維持していた。

通常のHTTP診断はbusiness appのValidation Labと共通Interceptorで行える。FrameTiming、
event-loop遅延、成果物採取が必要な場合だけ、profile buildへ計測コードを含めればよい。

## 決定

- 独立した`apps/http_performance_harness`を削除する。
- 計測runner、runtime monitor、artifact writerを
  `lib/measurement`へ置く。
- `lib/measurement_main.dart`を計測専用composition rootとし、具象probe factoryと
  runtime monitorをconstructor injectionする。
- 通常の`main.dart`、business composition、route graphからmeasurement sourceを
  importしない。
- 計測buildは`ENABLE_HTTP_MEASUREMENT=true`をcompile-time defineで要求し、
  `mise`からdev native flavorと`fnox` measurement profileを選択する。
- integration targetと専用driverはbusiness appのplatform shellを再利用する。

## 却下案

- 独立Harness appの維持は、未使用時にもworkspace、platform shell、test taskの
  保守を要求する。
- 通常のbusiness entrypointへ計測routeを常時登録する案は、production dependency
  graphへ計測コードを到達させる。
- runtime環境変数だけで切り替える案は、mobile build時のtree shaking境界にならない。

## 帰結

- 通常buildはmeasurement sourceをrootせず、到達不能なDart codeをtree shakingできる。
- profile計測はbusiness appのnative plugin graphを含むため、旧隔離Harnessの値と
  単純比較しない。一方、実際のapp binaryに近いruntime条件を観察できる。
- 独立したAndroid／iOS shellとworkspace memberを保守しない。
- 計測を実行する場合だけ専用entrypoint、compile-time define、fixture profileを選ぶ。

## 検証

- architecture validationで通常appからmeasurement importがないことを確認する。
- host testでentrypointのguardと具象依存注入を確認する。
- `mise run build:http-measurement:android`およびiOS counterpartで専用entrypointをbuildする。
- 実機profile成果物は従来どおりschema、sample数、runtime evidenceを検証する。

## 再評価条件

- business appのnative plugin初期化がHTTP baselineを支配し、隔離baselineを継続的な
  受け入れ基準として再導入する要件が生じた場合。
- Flutterがbuild flavor単位の依存除外を公式に提供し、native plugin graphも
  measurement buildだけから除外できる場合。
