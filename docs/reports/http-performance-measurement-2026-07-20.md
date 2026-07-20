# HTTP応答処理・isolate閾値 計測レポート（2026-07-20）

## 結論

- iPad実機のprofile計測は、アプリのcompile前にiOS Development Certificate／provisioning不足で停止した。このため、
  iOSのframe jank、main-thread block、App Hangは今回未計測であり、合否判定は保留とする。
- macOS Flutter profile計測もPatrol 4.7.1のmacOS Swift module解決失敗で停止した。
- 最も強い代替として、アプリと同じ生成API client、`MeasuredApiClientFactory`、Dio `FusedTransformer`、strict Go mock APIを
  Dart AOT（macOS arm64）で実行し、32条件を各3回、合計96サンプル計測した。
- 5,000件・約1.77 MBでは、response streamの消費、transport実装による展開、isolate handoff、JSON decodeを
  含み得るDio response transform全体で中央値42〜163 ms、生成model変換で44〜121 msを観測した。
  background isolate対象となる設定でも、生成model変換はHTTP transform後に呼出isolateで実行されるため、
  iOS実機のframe／hang計測を行うまで性能リスクは解消扱いにしない。
- 250 msのserver delayは主に非同期HTTP waitとして分離された。通信待ち自体を250 msのCPU blockと解釈する根拠はなかった。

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

## 実機profile計測の阻害要因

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

XcodeへApple ID／Development Teamを設定し、固有Bundle ID、端末登録、development provisioning、端末側のcertificate trustを
完了してから再実行する必要がある。LAN疎通や実行時挙動はこの失敗からは評価できない。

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

## 判定

| 観点 | 判定 | 根拠／次の条件 |
| --- | --- | --- |
| strict mock APIから2件／5,000件取得 | 確認済み（host AOT） | 全96 sampleで件数一致 |
| 250 ms delayの非同期wait分離 | 確認済み（host AOT） | Wait中央値へ現れ、response transformへ直接混入せず |
| thresholdによる対象選択 | 契約確認済み | smallは0のみ、largeは0／51,200／102,400で対象期待 |
| background isolateの直接実行 | 未確認 | Dart Timeline／VM traceが必要 |
| iOS frame jank／main-thread block | 未確認・高優先 | signing復旧後にprofile実機計測 |
| App Hang／ANR非発生 | 未確認 | Instruments Hangs／実機traceが必要 |
| gzip wire量／展開時間 | 未確認 | transport metric追加またはpacket／native traceが必要 |
| JSON decode単体の所要時間 | 未確認 | response transform内を追加計装してstream／展開／handoffと分離する必要あり |
| 51,200 bytesの最終採用 | 暫定 | 複数実機・反復数増加後に判断 |

## 次回の実機計測

1. iOS signing／provisioningを復旧し、可能ならUSB接続で上記`mise run profile:http`を実行する。
2. warm-up後の反復を最低5回へ増やし、medianに加えてp90／maxを記録する。
3. Flutter runtime出力の`maxEventLoopDelayUs`、`jankyFrameCount`、`maxFrameTotalUs`をraw NDJSONと同時保存する。
4. Instruments Time Profiler／Hangsを接続し、response transform、生成model変換、Riverpod state更新からfirst frameまでを
   同一traceで確認する。JSON decode単体が必要な場合はtransform内部を追加計装し、stream消費、展開、isolate handoffから分離する。
5. 音声／Haptic／画像認識同時実行の`feedback_performance_test.dart`も、同じ標準integration-test driverでprofile実行する。

音声・Haptic計測commandも`flutter test --profile`では動かないため、runbookを`flutter drive --profile`へ修正した。ただし今回のiPadは
同じ署名阻害要因があるため、追加の長時間buildは行わず未計測とした。
