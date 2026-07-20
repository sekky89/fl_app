# HTTP応答処理・isolate閾値 計測レポート（2026-07-20）

## 結論

- Pixel 10 Pro Android emulatorではFlutter profile modeで32条件を各3回、合計96サンプル取得した。これは
  mobile runtime上でharnessとNDJSON保存経路が動くことの暫定証拠だが、実機性能baselineではない。
- iPad実機のprofile計測は、Apple Developer未登録のためiOS Development Certificate／provisioningを準備できず、
  アプリのcompile前に停止した。iOS SimulatorはFlutter profile mode非対応である。Simulatorのdebug diagnosticは
  96サンプル完走したが、iOSのframe jank、main-thread block、App Hangの合否判定には使用しない。
- macOS Flutter profile計測もPatrol 4.7.1のmacOS Swift module解決失敗で停止した。
- host側の比較証拠として、アプリと同じ生成API client、`MeasuredApiClientFactory`、Dio `FusedTransformer`、strict Go mock APIを
  Dart AOT（macOS arm64）で実行し、32条件を各3回、合計96サンプル計測した。
- 5,000件・約1.77 MBでは、response streamの消費、transport実装による展開、isolate handoff、JSON decodeを
  含み得るDio response transform全体で中央値42〜163 ms、生成model変換で44〜121 msを観測した。
  background isolate対象となる設定でも、生成model変換はHTTP transform後に呼出isolateで実行されるため、
  iOS／Android実機のframe／hang計測を行うまで性能リスクは解消扱いにしない。
- 250 msのserver delayは主に非同期HTTP waitとして分離された。通信待ち自体を250 msのCPU blockと解釈する根拠はなかった。
- Android emulatorでは計測window内の691 frame中662 frameが固定budgetを超えたが、small payloadでも172／172 frameが
  jank扱いだった。連続描画harnessとemulator負荷がbaselineを支配しており、HTTP処理が662 frameのjankを誘発したとは断定できない。

## 100,000件heavy scenarioの追加

最大件数の確認用に`heavy` fixtureを追加した。通常の32条件matrixへは含めず、非gzip・delay 0 ms・isolate無効／51,200 bytesの
2条件だけを各1回実行する専用`profile:http:heavy` taskとした。artifact schema v3では実件数と期待件数、response byte数、
main-isolate event-loop timerの有効観測を完了条件として検証し、FrameTimingが0件の場合は明示的にinconclusiveとして残す。

strict Go mock APIのhost取得では100,000件、先頭`arrival-00001`、末尾`arrival-100000`を確認した。非gzip responseは
35,490,050 bytes、同一host上の`curl`総時間は207.762 msだった。この値はfixture生成・転送経路の疎通確認であり、Flutterの
decode、生成model変換、main isolate、frame性能の評価値ではない。

Android 17 emulatorでdev flavor／Flutter profileの2条件を完走し、100,000件、35,490,050 bytes、成果物2／2 sampleの
完全性を確認した。isolate無効ではtotal 4,368 ms、response transform 2,048 ms、生成model変換近似1,162 ms、
main-isolate event-loop最大遅延1,148 msだった。51,200 bytes thresholdではbackground isolate対象期待となり、total 9,450 ms、
response transform 6,909 ms、生成model変換近似2,131 ms、event-loop最大遅延2,123 msだった。

両条件とも250 ms以上のevent-loop遅延を観測した（無効4回、有効2回）。background isolate対象期待でも生成model変換は
呼出isolate上に残り、emulatorのGC／scheduler／継続描画負荷も含むため、「isolate化すれば100,000件をUI無停止で一括処理できる」
とは評価できない。各1回かつ実機ではないためthreshold間の速度差も優劣判定に使わない。100,000件を単一response・単一state更新で
扱う設計には明確なリスクがあり、pagination／chunking／model変換のisolate化／UIへの段階反映を実機profile traceで比較する必要がある。
最終判定はAndroid／iOS実機profileとnative traceで行い、emulator／Simulator debug値だけではApp Hang／ANR非発生を完了扱いにしない。

Raw data: `data/http-profile-2026-07-20-100k-android-emulator.ndjson`

Metadata: `data/http-profile-2026-07-20-100k-android-emulator.ndjson.metadata.json`

## 計測環境

| 項目 | 値 |
| --- | --- |
| 日時／timezone | 2026-07-20／Asia/Tokyo |
| Working copy | jj change `npvzwqrknykl`（mutable working copy） |
| Base revision | `3abb126d5c69` |
| Flutter | 3.44.6 stable (`ee80f08bbf`) |
| Dart | 3.12.2 stable, macos_arm64 |
| Go | 1.26.5 darwin/arm64 |
| Host | Apple Silicon／macOS 26.5.2 (25F84) |
| 優先実機 | iPad `00008103-000848200EDA001E`／iOS 26.5.2 (23F84)、wireless |
| Mock API | strict Go server、専用port 18082 |
| AOT matrix | payload small／large、gzip false／true、delay 0／250 ms、threshold -1／0／51,200／102,400 bytes |
| 反復 | scenarioごとにwarm-up 1回（記録外）＋記録3回 |

raw結果は [http-profile-2026-07-20-dart-aot-host.ndjson](data/http-profile-2026-07-20-dart-aot-host.ndjson) に保存した。
96行、41,681 bytesで、各行は1回の計測結果である。
Raw schemaの`durationsUs.responseDecode`は既存harnessのfield名だが、値はJSON decode単体ではなく
`Transformer.transformResponse`全体の経過時間である。本レポートでは以降これを`Response transform`と表記する。

Android emulatorのraw結果は
[http-profile-2026-07-20-pixel-10-pro-emulator.ndjson](data/http-profile-2026-07-20-pixel-10-pro-emulator.ndjson) に保存した。
96行、73,181 bytesで、各行は1回のprofile mode計測結果である。

| Android profile項目 | 値 |
| --- | --- |
| 実行環境 | `sdk gphone16k arm64` emulator、Android 17／API 37、60 Hz |
| Build mode | Flutter profile |
| Mock API | strict Go server、host port 18082。ADB reverseでemulatorからhostへ転送 |
| Matrix／反復 | host AOTと同じ32条件、各3回、合計96 sample |
| Artifact | `data/http-profile-2026-07-20-pixel-10-pro-emulator.ndjson`と`.metadata.json` sidecar |
| Revision | `11488734+working-copy` |

device、OS、build mode、measurement fixture、working-copy revision、schema、期待／取得sample数は
`data/http-profile-2026-07-20-pixel-10-pro-emulator.ndjson.metadata.json`へ保存した。APIはADB reverse経由の
`fieldflow-measurement-mock`（schema version 1）へ接続した。

## Android emulator profileの暫定結果

96サンプルすべてでevent-loop probeを1回以上取得し、合計4,365 probeだった。16 ms以上の遅延は97回、50 ms以上は49回、
100 ms以上は2回、250 ms以上は0回、最大値は118,327 usだった。ただしemulator hostのscheduler負荷を分離していないため、
この値だけで実機のmain-thread block／ANR非発生を判定しない。

FrameTimingはcallbackから937 frame deliveryを受け、sampleの計測timestamp windowに691 frameを採用した。そのうち
662 frameが16.667 ms固定budgetを超え、最大frame totalは81,017 usだった。payload別ではsmallが172／172、largeが
490／519 janky frameであり、軽いHTTP条件にも高いjank baselineがある。したがって、現状のFrameTimingは
`fullyLive`で継続描画するharness、emulatorの描画性能、host負荷を強く含む。idle/control runとの差分がない状態では、
HTTP payload、gzip、thresholdのいずれかへjankを帰属させない。

24／96 sampleは計測window内の`frameCount`が0だった。FrameTimingは非同期batchで届きtimestampでfilterされるため、
deliveryが存在しても短いsampleのwindow内にframeが残らない場合がある。これらはframe観測についてinconclusiveであり、
`jankyFrameCount == 0`を「jankなし」または「blockなし」と解釈しない。

## iOS／macOS profile計測の阻害要因

### iPad

実行予定command:

```console
mise run profile:http -- -d 00008103-000848200EDA001E \
  --dart-define=HTTP_PROFILE_BASE_URL=http://192.168.0.106:18082 \
  --dart-define=HTTP_PROFILE_PAYLOADS=small,large \
  --dart-define=HTTP_PROFILE_GZIP=false,true \
  --dart-define=HTTP_PROFILE_DELAYS_MS=0,250 \
  --dart-define=HTTP_PROFILE_THRESHOLDS=-1,0,51200,102400 \
  --dart-define=HTTP_PROFILE_ITERATIONS=3
```

Flutterは次の理由で端末install前に終了した。

```text
No valid code signing certificates were found
No development certificates available to code sign app for device deployment
```

Apple Developer登録後にXcodeへDevelopment Teamを設定し、固有Bundle ID、端末登録、development provisioning、端末側の
certificate trustを完了してから再実行する必要がある。LAN疎通や実行時挙動はこの失敗からは評価できない。

### iOS Simulator

FlutterのiOS Simulatorではprofile modeを実行できない。debug modeの同一harnessは接続、結果schema、機能上の退行を
診断する用途に限って実行した。iPhone 17 Simulator／iOS 26.5、debug、measurement fixtureで32条件を各3回、合計96サンプルが
完走し、raw dataとmetadata sidecarを保存した。debug compiler／runtimeとSimulatorの値を、profile実機の性能値や合否baselineへ
変換しない。

| 指標 | iOS Simulator debug診断値 |
| --- | ---: |
| sample | 96／96 |
| event-loop timer probe | 3,624 |
| event-loop最大遅延 | 127.0 ms |
| 16／50／100／250 ms以上 | 79／11／2／0 |
| 測定window内frame | 786 |
| 固定16.667 ms budget超過frame | 777 |
| `frameCount=0` sample | 35／96 |
| 最大frame total／build／raster | 75.3／28.5／4.0 ms |

250 ms以上のevent-loop遅延は再現しなかった。ただし、ほぼ全frameが固定budgetを超え、35サンプルはframeを取得できていない。
この結果はdebug／Simulatorと常時アニメーションharnessの負荷に支配されており、「iOS実機で250 ms blockがない」ことや
HTTP処理に起因するframe jankを証明しない。実機profileではidle／control条件との差分とnative main-thread traceを併用する。

Raw data: `data/http-debug-2026-07-20-iphone-17-simulator.ndjson`

Metadata: `data/http-debug-2026-07-20-iphone-17-simulator.ndjson.metadata.json`

### macOS Flutter profile

iOS署名に依存しない代替として`-d macos`も試行したが、Runner native buildで停止した。

```text
fatal error: module 'PatrolImpl' not found
GeneratedPluginRegistrant.swift: unable to resolve module dependency: 'patrol'
```

これは計測対象コードの失敗ではなく、Patrol 4.7.1のmacOS plugin packaging／Swift module解決の問題である。ただし、
macOSを開発補助platformとして維持するなら別途修正対象となる。

## 代替AOT計測の事実

以下は各scenario 3回の中央値（ms）。`Wait`はHTTP totalからrequest encodeとresponse transformを引いた近似値、
`Model`は全体からHTTP totalを引いた生成model変換近似値である。

### 5,000件、delay 0 ms

| Gzip | Threshold bytes | Isolate対象期待 | Total | Wait | Response transform | Model |
| --- | ---: | --- | ---: | ---: | ---: | ---: |
| false | -1（無効） | false | 197.2 | 26.2 | 57.7 | 120.8 |
| false | 0（常時） | true | 141.6 | 14.1 | 71.9 | 62.3 |
| false | 51,200 | true | 140.7 | 22.4 | 78.1 | 43.8 |
| false | 102,400 | true | 171.2 | 16.4 | 75.5 | 61.1 |
| true | -1（無効） | false | 149.3 | 29.7 | 54.2 | 70.4 |
| true | 0（常時） | true | 180.2 | 21.7 | 104.9 | 53.6 |
| true | 51,200 | true | 214.4 | 28.9 | 91.4 | 90.3 |
| true | 102,400 | true | 188.9 | 18.4 | 68.6 | 92.3 |

大payloadは`responseBodyBytes`とtransform入力値がいずれも1,770,046 bytesだった。今回のbyte計測はtransport展開後streamを数えるため、
wire上の圧縮量やgzip展開時間を独立計測した値ではない。`gzip=true`との比較をネットワーク圧縮率の評価には使わない。

### 5,000件、delay 250 ms

| Gzip | Threshold bytes | Total | Wait | Response transform | Model |
| --- | ---: | ---: | ---: | ---: | ---: |
| false | -1 | 386.5 | 269.5 | 41.7 | 67.0 |
| false | 0 | 470.1 | 264.3 | 77.3 | 55.9 |
| false | 51,200 | 419.1 | 269.4 | 59.4 | 61.2 |
| false | 102,400 | 404.9 | 280.8 | 55.9 | 63.5 |
| true | -1 | 434.0 | 285.4 | 43.9 | 95.0 |
| true | 0 | 394.6 | 275.3 | 68.4 | 58.7 |
| true | 51,200 | 517.4 | 279.1 | 163.1 | 75.2 |
| true | 102,400 | 447.8 | 271.2 | 98.2 | 70.9 |

注入した250 msはWait中央値の約264〜285 msに現れた。response transform／model値へ250 msが
そのまま加算された形ではない。

### 2件

- 展開後responseは754 bytes（gzip指定時のtransform入力は328 bytes）。
- delay 0 msのTotal中央値は0.44〜1.44 ms、Response transform中央値は0.04〜0.20 msだった。
- threshold 0は2件でもbackground isolate対象期待となる。小payloadではisolate起動・message transferの利益がなく、
  常時isolateを採用する根拠は得られなかった。
- delay 250 msではTotal中央値251.7〜254.6 ms、Wait中央値251.2〜254.4 msで、応答待ちとの分離は安定していた。

## 解釈

1. 51,200 bytesは現時点の妥当な候補として維持する。2件をmain isolate、5,000件をbackground isolateへ振り分ける契約になっている。
   ただし3反復のhost AOT値は分散があり、51,200が102,400より有意に優れるとは確定できない。
2. `backgroundIsolateExpected`はDioの公開threshold条件から導出した期待値であり、isolate実行をtraceから直接観測した値ではない。
3. background isolate化の対象はDio response transformである。計測値はstream消費、展開、isolate handoff、JSON decodeを
   分離していない。生成OpenAPI modelへの変換は別区間であり、5,000件では16.7 msのframe budgetを大きく超える中央値を
   観測した。UIへ一括反映するstate生成も含め、iOS profile traceが必要である。
4. 250 ms通信遅延は非同期waitに分類できたが、これはiOS main run loopが無停止だったことを証明しない。frame monitor／Instruments Hangsで
   `maxEventLoopDelay`、janky frame、main-thread blockを確認して初めてApp Hang／ANR観点を判定できる。
5. gzip条件のwire byte、stream消費、展開CPU、isolate handoff、JSON decodeを独立分解できていない。
   現状の`responseBodyBytes`は展開後bodyの容量監視には有効である。
6. Android emulator profileはmobile runtime上の実行証拠だが、FrameTimingは高いbaseline負荷に支配されている。
   threshold間のUI性能比較にはidle/control runとAndroid実機profile traceが必要である。

## 判定

| 観点 | 判定 | 根拠／次の条件 |
| --- | --- | --- |
| strict mock APIから2件／5,000件取得 | 確認済み（host AOT／Android emulator profile） | 各artifactの全96 sampleで件数一致 |
| strict mock APIから100,000件取得 | 診断確認済み（Android emulator profile） | 2／2 sampleで100,000件・35,490,050 bytes。実機baselineではない |
| 250 ms delayの非同期wait分離 | 確認済み（host AOT） | Wait中央値へ現れ、response transformへ直接混入せず |
| thresholdによる対象選択 | 契約確認済み | smallは0のみ、largeは0／51,200／102,400で対象期待 |
| background isolateの直接実行 | 未確認 | Dart Timeline／VM traceが必要 |
| Android emulator FrameTiming | 暫定・帰属不能 | 662／691 jank、24／96 zero-frame。idle/controlとAndroid実機profileが必要 |
| iOS frame jank／main-thread block | 未確認・高優先 | Apple Developer登録／signing準備後にprofile実機計測。Simulator debugはbaselineにしない |
| App Hang／ANR非発生 | 未確認 | Instruments Hangs／実機traceが必要 |
| 100,000件一括処理のUI無停止 | 未達 | emulatorで最大1.148／2.123秒のevent-loop遅延。pagination／chunking等を要比較 |
| gzip wire量／展開時間 | 未確認 | transport metric追加またはpacket／native traceが必要 |
| JSON decode単体の所要時間 | 未確認 | response transform内を追加計装してstream／展開／handoffと分離する必要あり |
| 51,200 bytesの最終採用 | 暫定 | 複数実機・反復数増加後に判断 |

## 次回の実機計測

1. USB debuggingとADB認可後のPixel 10実機で、idle/controlを含む同一matrixをprofile modeで実行する。
2. Apple Developer登録後にiOS signing／provisioningを準備し、可能ならUSB接続で上記`mise run profile:http`を実行する。
3. warm-up後の反復を最低5回へ増やし、medianに加えてp90／maxを記録する。
4. device／OS、revision、flavor、build mode、mock接続方法をraw NDJSONと同時保存する。
5. Instruments Time Profiler／HangsまたはPerfettoを接続し、response transform、生成model変換、Riverpod state更新からfirst frameまでを
   同一traceで確認する。JSON decode単体が必要な場合はtransform内部を追加計装し、stream消費、展開、isolate handoffから分離する。
6. 音声／Haptic／画像認識同時実行の`feedback_performance_test.dart`は、用途別の成果物driverを用いてprofile実行する。

音声・Haptic計測commandも`flutter test --profile`では動かないため、runbookを`flutter drive --profile`へ修正した。ただし今回のiPadは
同じ署名阻害要因があるため、追加の長時間buildは行わず未計測とした。
