# コンセプト検証アプリ提案

## 1. 結論

コンセプト検証用アプリとして、倉庫・店舗・現場で行う「棚卸／入荷検品」を題材にした **FieldFlow PoC（仮称）** を提案する。

利用者はログイン後、最大8件の動的メニューから業務を選ぶ。各業務はStep 1の一覧で処理対象を選択し、Step 2の一覧で対象データに対する確認、編集、スキャン、送信等のアクションを行う。通信できない場合は更新をoutboxへ保存し、オンライン復帰後に自動送信する。

この題材は以下を一つの自然な業務フローで検証できる。

- App／Login session／Business flow／Pageのprovider寿命
- ロードデータによる動的メニューと動的route graph
- MVVM、Repositoryをsource of truthとする単方向データフロー
- 入力validation、dirty離脱、二重送信抑止
- 画像認識adapterとスタブ
- 音声、Haptic、カメラ相当処理の同時実行
- Drift outbox、online復帰、自動送信、失敗識別
- 日本語／英語、Semantics、Patrol／Marionetteによる自動操作
- Native中心、Webはスタブを利用した補助実行環境という責任分界

単なる部品カタログではなく、実際の利用順序と失敗条件を持つ縦切りの業務フローとして実装する。技術検証だけに必要な操作は、`dev` flavorでのみ表示するValidation Labへ分離する。

## 2. 検証目的

### 2.1 最優先で検証する仮説

1. Riverpodのfamilyとauto-disposeを用いて、Navigator subtreeと業務上の状態寿命を無理なく一致させられる。
2. Login後に取得した設定snapshotから、登録済み画面だけを使った動的route graphを安全に構築できる。
3. ViewModelへ業務状態を集約しながら、Widget分割と`select`でrebuild範囲を抑えられる。
4. 即時送信とoutbox再送で同じRepository、error分類、retry policyを利用できる。
5. 本番画像認識SDKを組み込まずに、将来のSDK adapterと同じcontract、lifecycle、結果処理を検証できる。
6. スキャン確定時の音声とHapticを、重複実行やiOS main threadの長時間blockを起こさず制御できる。
7. Semanticsをテスト用の裏口にせず、アクセシビリティと自動操作の共通contractとして利用できる。

### 2.2 副次的に検証する仮説

- Pub workspaceによる小規模monorepoを、過剰なpackage分割なしで運用できる。
- macOS／Linuxで共通のmise taskを利用し、WebとAndroidを含む日常開発を再現できる。
- flavor、fnox、Firebase、Auth0、Store向け識別子を混在させず管理できる。
- Talkerのdebug診断とCrashlyticsのrelease診断をアプリ固有interfaceで分離できる。

## 3. 想定利用シナリオ

### 3.1 基本シナリオ：棚卸

```text
Native Launch Screen
  -> Flutter Splash／Bootstrap
  -> Login
  -> Session loading
  -> Dynamic Menu
  -> 棚卸業務を開始
     -> Step 1：対象一覧から棚卸タスクを選択する
     -> Step 2：対象商品一覧を表示する
        -> 商品コードを読み取る
        -> 数量または状態を修正する
        -> 選択項目または一覧全体へアクションを実行する
        -> 更新結果を表示する
  -> BackでMenuへ戻る
```

業務開始時に`flowInstanceId`を発行する。棚、読取済み商品、処理状態はBusiness flow scopeで保持し、数量編集、確認画面等の一時的な表示状態はPage scopeで保持する。

子画面から戻った場合はBusiness flow stateを維持し、Menuまで戻った場合はBusiness flowと配下Pageの状態を破棄する。

### 3.2 オフラインシナリオ

```text
棚卸結果を確定
  -> 即時送信
     -> 一時的な通信失敗
        -> update requestをoutboxへ保存
        -> 画面では「端末へ保存済み／未送信」を表示
  -> アプリ終了
  -> 再起動、ログイン、Session loading
  -> online復帰を検知
  -> 同じretry policyで自動送信
     -> 成功：完了event後にoutbox recordを削除
     -> 恒久失敗：failedとして状態確認画面へ表示
```

送信キューへ保存できたこととserver更新成功を別状態として表示する。読み取りデータ自体は再起動後まで保持しない。

### 3.3 認証期限切れ／logoutシナリオ

- 認証期限切れ時は業務route graph、Navigation Intent、Business flow、Page、Login sessionを破棄してLoginへ戻す。
- 未送信outboxがあるlogoutでは件数を表示し、中止または破棄してlogoutを選択させる。
- 再ログイン後はMenuから開始し、以前の業務画面へ復帰しない。
- 別ユーザーへFilter、cache、outbox、業務状態を引き継がない。

## 4. 画面構成

### 4.1 固定画面

| 画面 | 主な役割 | 主なscope |
| --- | --- | --- |
| Native Launch Screen | Engine初期化中の表示 | Native |
| Flutter Splash | 設定、DB、SDK、認証sessionの初期化 | App |
| Login | Auth0または開発用Fake login | App |
| Session loading | current user、menu、route graphの取得・検証 | Login session構築前 |
| Menu | 検証済みsnapshotから業務を表示 | Login session |
| Session config error | route graph等の取得／検証失敗と再試行 | App／Login transition |
| Sync status | pending／failed件数と詳細、手動再試行、破棄 | Login session |

### 4.2 動的業務画面

| screen ID例 | 画面 | 検証内容 |
| --- | --- | --- |
| `workflow.step1.list` | Step 1対象一覧 | flow生成、filter、paging、対象選択 |
| `workflow.step2.list` | Step 2明細一覧 | flow state共有、paging、複数選択 |
| `inventory.scan` | 連続スキャンaction | adapter、重複排除、音声／Haptic、lifecycle |
| `inventory.item` | 商品詳細／数量入力action | Page scope、validation、dirty離脱 |
| `workflow.action.result` | action結果 | 二重送信、retry policy、outbox |

初期PoCでは「棚卸」だけを完全な縦切りとして実装する。初期メニューは設定により0〜8業務を表示できるものとし、「入荷検品」等の追加業務は同じStep 1／Step 2 screen registryを異なる設定とfixtureで構成できることだけを確認する。

### 4.3 Validation Lab（dev限定）

業務画面へ検証用toggleを混入させず、以下を独立した開発用画面に集約する。

- route／menu fixtureの選択
  - 選択結果は次回のSession loadingで反映し、操作中にgraphをhot updateしない。
- 正常、未知screen、重複path、循環、到達不能、locale不足のfixture実行
- scanner stubの成功、重複、複数候補、timeout、permission拒否、SDK error
- online／offline、一時障害、恒久障害、悲観lock競合の疑似切替
- providerの生成／dispose／invalidate履歴
- 音声の初回／再利用時の計測、Hapticの意味別実行
- global overlay、feature error、認証期限切れの疑似発火
- Semantics identifierと現在の有限状態の確認

Validation Labは`prod`のmenu／route graphへ含めない。業務実装がValidation Labのproviderやfixtureへ逆依存しないよう、すべて既存interfaceのoverrideとして注入する。

## 5. 状態と責任分界

### 5.1 scope配置案

| scope | 状態・依存 | 終了条件 |
| --- | --- | --- |
| App | flavor設定、Router、DB、HTTP client、logger、AudioSession、音声engine、SDK基盤、clock、UUID | process終了 |
| Login session | current user、権限、menu／route snapshot、ユーザー依存cache、同期状態 | logout／認証期限切れ |
| Business flow | 対象棚、読取済み商品、重複排除状態、編集中の業務結果、operation ID | Menuへ戻る／session終了 |
| Page | 入力field、dirty、focus対象、局所loading、scroll、選択状態 | page pop／flow終了 |

filterは利用範囲に応じて配置する。棚卸業務内だけで使うfilterはBusiness flow、ログイン中の全業務で共有する拠点filterはLogin sessionとし、再起動後には復元しない。

### 5.2 更新経路

```text
View
  -> Inventory ViewModel
     -> Inventory Repository
        -> API Service または Outbox Service

Scanner View
  -> ImageRecognitionSession
     -> 正規化したScanResult
        -> Inventory ViewModel
```

- ViewModelは`BuildContext`、`GoRouter`、Dio、Drift、本番SDK型を受け取らない。
- ViewModelは型付きNavigation IntentとUiEffectを公開し、Viewが`ref.listen`で実行する。
- Repositoryを即時送信とoutbox追加の判断境界とする。
- Serviceは外部接続に限定し、WidgetやViewModelを直接通知しない。
- UseCaseは複数Repositoryをまたぐ処理が実際に発生するまで追加しない。

## 6. 動的routing案

Session loadingで以下の流れを一度だけ実行する。

1. menu definitionとroute definitionを取得する。
2. schema version、ID、path、親子関係、到達可能性、locale名を検証する。
3. `screenId -> builder`の静的registryと照合する。
4. `RoutingConfig`へ変換する。
5. menuとroute graphを同じimmutable snapshotとしてLogin sessionへ保持する。
6. Menuを表示する。

画面間の業務データはroute `extra`へ入れず、`flowInstanceId`／`pageInstanceId`でprovider familyを参照する。pathには必須ID、queryには任意の表示条件だけを使用する。

同一screenの重複pushは原則拒否する。棚卸対象が異なる同一screenを複数stackする機能は初期PoCへ含めない。

## 7. データモデル案

初期実装で必要な型を以下に限定する。

- `SessionId`、`FlowInstanceId`、`PageInstanceId`、`OperationId`
- `MenuDefinition`、`RouteDefinition`、`RouteGraphSnapshot`
- `Warehouse`、`InventoryTask`、`InventoryLine`
- `ScanResult`、`ScanCandidate`、`ScanFailure`
- `InventoryUpdateRequest`
- `RetryPolicyId`、`AppError`
- `OutboxEntry`、`SyncSummary`、`SyncFailure`
- `NavigationIntent`、`UiEffect`

Wire DTO、Drift row、本番SDK modelと上記modelを分離する。業務modelへ`Map<String, dynamic>`を持ち込まない。

### 7.1 初期API一覧

初期OpenAPIは以下の5操作から開始する。定義本体は`openapi/openapi.yaml`をsource of truthとする。

| API | 用途 |
| --- | --- |
| `GET /v1/session/configuration` | current user、最大8業務のmenu、route、screen／action設定を一括取得 |
| `GET /v1/workflows/{workflowId}/step-1/items` | 選択可能なStep 1一覧をcursor pagingで取得 |
| `GET /v1/workflows/{workflowId}/step-2/items` | Step 1選択IDを指定し、Step 2一覧と実行可能actionを取得 |
| `POST /v1/workflows/{workflowId}/actions/{actionId}` | Step 2の単一／複数対象へ更新actionを実行 |
| `GET /v1/operations/{operationId}` | timeoutまたは非同期受付後にaction結果を照会 |

Auth0が認証を担当するため、API独自のlogin／token発行endpointは定義しない。更新actionは`Idempotency-Key`とclient operation IDを必須とし、即時送信とoutbox再送で同じrequestを使用する。

業務ごとの項目が確定するまでは一覧表示用の共通field表現を使用する。ただし任意のWidgetや処理をserverから注入せず、未知の`workflowId`、`screenId`、`actionId`はSession loadingで拒否する。業務固有のvalidationやpayloadが確定した時点で、汎用fieldを増やすのではなく明示的なschemaへ分割する。

### 7.2 API契約の未決事項

実装開始前に、少なくとも以下を決定してOpenAPI、fixture、contract testへ同時に反映する。

- Step 2のactionを一覧内で完結させるか、登録済みのaction画面へ遷移させるか。後者の場合はserver任意値ではなくcode側registryへ結び付く型付きkeyを定義する。
- `entire_step`がserver上のquery全件、端末でload済みの全件、または選択tokenで固定した集合のどれを指すか。cursor paging、500件上限、version競合との関係も固定する。
- POST応答を受け取れずserver発行`operationId`を取得できない場合の照会方法。clientが既知のIDによる照会、同一idempotency keyでの安全な再送、または両方を契約化する。
- outboxへ保存したrequestがどのconfiguration／action contract versionに基づくか。再送時に非互換な定義変更を検出し、別の意味で実行しないようにする。
- `processing`、`completed`、`failed`、`partially_completed`ごとの`result`／`error`必須条件と、成功後にStep 2を再取得するかresponseで表示状態を更新できるか。
- OpenAPI exampleと共有JSON fixtureのどちらをfake実装、semantic validator、contract testのsource of truthにするか。

`mise run api:validate`はOpenAPI文書の構造妥当性のみを確認する。上記の相互参照、状態依存条件、idempotency、version互換性はfixtureを使ったsemantic／contract testで検証する。

## 8. package／directory構成案

monorepo構造自体も検証対象にするが、最初から全候補packageを作らない。

```text
apps/
  business_app/
    lib/
      bootstrap/
      app/
      config/
      routing/
      ui/
        core/
        splash/
        login/
        menu/
        inventory/
        sync_status/
        validation_lab/
      domain/
      data/
    test/
    integration_test/
packages/
  design_system/
  image_recognition/
tooling/
```

最初に分離するpackageは以下の2つとする。

- `design_system`: 業務知識を持たないUI primitive、token、Semantics／automation ID contract
- `image_recognition`: SDK非依存interface、共通model、fixture、Web／native stub

`app_core`、`api_client`、`auth`は、公開APIと独立したcontract testが必要になった時点で昇格する。PoC開始時に形式上のpackageだけを量産しない。

## 9. platform別実装

| 機能 | iOS／Android | Web |
| --- | --- | --- |
| 認証 | Auth0 | Auth0 WebまたはFake session |
| scanner | 初期はfixture stub、後で本番SDK adapter | fixture選択／順次再生UI |
| outbox | Drift／SQLiteで永続化 | in-memory実装 |
| 音声 | `flutter_soloud`、事前loadしたWAV | 対応範囲で再生またはno-op |
| Haptic | Flutter `HapticFeedback` adapter | no-op |
| Crash | Crashlytics | 対象外 |
| E2E | integration_test＋Patrol | integration_testのsmoke中心 |

WebはUI、ViewModel、routing、fixture、contractの確認用とし、SQLite WASM、PWA、Web専用offline、Web専用UXは実装しない。

## 10. 検証シナリオと合格条件

### 10.1 provider lifecycle

- 子画面push中はBusiness flowと親Page stateが維持される。
- 子画面popで子Page providerだけがdisposeされる。
- Menuまで戻るとBusiness flowと配下Page providerがdispose／invalidateされる。
- logout／認証期限切れでLogin session以下が破棄される。
- Timer、Stream、cancel token、scanner sessionが同じ終了境界で解放される。

widget testで生成／dispose回数と`ref.onDispose`実行を検証する。

### 10.2 dynamic routing

- 正常fixtureからmenuとroute graphを構築できる。
- 未知screen、重複name／path、循環、存在しない親、到達不能、locale不足をSession loadingで拒否できる。
- validation失敗時にMenuを表示せず、再試行とlogoutを選択できる。
- operation中に設定snapshotが変化しない。
- back操作が遷移元へ戻り、固定Menuへの直接遷移にならない。

validator unit testと主要stackのwidget testで検証する。

### 10.3 form

- 入力開始後にclient validationを表示する。
- server field errorを型付きfield IDへ対応付け、最初のerrorへscroll／focusする。
- 送信中はbuttonを非活性にし、ViewModelも重複実行を拒否する。
- dirtyな画面のbackで確認Dialogを表示する。
- 認証期限切れ等の強制teardownではdirty Dialogが遷移を妨げない。

ViewModel unit testとwidget testで検証する。

### 10.4 outbox

- enqueueと関連ローカル更新がtransaction境界で一貫する。
- process再起動後もpending操作を復元できる。
- online復帰後に利用者操作なしで再送する。
- 成功後にeventを通知し、recordを削除する。
- 一時障害、悲観lock競合、validation、権限不足、競合を異なるpolicy／状態で扱う。
- 最大試行回数後もfailedを保持し、再試行または確認後破棄ができる。
- logout時に未送信件数を表示し、継続時はユーザー固有queueを削除する。
- 同じidempotency keyで二重更新しない。

Repository／Drift integration testを中心に検証し、online復帰と再起動をintegration testで補う。

### 10.5 scanner、音声、Haptic

- 重複したScanResultを一度だけ確定する。
- 確定時だけsuccess feedbackを実行し、frameごとに音声／Hapticを発火しない。
- page破棄、background、permission拒否、SDK errorでsessionを安全に停止する。
- scanner、音声、Hapticの各単独条件と同時条件を比較できる。
- iOS release実機で初回／2回目以降の音声開始をDart TimelineとInstrumentsへ記録できる。

contract test、widget test、Patrol、実機計測に分けて検証する。性能の合格閾値は初回baseline取得後に決め、debug buildの体感だけで判断しない。

### 10.6 automation／accessibility

- 各主要画面を固定identifierで識別できる。
- 主要操作、重要表示値、loading、completed、failed、disabled、DialogをSemanticsから判定できる。
- identifierはlocaleや業務値で変化せず、画面内で重複しない。
- 日本語、英語、長文、large textで主要操作を失わない。
- テストは固定sleepではなく有限状態の変化を待つ。

widget testを品質ゲートとし、native UIが関与する部分だけPatrolで確認する。

### 10.7 データ量／scroll性能

- 画面機能の確認には小規模fixtureを使用できるが、性能評価を2棚・数商品のデータだけで完了しない。
- 一覧の通常検証は数十〜数百件、業務や対象によって件数が増える明細は1,000〜2,000件以上を再現できる決定的なfixture生成器を用意する。
- 小規模、標準、大量のdata profileを切り替え可能にし、同じseed／profileから同じID、表示値、並び順を生成してtestを再現可能にする。
- `ListView.builder`／`SliverList`等のlazy buildを使用し、初期表示で非表示行を全件Widget化しないことをwidget testで確認する。
- 長い一覧での連続scroll、末尾到達、選択状態、入力値、戻る操作、追加読み込み中の表示を確認する。ページングを導入する場合は境界での重複／欠落も検証する。
- debug buildの体感や環境依存の短い時間閾値だけを合否条件にせず、profile／release buildでframe time、jank、build回数、メモリ量を計測してbaselineを記録する。

大量fixtureの既定表示は開発中の用途に応じて選択し、通常のsmoke testを不必要に遅くしない。大量data profileはValidation Labまたは専用testから明示的に選択する。

## 11. 実装フェーズ

### Phase 0: 土台

- Pub workspace化と`apps/business_app`への移動
- `design_system`、`image_recognition` package作成
- bootstrap、flavor、fnox、l10n、logger、clock、UUIDのcomposition root
- 固定route、Native Splash、Flutter Splash
- CIのformat、analyze、test、Web build

### Phase 1: Sessionと動的routing

- Fake loginから開始し、Session loading、menu／route fixture、validatorを実装
- Login session／Business flow／Pageのfamilyとlifecycle hostを実装
- provider lifecycle testを先に作成
- 基本が安定した後にAuth0 adapterを接続

### Phase 2: 棚卸vertical slice

- scanner stub、棚卸ViewModel、review、submitを実装
- form validation、dirty離脱、UiEffect、Semanticsを実装
- 日本語／英語fixtureと画面を整備
- integration_testで主要smoke flowを作成

### Phase 3: offline／observability

- Drift outbox、retry policy、online復帰、自動送信を実装
- sync status画面、logout確認、恒久失敗処理を実装
- Talker、Dio、Riverpod、Router、performance traceを接続
- Firebase設定が用意できたflavorへCrashlytics adapterを接続

### Phase 4: native quality

- 音声、AudioSession、Hapticを接続
- Validation Labのscanner／network／route fixtureを整備
- Patrolでpermission、background復帰、認証期限切れ、audio割り込みを検証
- iOS／Android release実機で性能とresource解放を計測

### Phase 5: 配布・更新境界

- GitHub Actions＋Fastlaneでstg配布まで実行
- flavorとStore識別子、symbol upload、Remote Configを検証
- OTAはadapter境界だけ確認し、実導入は基本機能とStore配布後に判断する

## 12. PoCで作り込まないもの

- 本番画像認識SDKそのものと認識精度評価
- 実在する倉庫、商品、個人情報を使用するbackend
- 複雑な在庫計算、承認workflow、詳細なクライアント認可
- 読み取りデータの永続cache、完全なoffline-first、双方向同期
- Web専用UX、PWA、browser永続outbox
- 同一screenの汎用的な複数instance stack
- background audio、通知、Deep Link
- OTA patch配信の本実装
- Datadog等の追加observability platform

## 13. 成果物

- iOS／Android／Webで動作する棚卸vertical slice
- 正常／異常route fixtureとvalidator
- scanner adapter contractとfixture stub
- Drift outboxと同期状態interface
- provider lifecycle、routing、form、outboxの自動test
- Semantics identifier catalogと主要画面のautomation contract
- iOS音声開始、scanner／audio／Haptic同時実行の計測結果
- 検証結果から更新した`docs/concept.md`および必要なADR

## 14. 推奨する最初のマイルストーン

最初のマイルストーンは、実API、Auth0、本番SDK、SQLiteを接続せず、以下をfixture／in-memory実装で完成させる。

1. Splash -> Fake Login -> Session loading -> Dynamic Menu
2. Menu -> 棚卸開始 -> Scan stub -> 商品編集 -> Review -> Fake submit
3. 子画面pop、Menu復帰、logoutでproviderが意図どおり破棄されるtest
4. 正常／不正route fixtureのvalidator test
5. 日本語／英語と主要Semanticsを用いたintegration smoke test

この段階でscopeとroutingが成立しない場合、DB、Auth0、native SDKを追加する前に設計を修正できる。成立した後にDrift outbox、実認証、音声／Haptic、Patrolを順に接続することで、問題の切り分けを容易にする。
