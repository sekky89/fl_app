# 実装・検証バックログと機械的ガード方針

## 目的

`docs/concept.md` と本セッションで合意した内容を、実装可能な作業単位と検証項目へ落とし込む。

本書は設計の source of truth ではない。方針は `docs/concept.md` を正とし、本書は進捗管理と品質ゲート設計に使用する。

## 現状の要約

| 状態 | 項目 |
| --- | --- |
| 実装済み | Pub workspace、native dev／stg／prod flavor、fnox runtime注入とflavor契約検証、`design_system`／`image_recognition` package、生成Riverpod scope、動的routingとvalidator、Filter scope、同一screen重複push抑止、日英l10n、標準Form＋型付きForm State、棚卸vertical slice、大量fixture、`swagger_parser`生成client／`lib/data/api/runtime`通信基盤／strict mock server／棚卸adapter、Drift／in-memory outbox、SQLite transaction／破損検出・隔離基盤／専用復旧UI、状態確認画面、画像認識fixture、SoLoud／AudioSession／Haptic、型付きTalkerイベント、型付きSemantics／automation ID、Splash初期化管理、Command相当、release telemetry正規化、共通adapter contract、business appのopt-in HTTP measurement entrypoint、ADR基盤、Marionette、Flutter integration入口、`mise run verify:poc` |
| 一部実装 | Auth0 adapter（実tenant／SessionController接続前）、Crashlytics transport（正規化境界とNo-op compositionまで。実Firebase adapterは未接続）、Patrol smoke、mobile runtime performance計測（Android emulator profileは取得済み、実機baselineは未取得） |
| 未実装 | Firebase／Store実設定、CI／Fastlane、OTA実装、本番画像認識SDK |
| 解消済み | Patrol 4.9.0へ更新し、4.7.1のmacOS SPM `PatrolImpl` module解決不具合を上流修正へ置換。比較で劣勢だったOpenAPI Generator版clientを削除し、`swagger_parser`生成clientに一本化 |

## 2026-08-24 追加検証のスコープ

- offline／outboxは既存実装と回帰testを維持するが、今回のアーキテクチャ変更コストの追加検証からは除外し、新しいパターンやハーネスの追加を凍結する。
- 既存のoutbox回帰testは`mise run test`の一部として残す。outbox、Drift永続化、offline分類の実装または契約を変更した場合にのみ、関連するfocused verificationを変更中の必須ゲートとする。
- 恒久方針は`docs/concept.md`を正とし、この凍結は実装の削除や契約の変更を意味しない。

## 2026-07-20 棚卸結果

### この区切りで自動検証可能になったもの

- [x] `mise run verify:poc`でanalyze、全package test、Web build、OpenAPI、architecture／tooling検証を連続実行できる。
- [x] Login session／Business flow／Page scopeの子pop、flow終了、logout、認証期限切れとdispose回数をwidget testで確認できる。
- [x] route graphの未知screen、重複、循環、親欠落、到達不能、日英locale欠落と設定エラー画面のretry／logoutを確認できる。
- [x] formのclient validation、最初のerrorへのscroll／focus、dirty離脱、強制session teardown、二重submit抑止を確認できる。
- [x] 棚卸submitの即時成功とdurable queue保存、codec、idempotency、outbox replayを同じ分類とpolicyで確認できる。
- [x] Drift schema v1→v2 migration、再起動復元、user分離、failed保持、manual retry、確認後discardを確認できる。
- [x] debug Outbox画面でpending／failed／同期状態、failure code、再試行可否をSemanticsから確認できる。
- [x] 画像認識fixtureのpermission、pause／resume、late callback抑止、重複ScanResult排除を確認できる。
- [x] Validation Labでfeedbackなし／audioのみ／Hapticのみ／同時実行を選び、状態とelapsed timeをSemanticsとTimelineから確認できる。
- [x] 2,000件級一覧のlazy build、末尾到達、大文字表示、日英fallback、主要automation IDをwidget testで確認できる。
- [x] OpenAPI生成のGo strict mock serverと生成Dart clientを接続し、5,000件、gzip、遅延、typed errorをhost testで確認できる。
- [x] outbox enqueueのtransaction rollback、件数／容量上限、online／foreground復帰同期を自動testで確認できる。
- [x] `AppPageFrame`／`AppOverlayHost`、型付き`UiEffect`／Navigation Intent、global overlayの優先度と重複排除をwidget testで確認できる。
- [x] `FusedTransformer`の50 KiB閾値、展開後body byte数、HTTP待ち／decode／生成model変換の近似値をValidation LabとTimelineで観測できる。
- [x] 棚卸の読取／更新／Outbox replayを生成clientへ接続し、version、idempotency、timeout／cancel、409／422／429／503を型付き契約で確認できる。
- [x] server field errorを編集画面へ戻して表示し、最初の対応項目へfocusする動作をwidget testで確認できる。
- [x] `202 Accepted`はoperation完了まで追跡し、明細単位の部分失敗／欠落を成功扱いしないcontract testを確認できる。
- [x] 曖昧な通信失敗やOutbox保存失敗後の手動再試行で、同一operation ID／idempotency keyを再利用することを確認できる。
- [x] Sliver行の空欄／非数値入力をraw stateへ反映し、行のdispose／再生成後も古い数量を送信しないwidget testを確認できる。
- [x] macOS runnerから旧CocoaPods統合を除去し、Swift Package graphの解決まで確認できる。
- [x] Pixel 10 Pro Android emulatorのprofile modeでHTTP matrix 32条件を各3回実行し、96 sampleをNDJSONへ保存できる。
  ただし662／691 janky frame、24／96 zero-frameでharness／emulator baselineの影響を分離できないため、実機合否には使用しない。
- [x] `config/flavors.json`を正本としてfnox／Android／iOSのidentifier、表示名、icon、callback schemeの静的材料を検証し、不明flavor、暗黙prod、直接`--flavor`上書きをFlutter起動前に拒否できる。Auth0 tenant上の完全なcallback URLは外部環境で検証する。
- [x] App scopeのFilterを生成Riverpod／Freezedで保持し、Filter ID間の分離と新しいroot `ProviderScope`で非復元になることを確認できる。
- [x] Navigator stack内の同一screen重複pushを検出し、現在画面を維持して型付き診断イベントを記録できる。
- [x] 共有操作／表示Widgetのautomation IDを文字列ではなく`SemanticId` catalog型でコンパイル時に必須化できる。
- [x] route、Auth0、outbox、性能計測を型付きlog event／contextへ接続する。
- [x] 実Dio `FusedTransformer`のresponse decode失敗を型付き性能境界で計測し、親loggerへ集約する。生成model変換は既存artifactの近似計測を維持する。
- [x] Flutter標準`Form`と生成Riverpod／Freezed stateをInventory Step 2へ統合し、入力中validation、dirty、二重送信抑止、error focusを同じ契約で確認できる。
- [x] 実SQLite fileで関連ローカル更新とoutbox enqueueの同一transaction commit／rollbackを再起動後まで確認できる。
- [x] outbox DBのintegrity check、fail closed、明示確認付きDB／WAL／SHM隔離と空DB再作成を自動testで確認できる。
- [x] 主要な設計判断6件をADR化し、配置、連番、Status／Date、必須節をarchitecture validatorで検査できる。
- [x] Debugメニューから3,000／10,000／100,000件を選択し、`SliverFixedExtentList.builder`で画面表示、末尾移動、可視行だけの生成を確認できる。
- [x] `mise run debug ios`がboot済みSimulatorを自動選択し、dev FlavorをSPMだけでbuildしてSplash→Loginまで起動できる。

### 次に契約または実装が必要なもの

- [x] `InventorySubmissionGateway`へserver field errorのtyped field IDを追加し、field mappingとerror focusを検証する。
- [x] OpenAPI `ActionTarget.expectedVersion`に対応する棚卸domain値を決め、fixtureを保持したまま生成API adapterを選択可能にする。
- [ ] Auth0の`AUTH0_CLIENT_ID`／audience／callbackをfnoxから注入し、`SessionController`を実adapterへ接続する。
- [x] outbox enqueueと将来追加する関連ローカル更新を同一DB transactionに含めるintegration testを追加する。
- [x] `FusedTransformer`の候補thresholdを切り替えるprofile device decode benchmark harnessを追加し、Android emulatorでartifact保存経路まで確認する。
- [x] Android product flavorとiOS Scheme／Build Configuration、identifier、表示名、icon、callback URLを実定義し、静的整合性を自動検証する。実機同居と実callbackは別途検証する。
- [ ] macOS integrationを対象に含める場合、PatrolのmacOS SPM module問題を解消するか、Patrolをmobile専用test packageへ分離する。

### 外部環境／実機待ち

- [ ] Apple Developer登録後、iOS release／profile実機でscanner／audio／Haptic単独・同時条件のTimeline、Instruments、Hangs、memory baselineを取得する。iOS Simulator debugは診断だけに使用する。
- [ ] USB debuggingとADB認可後のPixel 10実機でpermission、background復帰、audio interruptionとframe／memoryを計測する。emulator profileを最終baselineにしない。
- [ ] Auth0 tenant、Firebase project、署名、Store credentialを用いたWebView、Crashlytics symbolication、配布を確認する。
- [ ] 本番画像認識SDK導入後に認識精度、camera lifecycle、resource解放を確認する。

## 優先順位

- P0: 後続実装の前提、または現在のtaskが正しく動かないもの
- P1: アーキテクチャPoCの中核
- P2: 横断基盤および主要な業務フローの検証
- P3: 配布、実機性能、運用を含む完成度確認
- Deferred: 方針だけ保持し、必要になった時点で着手

## 実装バックログ

### P0: Tooling、flavor、品質ゲート

- [x] Androidに`dev`／`stg`／`prod` product flavorを追加し、application ID、表示名、icon、Auth0 callbackのnative構成材料を分離する。
- [x] iOSに`dev`／`stg`／`prod`のScheme／Build Configurationを追加し、bundle identifier、表示名、icon、Auth0 callbackのnative構成材料を分離する。
- [x] flavor名、fnox profile、native設定の対応表を一元化し、存在しない組み合わせとprodの暗黙選択を拒否する。
- [x] `mise run debug`、`debug:web`、`build:ios`、`build:android`、`build:web`、`clean`をmacOSの共通入口として提供し、引数転送とFlavor選択を検証する。Linux／Windows実行確認はDeferredとする。
- [x] `debug:web`のshell script依存を除去し、Dart製tooling内のOS別browser adapterで既定ブラウザを開く。Windows追加を阻害しない形にする。
- [x] fnoxの必須値をbuild前にfail-fastで検証し、値をDart定数へ埋め込む必要があるものとnative build設定だけに必要なものを区別する。
- [x] `analysis_options.yaml`へstrict modeと合意済みの標準lintを追加する。
- [x] 新Analyzer Plugin形式の`riverpod_lint`を追加し、Riverpod関連packageを互換versionの一組として固定する。
- [ ] Deferred: CIを追加し、format、analyze、unit／widget test、code generation差分、Web buildを実行する。
- [ ] Deferred: DependabotまたはRenovateを選定し、Pub、Actions、Bundler、Gradle、SwiftPMのdependency更新を検出する。
- [ ] FlutterのBuilt-in Kotlin強制前に、Kotlin Gradle Pluginを直接適用する`auth0_flutter`を対応versionへ更新する。`firebase_remote_config`と`patrol`の現行versionはBuilt-in Kotlin互換を確認済み。Auth0未対応中はupstream issueと一時的な移行計画を管理する。
- [ ] Deferred: macOS／Linux CIの責任範囲を分け、共通処理がLinuxでも通ることを保証する。
- [x] repository rootをbusiness app兼Pub workspace rootとし、再利用境界を`packages/*`へ配置する。
- [x] ADRの配置とtemplateを用意し、dynamic routing、Provider lifecycle、debug secret logging、outbox、SwiftPM only、OTA後付けの判断を記録する。

### P1: アプリ骨格と状態管理

- [x] `bootstrap`、`app`、`config`、`routing`、`ui`、`domain`、`data`へ現行コードを再配置する。
- [x] Native Launch Screenの直後にFlutter Splashを置き、環境設定、DB、認証復元、必須SDKの初期化状態を管理する。
- [x] Splash → Login／Session loading → Menuの固定routeを型安全に実装し、起動画面へbackできないことを保証する。
- [x] App scopeのroot providerと、Login session／Business flow／Pageのtyped ID付きfamilyを実装する。nested `ProviderScope`はcontext ID／実装注入へ限定する。
- [x] Business flow／Pageのroute hostが対応familyを必要な期間だけwatchし、通常離脱ではauto-disposeされる構成にする。
- [x] logout、認証期限切れ、業務rootからMenuへのpopで対応session／flow／page familyを明示invalidateする。
- [x] App scopeのFilter状態をアプリ起動中だけ保持し、アプリ再起動後には復元しない代表実装を用意する。
- [ ] Login session／Business flow／Page所有のFilterが必要になった場合、対応するtyped owner IDと既存scope lifecycleへ接続する。
- [x] ViewModelを生成`Notifier`／`AsyncNotifier`とFreezed immutable stateで構成し、業務状態をWidget stateへ置かない。
- [x] View／ViewModelの基本1対1、単方向データフロー、abstract Repository、stateless Serviceの境界を代表featureで実証する。
- [x] ViewModel method＋submission state＋`UiEffect`をCommand相当として各代表業務へ適用し、Viewに非同期制御を持たせない。
- [x] `UiEffect`と型付きNavigation Intentを実装し、一度限りの副作用を重複実行しない契約を確認する。
- [x] `design_system`、`ui/core`、feature固有Widgetの3階層を作り、`AppPageFrame`と`AppOverlayHost`を実装する。
- [x] global通知の重複排除、優先度、直列表示、background保留、logout時破棄を実装する。

### P1: Design system catalogとコード最適化

- [x] Design System WidgetのUse Caseを所有sourceへ同居させ、production APIと分離した生成catalog treeを維持する。
- [x] Design System Use CaseをWidget、Foundation、function-based surface、Material specimenの各所有sourceへ同居させ、唯一のWidgetbook `main()`だけを`apps/widgetbook`に置いて、実アプリScreenを`ProviderScope` fixture付きで`[App Screens]`配下に合成する。
- [x] foundationと公開visual primitiveを手書きcatalogへ登録し、light／dark、phone／tablet viewport、text scale、alignment、通常／loading／disabled／error／長文の代表状態を確認可能にする。
- [x] catalogのtestとWeb buildをworkspace品質gateへ接続し、business app、Riverpod、外部service、flavor／secretへ依存させない。
- [x] Widgetbookとwidget／Semantics test、golden、実機accessibility検証の責任分界を文書化する。
- [x] Widget extension、BuildContext extension、Widget factory、small Widget、record、sealed、generator、const、ViewModel／BL、Query Model／Repository cacheの採用条件を`docs/code_optimization_patterns.md`へ整理する。
- [ ] 既存UIを一括変換せず、独立したSemantics、局所rebuild、lifecycle、test／catalog use caseを持つ箇所だけを変更時に命名済みsmall Widgetへ分割する。
- [ ] Deferred: Query条件またはcache要件が実案件で確定したfeatureで、typed query key、session／locale分離、TTL／容量／invalidate／logout契約をRepository testで検証する。

### P1: 動的routing

- [x] route configのschemaを、version、route ID、screen ID、path、親子関係、表示方法、scope種別を含むimmutable modelとして定義する。
- [x] 実装済み画面だけを登録する静的screen registryを作る。
- [x] menu／route config validatorを作り、未知screen、重複、親欠落、循環、到達不能、不正初期画面、parameter不整合を検出する。
- [x] Session loadingで一度だけ取得・検証し、Login session scopeへimmutable snapshotとして保持する。
- [x] `GoRouter.routingConfig`へ固定routeと動的業務routeを合成し、Business flowごとのroute host、flow ID、family lifecycleを構築する。
- [x] logout／認証期限切れ時に動的graph、stack、intent、session／flow／page scopeを一括破棄する。
- [x] path／query parameterの型変換をRouter境界に集約し、具体的な業務データはscope provider経由で共有する。
- [x] 同一screenの重複pushを検出し、route用途ごとの処理を定義する。
- [x] releaseで不正intentをcrashさせず、現在画面を維持して安全な診断情報を記録する。

### P1: 多言語化、日時、数値

- [x] `flutter_localizations`、`intl`、`gen_l10n`、`l10n.yaml`、日本語／英語ARBを導入する。
- [x] 日本語端末は日本語、それ以外は英語へfallbackするlocale resolverをApp scopeへ実装する。
- [x] 端末locale変更を実行中に反映し、ViewModel／Repositoryには翻訳済み文字列ではなくerror codeとparameterを保持する。
- [x] 動的menuの日本語／英語名とfallbackをvalidatorへ組み込む。
- [ ] Semantics、validation、native permission文言、アプリ表示名を日本語／英語へ対応させる。
- [x] production codeの`DateTime.now()`直接利用を置換可能なApp Clockへ集約し、送信・scan時刻をUTC instantとして扱う。
- [ ] local date-time、date-onlyが必要な業務要件を具体化し、UTC instantと異なる型として区別する。
- [x] JPYを整数の最小単位で扱うMoney境界とlocale対応formatterを用意する。

### P2: FormとUI品質

- [x] Flutter標準FormとRiverpodによる型付きForm Stateの共通パターンを1画面で実証する。
- [x] value、error code、field dirty、form dirty／valid、submission stateを実装する。
- [x] 入力中validation、server validationのfield mapping、最初のerrorへのscroll／focusを実装する。
- [x] 送信中のbutton非活性とspinner、ViewModel側の二重実行拒否、完了awaitを実装する。
- [x] `PopScope`でAppBar back、system back、iOS gesture、router popのdirty離脱確認を統一する。
- [x] 認証期限切れ、強制更新、致命的session破棄はdirty dialogで阻害しない。
- [x] 共有操作Widgetと動的表示Widgetに型付きautomation IDを必須化し、Keyと`Semantics.identifier`へ反映する。
- [x] 主要画面、操作、表示値、非同期状態、errorへ安定したSemanticsを付与する。
- [ ] Deferred: VoiceOver／TalkBack、48×48 tap target、大きなtext／display scale、色以外の状態表現を最低accessibility baselineとして共通Widgetへ反映する。
- [ ] Deferred: compact／medium breakpointをdesign systemへ集約し、phone／tablet、回転、split view、keyboard、safe areaを代表画面で確認する。
- [x] Debug用大量リスト画面で3,000／10,000／100,000件を選択し、件数、ロード状態、末尾到達をautomationから観測可能にする。

### P2: API、decode、retry

- [x] OpenAPI生成packageとDio clientを作り、手書き`lib/data/api/runtime`へtimeout、cancel、transport error正規化を集約し、data adapterで業務errorへ変換する。
- [x] Dio interceptorが既存`AccessTokenProvider`からrequestごとにtokenを取得し、transport所有のBearer headerとして注入する。mock API構成では非機密の固定tokenを使用する。
- [ ] Deferred: 実tenant接続時に`Auth0AuthenticationService`をbootstrapへ構成し、同時401の単一更新と失敗時のsession teardownを検証する。
- [x] `FusedTransformer`を導入し、background isolate切替thresholdを設定可能にする。初期値は50 KiBとする。
- [x] gzip展開後body byte数、JSON decode、OpenAPI model変換の計測を実際のDio clientへ接続する。
- [x] OpenAPIから`oapi-codegen` strict serverを生成し、2件／5,000件／100,000件payload、gzip、遅延、非同期operation、主要HTTP errorを再現する計測用mock APIを実装する。
- [x] 計測mock APIへservice identity付きhealth endpointを設け、生成client結合testでは単なるport openをready扱いしない。
- [x] HTTP計測成果物を専用driverへ分離し、sample/schema/completedを保存前に検証し、不完全な成果物を公開せず、device／mode／revision sidecarを実装する。
- [x] 100,000件を通常matrixから分離したheavy scenarioとし、期待件数、response byte数、main-isolate event-loop観測が欠けた成果物を失敗扱いにする。
- [x] Android emulatorのprofile modeで100,000件heavy scenario 2条件を採取し、件数／byte数／event-loop／FrameTimingを診断証拠として保存する。
- [ ] 100,000件heavy scenarioをAndroid／iOS実機profileで採取し、main-isolate停滞、frame、native traceを評価する。emulator／Simulator debugは診断証拠に限定する。
- [ ] `profile:http`をcross-platform Dart launcherへ移し、deviceとbuild modeの互換性、signing、deviceからのendpoint到達性、port/service identity、出力先をbuild前にpreflightする。
  - [x] business appのopt-in measurement entrypoint用にDart launcher (`tools/dart/profile_http_task.dart`) を追加し、HTTP_PROFILE_BUILD_MODE と `flutter drive` の `--profile/--debug`、`--driver/--target`、compile-time enable flag、dev native flavor、service health、service identity、schemaVersion、出力先ディレクトリをbuild前チェックする。
  - [x] `HTTP_PROFILE_BASE_URL` 未指定時は `fnox` の `API_BASE_URL` を自動利用するfallbackを追加し、明示device IDを必須化し、Android emulatorの到達不能なloopback URLと出力先の実書き込み可否を前段で拒否する。
- [x] 独立HTTP性能harnessを削除し、business appの`measurement_main.dart`からだけ具象probeとruntime monitorを注入する。通常entrypointからmeasurement sourceへのimportを構造検査で拒否し、通常release buildでは到達不能なDart codeとする。
- [x] 生成clientを棚卸読取／更新adapterへ接続し、target単位の入力、version、timeout、cancel、typed HTTP errorを集約する。
- [x] no-retry、一時障害、悲観ロック競合を表す型付きretry policyを実装する。
- [x] operation ID／idempotency keyをonlineとoutbox再送で引き継ぎ、同じretry policyを使う。
- [x] 棚卸Outbox payload schema 2はoperation typeも`inventory.submission.v2`へ分離する。PoC配布前のschema 1ローカルデータは移行対象外とし、開発端末DBを初期化する。
- [ ] `BackgroundTransformer`等の代替thresholdを下げる場合、実機計測でisolate起動／転送コストとの差を評価する。

### P2: 認証、ローカルDB、offline outbox（既存回帰のみ維持）

offline／outboxの追加PoCは凍結中。以下は実装済み契約の記録であり、関連実装を変更したときだけfocused verificationの対象にする。

- [x] Auth0を`data/auth`境界へ閉じ込め、Native／Webで共通のauthentication interfaceを揃える。
- [x] Auth0 Credentials Managerでsession復元／logoutを行い、tokenを独自保存しないadapterを実装する。
- [x] Drift DB、schema migration、transaction、outbox repositoryを実装する。
- [x] operation ID、idempotency key、user、payload、schema、retry policy ID、時刻、試行回数、次回時刻、状態を保存する。
- [x] pending／sending／failed／cancelled、件数、最終同期、再試行可否を公開する状態確認interfaceを実装する。
- [x] online復帰、次回起動、foreground復帰で自動送信し、成功時はevent通知後にrecordを削除する。
- [x] retryable／permanent／conflictを分類し、最大試行後もfailedとして保持する。
- [x] logout／ユーザー切替時に未送信件数と破棄を確認し、続行時はuser固有queueを削除する。
- [ ] ユーザー固有cacheを導入する場合は、logout／ユーザー切替時の同じteardownへ削除処理を追加する。
- [x] outboxの件数／容量上限とtyped追加失敗を具体化する。
- [x] outbox DB破損時はintegrity checkでfail closedとし、明示的なデータ損失確認後だけDB／WAL／SHMを隔離して空DBへ復旧する方針と基盤を実装する。
- [x] outbox DB破損時の専用UI（再試行、データ損失警告、明示reset）と、隔離物の保存期間／削除条件を実装する。
- [x] iCloud Backup／Android Auto Backupからoutbox DBを除外する実装を追加する。release成果物での確認は検証バックログに残す。
- [x] Webには永続化を作り込まず、in-memory outbox stubを実装する。

### P2: 画像認識、音声、Haptic

- [x] 画像認識のstart／stop／pause／resume／result stream／disposeを持つinterfaceと共通result modelを作る。
- [x] 成功、認識なし、重複、複数候補、timeout、権限拒否、利用不可、SDK errorを再現するstubを作る。
- [x] Webでfixtureを選択／再生できるstub UIを作る。
- [x] camera permission、lifecycle、画面破棄、追加読取停止、resource解放をViewModelとfixture adapterで管理する。本番SDK adapterはDeferredとする。
- [x] 音声player／AudioSession adapterを作り、初期化、prepare、play開始、停止、破棄を計測可能にする。
- [x] `HapticFeedbackService`、意味ベースのenum、Web no-op、test fakeを作る。
- [x] 画像認識確定時の音声／Hapticの重複抑止、debounce、background／dispose後の無効化を実装する。

### P2: Loggingと例外処理

- [x] Talkerのadapterを実際のRouter、Dio、provider、outbox、authへ接続する。
- [x] route logを固定route ID／screen IDだけにし、runtime type fallbackを廃止する。
- [x] event catalog、operation ID／flow IDの相関、performance計測境界を型付きで定義する。
- [ ] debugでproviderのstate／error実値、Dioのheader／body／URL、native SDK logを確認できるようにする。
- [x] 実Dio `FusedTransformer`のresponse decode失敗をoperation／context付きで親loggerへ集約し、同一区間の二重traceを防ぐ。
- [ ] 本番native SDK adapter導入時にnative callback／MethodChannel例外を親loggerへ集約する。
- [x] Crash reportingのtyped transport境界、fatal／non-fatal分類、重複排除、初期化失敗時No-opを実装する。
- [ ] Deferred: Firebase project設定時に実Crashlytics adapterを接続し、test crash／non-fatalとsymbolicationを確認する。
- [x] release telemetryへ送るerrorとcontextを正規化し、token、payload、認識値、raw image、path／queryを除外する。

### P3: CI/CD、配布、更新

- [ ] Deferred: GitHub ActionsとFastlaneを導入し、BundlerでFastlaneを固定する。
- [ ] Deferred: flavor、bundle ID／application ID、署名、Store app、trackの対応を一元化して事前検証する。
- [ ] Deferred: build／uploadと審査提出／公開を分離し、prodはGitHub Environment等で保護する。
- [ ] Deferred: dSYMとFlutter／Android debug symbolをreleaseへ対応付けてuploadする。
- [ ] Firebase Remote Configによる必須／推奨更新とメンテナンス状態を実装する。
- [ ] OTA abstractionの境界だけ先に設計し、Shorebird updater自体は基本機能とStore配布後に追加する。
- [ ] OTA導入時にrelease／patch／track、署名、段階配信、rollback、監査をCIへ追加する。

### Deferred

- [ ] 本番画像認識SDKのadapterと実機性能評価。
- [ ] Shorebirdの実導入。
- [ ] 永続read cache、offline-first framework、双方向同期。
- [ ] Web専用UX、PWA、browser storage、Deep Link。
- [ ] 詳細なアクセシビリティ基準とdesign tokenへの反映。
- [ ] Windowsを正式対象にしたCI。構造上の対応可能性はP0から維持する。

## 検証バックログ

### 自動化して継続実行する検証

- [x] 全packageのformat、analyze、unit／widget／contract test。
- [x] OpenAPI入力と`swagger_parser`生成Dart client、Go strict server、l10n生成物の同期を生成差分checkで検証する。
- [x] 日本語／英語ARBのkey、placeholder、metadata、未翻訳、生成差分。
- [x] Web buildにより`dart:io`やnative-only pluginの共通層への混入を検出する。
- [x] flavor定義、fnox profile、application ID、bundle ID、表示名、icon、callback scheme材料の静的対応整合性。Auth0 tenant上の完全なcallback URLは外部環境で確認する。
- [x] route config validatorの正常系、未知screen、重複、循環、到達不能、parameter不正、locale名欠落fixture。
- [x] scopeの生成／dispose回数をobserverで検証し、子画面pop、業務root離脱、logout、認証期限切れを網羅する。
- [x] Formのvalidation、dirty、二重送信、error focus、離脱確認、強制session破棄。
- [x] Semantics identifierの存在、screen内重複、動的value、loading／error状態。
- [x] outboxのtransaction、再起動復元、自動送信、backoff、retry上限、恒久失敗、競合、成功削除、logout破棄、容量上限。既存testは回帰として維持し、focused verificationは関連変更時に限る。
- [x] API client／認証／画像認識／Hapticの共通contract testをnative fakeとWeb stubへ適用する。
- [x] Flutter標準`integration_test`でapp bootstrapと主要smoke flowを実行できる状態を維持する。
- [ ] Patrolでpermission、Auth0 WebView、background復帰、認証期限切れ、camera／audio割り込みを検証する。

### 導入時または変更時に実施する検証

- [x] `mise` taskをmacOSで実行し、引数転送とfnox profile選択を確認する。Linux／WindowsはDeferredとする。
- [ ] dev／stg／prodを同一端末へ同時installし、API／Auth0／icon／表示名が混ざらないことを確認する。
- [x] iOS pluginがSPMだけで解決され、iOS `Podfile`なしでdev FlavorのSimulator debug build／launchが成功することを確認する。release実機は外部環境待ちとする。
- [ ] splash生成後に各flavorのnative launch画面とFlutter Splashの切替を確認する。
- [x] Talker導入条件を変更した時はrelease size analysisと成果物を調べ、到達可能codeやnative componentが混入しないことを確認する。2026-08-23にAndroid dev release AABを`--analyze-size --target-platform android-arm64`で生成し、size reportへTalkerの到達可能symbolがないことと、追加native componentがないことを確認した。同日、全Repository／UseCaseを包む独自Development Trace generator自体を撤去した。
- [ ] Crashlyticsのtest crashとnon-fatalが各flavorでsymbolicateされ、release telemetryに機密値がないことを確認する。
- [ ] outbox DBがiCloud Backup／Android Auto Backupへ含まれないことをrelease buildで確認する。
- [ ] OTA導入後はStore binaryとpatch互換性、rollback、native／asset変更のpatch拒否を確認する。

### 実機・計測が必要な検証

Pixel 10 Pro Android emulatorのHTTP profile 96 sampleはmobile runtime上の暫定証拠として取得済みだが、
実機性能項目の完了条件には含めない。iOS Simulatorのdebug diagnosticも同様に性能baselineへ使用しない。

- [ ] iOS音声開始時の約250 ms blockを、Dart TimelineとInstrumentsでDart UI isolate／iOS main threadへ切り分ける。
- [ ] 同一端末、release build、初回／再生2回目、local／network、player再利用有無で音声libraryを比較する。
- [ ] scanner単独、audio単独、Haptic単独、同時実行でframe time、hang、RNA／freeze report、memory、発熱を比較する。
- [ ] HTTPをrequest encode、socket wait、response受信、gzip展開、JSON decode、OpenAPI model変換、state更新、first frameへ分解し、通信待ちとmain isolate上のCPU処理を切り分ける。
- [ ] small／large JSON、gzip有無、初回／warm connection、Talker bodyログ有無を比較し、idle/control条件との差分を含めてiOS App HangとAndroid ANR／frameへの影響を実機で計測する。
- [ ] `FusedTransformer`の50 KiBと候補thresholdについて、decode時間、isolate起動／転送、UI frameへの影響を比較する。
- [ ] 画像認識SDK導入後にcamera起動、読取時間、frame drop、background復帰、resource解放をiOS／Androidで確認する。
- [ ] 大規模ListView／Sliverのlazy buildとdispose、rebuild範囲、scroll時memoryをDevToolsで確認する。

## 機械的ガードの設計

### 1. 標準Analyzer／lintで直ちに防ぐ

`flutter_lints`を基礎に、少なくとも以下を明示的に有効化する。Dartのstrict modeは暗黙の`dynamic`混入を抑えるため、monorepo移行前に導入する。

| 設定／lint | 防ぐもの |
| --- | --- |
| `strict-casts`／`strict-inference`／`strict-raw-types` | API payloadやroute parameterでの暗黙dynamic、raw generic |
| `avoid_print` | `print`／一部の直接console出力の混入 |
| `discarded_futures`／`unawaited_futures` | 送信処理などの意図しないfire-and-forget |
| `use_build_context_synchronously` | await後に破棄済みcontextを使う遷移／Dialog |
| `cancel_subscriptions`／`close_sinks` | StreamSubscription／sinkの解放漏れ |
| `avoid_dynamic_calls` | `dynamic`経由の実行時error |
| `depend_on_referenced_packages`／`implementation_imports` | 未宣言依存、他packageの`src`直接参照 |
| `always_use_package_imports` | `lib`内の相対importによる境界の曖昧化 |
| `document_ignores`／`unnecessary_ignore` | 根拠のないlint抑制、不要になった抑制 |
| `prefer_const_constructors`／`prefer_const_declarations` | 不要なWidget／値の再生成 |
| `use_key_in_widget_constructors` | Widget identityの指定漏れ |
| `avoid_web_libraries_in_flutter` | Flutter共通コードへの不適切なWeb library依存 |

`discarded_futures`と`unawaited_futures`は補完関係にある。意図したbackground処理だけ`unawaited(...)`とし、失敗通知責務をコード上で明示する。

### 2. API設計でコンパイル時に防ぐ

lintより確実なものは型とconstructorで防ぐ。

- 主要操作、入力、動的表示Widgetの`SemanticId`を型付きcatalogから`Semantics.identifier`へ指定する。
- automation ID、route ID、screen ID、log event ID、retry policy IDを文字列ではなく型付きcatalogにする。
- Navigation Intent、UiEffect、AppError、Form error、retry policyをsealed class／enumで表す。
- ViewModelが受け取る依存をRepository／Service interfaceに限定し、Dio、GoRouter、BuildContext、native SDK型を公開APIへ出さない。
- Clock、UUID、Haptic、image recognition、audio、outbox、loggerをprovider override可能なinterfaceにする。
- user入力、route parameter、API DTO、domain valueを別型にし、`Map<String, dynamic>`を境界外へ持ち出さない。

### 3. プロジェクト内Analyzer Pluginで防ぐ

Dart 3.10以降の新Analyzer Pluginは、workspace rootの`analysis_options.yaml`から複数pluginを設定でき、`flutter analyze`とIDEの両方へcustom diagnosticを出せる。旧`analyzer.plugins`形式ではなくトップレベル`plugins`形式を使用する。

最初は誤検知が少なく価値の高い規則だけを実装する。

#### 第1段階: error扱い

- UI層以外からの`showDialog`、`showModalBottomSheet`、`ScaffoldMessenger`直接利用。
- ViewModel／data／domainからの`BuildContext`、`Navigator`、`GoRouter`参照。
- logging package外からの`Talker`、`print`、`debugPrint`直接利用。
- Clock実装とtest以外からの`DateTime.now()`直接利用。
- Haptic adapter外からの`HapticFeedback`直接利用。
- API package外からの`Dio`、画像認識package外からの本番SDK型参照。
- route定義／resolver外からの文字列pathによる`go`／`push`。
- `Semantics.identifier`またはautomation IDへの文字列補間、非const文字列、表示値の流用。
- `ui/<feature>`同士の直接import、`design_system`からapp／Riverpod／Repositoryへの逆依存。
- `lib`配下の`utils`／`helpers`／`common`など禁止した所有者不明directoryへの新規配置。

#### 第2段階: warningから開始

- feature画面での生の主要操作Widget利用。design system wrapperへ移行できる範囲を測ってからerror化する。
- 利用者向けWidget propertyの文字列literal。`Text`だけでなくlabel、hint、tooltip、Semantics labelを対象にし、test／debug／技術IDを除外する。
- design token外の`Color`、文字size、余白literal。業務上の例外が多いため初期はwarningとする。
- `StatefulWidget`／`ConsumerStatefulWidget`。禁止せず、許容するController／Focus／Animation等の理由をannotationまたはコメントで確認する。
- `@Riverpod(keepAlive: true)`。所有scopeと寿命理由のdocumentationを要求し、一律禁止しない。
- `ref.watch`で大きなstate全体を監視する候補。静的解析だけではrebuild負荷を確定できないため、診断は助言に留める。

公式Analyzer Pluginはcustom diagnostic、quick fix、assistを提供できるため、規則が安定した後にautomation ID wrapperへの置換やl10n key作成補助をquick fixとして追加できる。

### 4. 構造検査toolで防ぐ

AST一個だけでは判断しづらいリポジトリ全体の整合性は、`tools/checks`のBun／TypeScript CLIへ集約し、`mise` taskから実行する。型検査はtsgo、lint／formatはBiomeを使用し、`sh`を量産しない。

- package／directory間import graphと循環依存。
- 生成コード実行後の差分。
- ARB key／placeholder／metadata／未翻訳。
- flavor、fnox、native ID、Scheme、product flavor、icon、callback scheme材料の対応。tenant上の完全なcallback URLは外部環境で検証する。
- source／asset／設定内のシークレット候補とコミット禁止file。
- iOS `Podfile`の不在とSPM設定、Web build対象へのnative-only import。
- route registryとfixtureのscreen ID対応。
- automation IDのcatalog外生成と生の`Semantics.identifier`を拒否し、catalogの空値／重複をtestで検証する。
- 禁止directory名、絶対path、OS固有shell commandの共通taskへの混入。

### 5. Widget／contract／integration testで防ぐ

静的解析では実際のWidget treeやlifecycleを保証できないため、以下はテストを品質ゲートにする。

- Semantics tree上のidentifier存在、重複、label／value／enabled／selected状態。
- scopeとproviderの生成／dispose、subscription／camera／audio resource解放。
- rebuild後のUiEffect／Navigation Intent重複実行。
- route graphの到達可能性とback stack。
- dirty form、error focus、global overlayの優先度と直列化。
- outboxとretryの状態遷移、transaction、再起動、logout境界。
- native permission、WebView、camera、audio、background復帰はPatrol。

### 6. Review Skillに残すもの

以下は機械判定の誤検知が大きいため、project-local Review Skillのチェックリストで補完する。

- 状態のscope選択が業務上の寿命と一致しているか。
- StatefulWidgetがUI lifecycleに限定されているか。
- 共通Widgetへの昇格が利用回数ではなく責務と変更理由に基づくか。
- UseCase、package、global overlayを過剰に追加していないか。
- Semanticsへ公開する状態がテストに必要十分で、機密値や内部計算を漏らしていないか。
- retry、idempotency、offline時のUXが対象操作の業務意味と一致するか。
- lint ignoreに具体的な理由と狭い適用範囲があるか。
- native SDK、SPM、Privacy Manifest、最低OS、license、release sizeへの影響を確認したか。

Review Skillは`flutter analyze`やtestの代替にせず、CI結果と差分を読んで意味上の妥当性だけを確認する。

## 推奨する導入順

1. strict modeと標準lintを追加し、現行コードをcleanにする。
2. P0のnative flavorとcross-platform taskを完成させる。
3. app骨格、scope、l10n、design systemの最小実装を作る。
4. automation IDを必須にする共有WidgetとSemantics test helperを先に作る。
5. route validator、動的routing、Formの代表画面を実装する。
6. API／retry／Drift outboxを実装し、再起動を含むcontract testを作る。
7. 画像認識stub、audio、Hapticを組み合わせた代表業務フローを作る。
8. 実装中に繰り返し発生した違反だけをAnalyzer Pluginへ昇格する。
9. Patrol／CI／Fastlane／Crashlyticsを接続し、実機性能を計測する。
10. 基本機能とStore配布確立後にOTAを追加する。

## 判断

最初から大規模なcustom lint一式を作るのは過剰である。標準lint、型付きAPI、testで大半を防ぎ、プロジェクト固有で繰り返し発生する違反だけを新Analyzer Pluginへ追加するのが妥当である。

特にSemanticsは、identifierの動的生成をAnalyzerで禁止し、共有Widgetのrequired引数で付与漏れを減らし、実tree上の存在と重複をwidget testで確認する3層構成が最も確実である。

## 参考

- [Dart: Analyzer plugins](https://dart.dev/tools/analyzer-plugins)
- [Dart: Customizing static analysis](https://dart.dev/tools/analysis)
- [Dart: Linter rules](https://dart.dev/tools/linter-rules)
- [Dart: discarded_futures](https://dart.dev/tools/linter-rules/discarded_futures)
- [Dart: unawaited_futures](https://dart.dev/tools/linter-rules/unawaited_futures)
- [Dart: document_ignores](https://dart.dev/tools/linter-rules/document_ignores)
