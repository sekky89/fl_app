# PoC検証Runbook

## 目的

`concept_validation_app_proposal.md`の合格条件を、継続実行できる自動検証、任意deviceで行うintegration検証、
実機計測の3層に分ける。テスト件数の存在ではなく、どの振る舞いをどの入口で確認するかを固定する。

## Host-independent gate

```console
mise run verify:poc
```

このtaskは以下を順番に実行する。

| 対象 | 証明する内容 |
| --- | --- |
| `mise run analyze` | package境界、型、lint上の整合性 |
| `mise run test` | provider lifecycle、routing、form、outbox、scanner contract、feedback、Semantics、大量list |
| `mise run test:mock-api` | OpenAPI生成のGo strict server、large payload、gzip、遅延、typed error |
| `mise run test:mock-api-client` | strict mock serverと生成Dart clientによる5,000件の実通信・decode計測 |
| `mise run build:web` | native-only importの漏出防止とWeb stub/no-opのbuild成立 |
| `mise run api:validate` | OpenAPI文書の構造妥当性 |
| `mise run codex:validate` | repository固有agent、rule、skillの整合性 |

`verify:poc`はdevice、署名、Store credentialを要求しないためmacOS／Linux／Windowsの共通gateとして扱う。

## Flutter integration smoke

利用可能なiOS／Android deviceを確認し、明示して実行する。Patrol 4.7.1のmacOS Swift Packageは
`PatrolImpl` moduleを解決できないため、現在macOS desktopをこのintegration gateの対象に含めない。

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
| Outbox復元、backoff、失敗保持、再試行、破棄、user分離 | Drift／in-memory／coordinator test、Outbox状態画面test |
| scan重複除外、permission、pause／resume、late callback抑止 | image recognition contract／controller test |
| success feedback一回、rate limit、Web no-op | feedback unit／scan widget test |
| identifier、loading／error、ja／en、large text | accessibility widget test |
| 2,000件級のlazy buildと末尾到達 | `large_list_virtualization_test.dart` |

## Validation Lab

debug buildのValidation Labでは、fixture設定は次回Login sessionから有効になる。業務操作中のsnapshotは変更しない。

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
`http://127.0.0.1:8080`へ向ける。自動結合試験は`mise run test:mock-api-client`が専用portでserverを起動・終了する。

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
cd apps/business_app
flutter test integration_test/feedback_performance_test.dart --profile -d <device-id>
```

テスト開始前からInstrumentsのTime Profiler／Hangs、またはDevTools Performanceを接続する。専用entrypointは
4条件を固定順で一回ずつ実行し、共通performance loggerの`scanner.feedback`、`audio.start`、`haptic.perform`を
Dart Timelineへ出す。初回とwarm audioを比較する場合は同じprofile buildを再実行し、計測結果templateへ別々に記録する。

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
