# PoC検証Runbook

## 目的

`docs/concept_validation_app_proposal.md`の合格条件を、継続実行できる自動検証、任意deviceで行うintegration検証、
実機計測の3層に分ける。テスト件数の存在ではなく、どの振る舞いをどの入口で確認するかを固定する。

offline／outboxは既存実装と回帰testを維持するが、現在のアーキテクチャ変更コストの追加検証では凍結対象とする。
既存testは通常の`mise run test`で回帰を保ち、outbox、Drift永続化、offline分類の実装または契約を変更したときだけ、
関連suiteのfocused verificationを変更中の必須ゲートにする。凍結は既存契約の削除を意味しない。

## Host-independent gate

```console
mise run verify:poc
```

このtaskは以下を順番に実行する。

| 対象 | 証明する内容 |
| --- | --- |
| `mise run analyze` | package境界、型、lint上の整合性 |
| `mise run test` | provider lifecycle、routing、form、outbox、scanner contract、feedback、Semantics、大量list |
| `mise run test:mock-api` | OpenAPIから生成したGo strict server、large payload、gzip、遅延、typed error |
| `mise run test:mock-api-client` | strict mock serverと`swagger_parser`生成Dart clientによる5,000件の実通信・decode計測 |
| `mise run build:web` | native-only importの漏出防止とWeb stub/no-opのbuild成立 |
| `mise run api:validate` | OpenAPI文書の構造妥当性 |
| `mise run architecture:semgrep` | Riverpodのmodel層混入、productionでの独自`ProviderContainer`、ViewからのRepository provider直接参照をrule test付きで拒否 |

`verify:poc`はdevice、署名、Store credentialを要求しないためmacOS／Linux／Windowsの共通gateとして扱う。

## Flutter integration smoke

利用可能なiOS／Android deviceを確認し、明示して実行する。Patrolはnative E2E専用であり、
macOS desktopをこのmobile integration gateの対象に含めない。

```console
flutter devices
mise run test:integration -- -d <device-id>
```

smoke flowはLogin、Session loading、動的Menu、棚卸Step 1／Step 2、入力、review、submit完了を
Semantics identifierから操作する。locale依存textや固定sleepを操作契約に使用しない。

## 自動検証との対応

| 合格条件 | 主な自動検証 |
| --- | --- |
| 子Page pop、flow終了、logout／期限切れでscopeを破棄 | `workflow_scope_lifecycle_test.dart`、session／routing widget test |
| 不正route graphをMenu表示前に拒否 | `session_configuration_validator_test.dart`、routing widget test |
| client validation、dirty離脱、二重送信、error focus | inventory ViewModel／widget test |
| Outbox復元、backoff、失敗保持、再試行、破棄、user分離（既存回帰。focused実行は関連変更時） | Drift／in-memory／coordinator test、Outbox状態画面test |
| scan重複除外、permission、pause／resume、late callback抑止 | image recognition contract／controller test |
| success feedback一回、rate limit、Web no-op | feedback unit／scan widget test |
| identifier、loading／error、ja／en、large text | accessibility widget test |
| 2,000件級のlazy buildと末尾到達 | `large_list_virtualization_test.dart` |

## Validation Lab

debug buildのValidation Labでは、fixture設定は次回Login sessionから有効になる。業務操作中のsnapshotは変更しない。
offlineとOutboxのfixtureは既存挙動の再現用として残すが、現在は新規scenarioや計測を追加しない。

- data profile: small／medium／large
- send outcome: online success／offline／transient／pessimistic lock／data conflict
- scanner／audio／Haptic probe: 単独、feedbackなし、同時実行
- Outbox status: pending／failed、failure code、manual retry、確認後discard
- API performance: base URL、small／large、gzip、server delay、HTTP待ち／decode／model変換近似値

表示状態と操作はSemantics identifierで観測できるため、Marionetteで探索した再現手順をwidget／integration testへ移せる。

feedback probeは`validation-lab.feedback.fixture`で`none`／`audioOnly`／`hapticOnly`／`audioAndHaptic`を選び、
`validation-lab.feedback.run`で一回だけ起動する。`validation-lab.feedback.status`のvalueは
`phase=<idle|running|completed|failed>;fixture=<...>;elapsedMs=<...>`形式で開始、完了、失敗と経過時間を公開する。
実行中の再操作は無視し、画面破棄後はnative feedbackを開始しない。Webはaudio／Hapticともno-opとする。

HTTP probeを手動確認する場合は別terminalで`mise run api:mock:run`を起動し、Validation Labのbase URLを
`http://127.0.0.1:18082`へ向ける。自動結合試験は`mise run test:mock-api-client`が専用portでserverを起動・終了する。

## iOS／Android実機計測

実機項目はhost testで合格扱いにしない。少なくとも同一device、同一release build、同一fixtureで以下を記録する。

| Case | 条件 |
| --- | --- |
| scanner only | audio、Hapticなし |
| audio only | preload済み短音、初回と2回目以降を分離 |
| Haptic only | 意味ベースcue一回 |
| combined | scanner確定とaudio／Hapticを同時実行 |
| interruption | background復帰、audio interruption、camera interruption |
| HTTP response processing | small／large JSON、gzip有無、初回／warm connection、開発ログ有無 |

記録項目:

- Flutter frame build／raster timeとjank数
- Dart Timelineのscanner start／result、audio start／complete
- InstrumentsのiOS main thread block時間、Time Profiler、Hangs
- 初回／2回目以降のaudio開始時間
- memory peak、画面close後のcamera／audio resource解放
- iOS freeze／RNA、Android vitals相当の兆候
- HTTPの通信待ちと、request encode／response受信後のCPU処理を分離した所要時間

HTTPはリクエスト全体の経過時間だけで評価しない。以下の境界をDart Timelineへ記録し、各区間を分離する。

```text
request encode
→ socket wait
→ response bytes received
→ transport gzip decompression
→ JSON decode
→ OpenAPI model deserialization
→ ViewModel state update
→ first frame rendered
```

- `socket wait`は非同期I/O待ちとして記録し、App Hang／ANR原因のCPU時間へ合算しない。
- JSON decodeのmain isolate／background isolate実行を区別し、payload byte数とthresholdも記録する。
- OpenAPI model変換、Dio interceptor、Talker body出力、state更新、Widget buildの時間を個別に確認する。
- iOSはInstruments Hangsでmain run loopのbusy period、特に250 ms以上を確認する。
- AndroidはPerfetto／Android vitalsでUI thread、frame、input dispatch ANRを確認する。iOSの250 ms基準をAndroid ANRの合格閾値として流用しない。
- Flutter 3.29以降のiOS／AndroidはDart UI threadとplatform main threadが統合されている前提で、main isolate上のCPU処理をmain-thread workとして扱う。

性能の合格閾値は最初のrelease実機baseline取得後に記入する。debug buildの体感値はbaselineにしない。

### Feedback profile entrypoint

iOS／Android実機を指定し、profile modeで専用entrypointを実行する。

```console
flutter drive --driver=test_driver/integration_test.dart \
  --target=integration_test/feedback_performance_test.dart \
  --profile -d <device-id>
```

テスト開始前からInstrumentsのTime Profiler／Hangs、またはDevTools Performanceを接続する。専用entrypointは
4条件を固定順で一回ずつ実行し、共通performance loggerの`scanner.feedback`、`audio.start`、`haptic.perform`を
Dart Timelineへ出す。初回とwarm audioを比較する場合は同じprofile buildを再実行し、計測結果templateへ別々に記録する。

### HTTP response profile entrypoint

別terminalでstrict mock APIをcanonical port `18082`で起動し、deviceから到達できるURLを指定してprofile modeの
opt-inの`measurement_main.dart`を含む専用integration targetを実行する。Android emulator／USB接続実機ではADB reverseを使うとhostとdeviceで同じ
`http://127.0.0.1:18082`を指定できる。reverseを利用できない実機では開発端末のLAN addressなど、deviceから到達可能な
URLを明示する。Android emulatorでreverseを使わない場合はhostを`10.0.2.2`として参照する。

```console
MOCK_API_ADDR=:18082 mise run api:mock:run
adb reverse tcp:18082 tcp:18082
HTTP_PROFILE_OUTPUT_PATH=docs/reports/data/http-profile-YYYY-MM-DD-<device>.ndjson \
mise run profile:http -- -d <device-id> \
  --dart-define=HTTP_PROFILE_BASE_URL=http://127.0.0.1:18082 \
  --dart-define=HTTP_PROFILE_PAYLOADS=small,large \
  --dart-define=HTTP_PROFILE_GZIP=false,true \
  --dart-define=HTTP_PROFILE_DELAYS_MS=0,250 \
  --dart-define=HTTP_PROFILE_THRESHOLDS=-1,0,51200,102400 \
  --dart-define=HTTP_PROFILE_ITERATIONS=3
```
`HTTP_PROFILE_BASE_URL` は未指定時に `fnox` の `API_BASE_URL` を参照します。
この値が `127.0.0.1` / `localhost` でも、実行対象がAndroid emulatorの場合は通常 `10.0.2.2` が必要になる点に注意してください。

`HTTP_PROFILE_OUTPUT_PATH`はrepository rootを基準に解決される。指定した場合、HTTP性能専用のintegration-test driverはprefixなしのNDJSONをそのpathへ保存し、
同じpathへ`.metadata.json`を付けたsidecarも生成する。未指定の場合はresponse dataとmetadataを標準出力へ書く。
採取時は`HTTP_PROFILE_RUN_ID`、`HTTP_PROFILE_REVISION`、`HTTP_PROFILE_DEVICE_ID`、`HTTP_PROFILE_DEVICE_NAME`、
`HTTP_PROFILE_OS_VERSION`、`HTTP_PROFILE_REFRESH_RATE_HZ`を設定する。build modeとmeasurement fixtureはmise taskから記録される。

Android real device／emulatorと署名済みiOS実機の性能採取には`profile:http`を使用する。iOS SimulatorはFlutterの
profile modeに対応しないため、接続、schema、機能上の退行だけを調べる場合は次のdebug diagnosticを使用する。

```console
HTTP_PROFILE_OUTPUT_PATH=docs/reports/data/http-debug-YYYY-MM-DD-<simulator>.ndjson \
mise run measure:http:debug -- -d <ios-simulator-id> \
  --dart-define=HTTP_PROFILE_BASE_URL=http://127.0.0.1:18082 \
  --dart-define=HTTP_PROFILE_ITERATIONS=1
```

debug diagnosticの所要時間、event-loop delay、FrameTimingはprofile／releaseと比較可能な性能値ではなく、最終baselineや
合否判定へ使用しない。emulatorのprofile値もmobile runtime上の暫定証拠として扱い、最終的な性能判定はiOS／Android実機で行う。

`HTTP_PROFILE_THRESHOLDS`の`-1`はisolate decode無効、`0`は全responseをisolate対象、正数はDio transformerへ
渡される`Content-Length`に対するbyte threshold候補を表す。measurement runnerは指定dimensionの直積を作り、反復ごとに開始位置を
決定的にrotationして時間経過、GC、温度、host負荷が常に同じscenario位置へ偏る影響を抑える。各sampleを
`HTTP_PROFILE_RESULT {JSON}`のprefix付きJSON Lines形式、最後に`HTTP_PROFILE_SUMMARY {JSON}`として標準出力へ書く。
`profile:http`はHTTP性能専用のintegration-test driverを介して`flutter drive --profile`を実行する。
business appのnative shellを再利用するが、通常の`main.dart`ではなくcompile-time guard付きのmeasurement compositionを
integration targetからimportする。通常のintegration testは標準driverを維持し、HTTP成果物の書き出し責務を持たせない。`flutter test`は
profile modeのoptionを受け付けないため、性能値の採取には直接置き換えて使用しない。

100,000件は通常matrixへ含めず、最大件数を確認する明示的なheavy scenarioとして実行する。通常matrixの各dimensionとの
直積にすると端末温度、GC、実行時間、成果物容量が過大になり、日常的な回帰確認を不安定にするためである。heavy taskは
非gzip、server delay 0 ms、isolate無効／51,200 bytesの2条件を各1回、warm-upなしで実行する。

```console
HTTP_PROFILE_OUTPUT_PATH=docs/reports/data/http-profile-YYYY-MM-DD-100k-<device>.ndjson \
HTTP_PROFILE_RUN_ID=<unique-run-id> \
HTTP_PROFILE_DEVICE_ID=<device-id> \
HTTP_PROFILE_DEVICE_NAME=<device-name> \
HTTP_PROFILE_OS_VERSION=<os-version> \
HTTP_PROFILE_REFRESH_RATE_HZ=<hz> \
HTTP_PROFILE_REVISION=<jj-revision> \
mise run profile:http:heavy -- -d <device-id> \
  --dart-define=HTTP_PROFILE_BASE_URL=http://<device-reachable-host>:18082
```

profile modeを使えないiOS Simulatorで接続・schemaだけを診断する場合は`measure:http:heavy:debug`を使用する。debug／Simulatorの
結果は性能baselineやApp Hang非発生の証拠にしない。

各resultにはpayload、gzip、server delay、threshold、件数、展開後body byte数、および次のmicroseconds値を含める。

- total
- Dio HTTP total
- 非同期HTTP wait近似値
- request encode
- response decode
- OpenAPI generated model conversion近似値

NDJSON schema v3では、期待件数`expectedItemCount`、Dioがtransform判定に使用した`responseTransformInputBytes`と、同じ公開契約から算出した
`backgroundIsolateExpected`も記録する。これはisolate内部を直接計装した実行証跡ではなく、`Content-Length`（headerがない場合は
集約後byte数）とthresholdから求めた期待値である。gzip時は展開後body byte数とtransform判定入力byte数が一致しない場合があるため、
両方を比較する。

各sampleの`runtime`には、4 ms周期timerで観測したmain-isolate event-loop遅延と、計測中に継続的にframeを要求して取得した
`FrameTiming`を含める。

- `maxEventLoopDelayUs`と16／50／100／250 ms以上の観測回数
- 計測window長、timer遅延合計、`eventLoopObservationValid`
- frame数、16.667 msを固定比較budgetとしたjank frame数
- frame total／build／rasterの最大microseconds

固定frame budgetは端末refresh rate固有の合否判定ではなく、scenario間比較用の保守的なproxyとする。最終判定は実機refresh rate、
Instruments Hangs、Perfettoと合わせて行う。harness自身が継続的にframeを要求するため、idle/control runにも同じ描画負荷を与え、
絶対jank数だけをHTTP処理へ帰属させない。短いsampleではtimestamp filter後の`frameCount`が0になり得るため、そのsample単独で
「jankなし」または「blockなし」とは判定しない。`deliveredFrameTimingCount`との差も確認する。
成果物は全sampleで実件数と期待件数が一致し、response byte数が正で、event-loop timerを1回以上観測できた場合だけ完了扱いにする。
`frameObservationValid=false`はそのsampleのframe観測がinconclusiveであることを示し、0 jankとは解釈しない。

Dart Timelineでは`http.profile.sample`をsample全体、既存の`http.total`と`http.response.transform`をHTTP／decode区間として
確認する。HTTP waitとmodel conversionはCPU区間と誤認しないよう、実測時間をargumentsに持つ
`http.wait.approximation`、`http.generated_model_conversion.approximation`のinstant eventとして記録する。
16 ms以上のtimer遅延は`http.main_isolate.event_loop_delay`、sample単位のevent-loop／frame集計は
`http.runtime.performance`として記録する。
server delayはmock API headerで決定的に注入し、harness側の固定sleepやdebug buildの体感比較は使わない。

## 計測結果template

| Date | Commit | Flavor | Device／OS | Build mode | Case | First audio ms | Warm audio ms | Jank | Main-thread max block ms | Memory peak | Result／notes |
| --- | --- | --- | --- | --- | --- | ---: | ---: | ---: | ---: | ---: | --- |
| | | | | release | | | | | | | |

HTTP response processingは追加で次を記録する。

| Payload bytes | Gzip | Request encode ms | Socket wait ms | Gzip ms | JSON decode ms／isolate | Model conversion ms | State-to-frame ms | Max main-thread block ms | ANR／Hang |
| ---: | --- | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| | | | | | | | | | |

## 現時点で外部条件が必要な項目

- Auth0実WebView: tenant、client ID、callback URLをfnox profileへ設定してからPatrolで確認する。
- 本番camera／画像認識SDK: SDK adapter導入後にpermission、background復帰、認識精度とresource解放を確認する。
- Crashlytics、Store upload、symbolication: flavor別Firebase／Store credentialと署名設定が必要。
- iOS／Android同時install、SPM-only build、backup除外: release用identifierと実機／署名環境が必要。
