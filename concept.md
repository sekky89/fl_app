# 業務アプリ向けアーキテクチャ検証 PoC

## 目的

中〜大規模の Flutter 業務アプリを想定し、保守性、テスト容易性、オフライン動作、パフォーマンス、ネイティブ SDK 連携を検証する。

本アプリは、実案件へ転用可能なアーキテクチャと開発手法の検証を目的とする。本番で利用予定の画像認識 SDK は組み込まず、同一インターフェースを実装するスタブへ置き換える。

## 対象プラットフォーム

- iOS
- Android
- Web
  - UI、状態遷移、ポータビリティおよびスタブ実装の確認を主目的とする。
  - ネイティブ固有機能の品質保証は iOS／Android 実機の integration test で行う。

## Flavor／環境管理

- Flutter の flavor を利用し、最低限 `dev`、`stg`、`prod` を提供する。
- 環境は将来の追加・削除を前提とし、環境名をアプリコードや CI/CD の条件分岐へ散在させない。環境定義と Store 配布先の対応を一元管理する。
- iOS は Scheme／Build Configuration、Android は product flavor を環境定義と対応させる。
- 各環境で、bundle identifier／application ID、表示名、アイコン、API endpoint、認証設定、Deep Link、ログ・監視設定を分離できる構成とする。
- 同一端末へ複数環境をインストールできるよう、少なくとも非本番環境と本番環境の application ID を分ける。
- ビルド時に対象 flavor を必須指定し、指定漏れによって誤った環境へ接続しないようにする。
- `prod` の値を暗黙のデフォルトとして扱わず、環境と配布先の組み合わせをビルド前に検証する。

## 環境依存値／シークレット管理

- 開発ツール、Flutter、Rubyなどのバージョンと共通タスクの入口を `mise` で管理する。
- 環境依存値とシークレットは `mise` と `fnox` を組み合わせて管理し、`dev`、`stg`、`prod` に対応する profile／設定を明示する。
- シークレットの実体、平文の `.env`、署名鍵、Store API key、サービスアカウント鍵をリポジトリへコミットしない。
- ローカル開発と GitHub Actions の双方で、同じ名前と解決規則を用いて必要な値を実行時またはビルド時に注入する。
- 値の必須チェックをビルド開始前に行い、不足、空文字、対象環境との不一致がある場合はfail-fastする。
- ログ、CI出力、ビルド成果物へシークレットを出力しない。必要な一時ファイルはジョブ終了時に破棄する。
- モバイルアプリへ埋め込まれた値は利用者が解析できるため、クライアントシークレットとして扱わない。秘匿が必要な資格情報や認可判断はバックエンド側へ保持する。
- シークレットの保管先、アクセス権、ローテーション、失効手順、緊急時対応の詳細は別途定義する。

## パッケージ構成

- Dart の Pub workspace を利用した monorepo 構成とする。
- アプリ固有機能と再利用可能な機能を package 単位で分離する。
- 初期候補は以下とする。
  - `app_core`: 共通モデル、エラー型、基盤インターフェース
  - `api_client`: OpenAPI 生成コードと Dio 設定
  - `auth`: Auth0 の抽象化と認証状態管理
  - `design_system`: Theme と共通 Widget
  - `image_recognition`: 画像認識インターフェースとスタブ
- 過度な細分化は避け、独立した責務、テスト境界または再利用性がある単位だけを package 化する。

### 推奨ディレクトリ構造

中〜大規模化した段階では、実行可能アプリと再利用 package を分離した以下の構成を基本とする。現在のルートアプリは、monorepo 化のタイミングで `apps/business_app` 相当へ移動する。

```text
.
├── apps/
│   └── business_app/
│       ├── lib/
│       │   ├── bootstrap/
│       │   │   ├── bootstrap.dart
│       │   │   └── app_config.dart
│       │   ├── app/
│       │   │   ├── app.dart
│       │   │   └── providers/
│       │   ├── config/
│       │   ├── routing/
│       │   ├── ui/
│       │   │   ├── core/
│       │   │   │   ├── ui/
│       │   │   │   └── themes/
│       │   │   ├── splash/
│       │   │   │   ├── view_models/
│       │   │   │   └── widgets/
│       │   │   ├── login/
│       │   │   │   ├── view_models/
│       │   │   │   └── widgets/
│       │   │   ├── menu/
│       │   │   │   ├── view_models/
│       │   │   │   └── widgets/
│       │   │   └── sample_feature/
│       │   │       ├── view_models/
│       │   │       └── widgets/
│       │   ├── domain/
│       │   │   ├── models/
│       │   │   └── use_cases/
│       │   └── data/
│       │       ├── repositories/
│       │       ├── services/
│       │       └── models/
│       ├── test/
│       └── integration_test/
├── packages/
│   ├── app_core/
│   ├── api_client/
│   ├── auth/
│   ├── design_system/
│   └── image_recognition/
├── tooling/
├── pubspec.yaml
├── mise.toml
└── fnox.toml
```

- `bootstrap`: flavor設定の読み込み、Flutter binding、SDK初期化、root `ProviderScope` の構築を担当する。
- `app`: アプリ全体のRouter、Theme、root provider overrideなどcomposition rootを配置する。業務機能は置かない。
- `config`: flavorから解決した環境設定とアプリ設定の型を配置する。
- `routing`: route定義、redirect、ShellRoute、routeごとのscope wrapperを配置する。
- `ui`: Flutter公式の構成に合わせ、feature単位でView、ViewModel、UI Stateを近接させる。
- `ui/core`: 同一アプリの複数featureで使用するWidgetとThemeを配置する。別アプリでも再利用する要素は `design_system`へ昇格する。
- `domain`: 複数ViewModel／Repositoryから利用する業務モデルと、必要なUseCaseを配置する。単純な処理のためにUseCaseを量産しない。
- `data`: Repository、Service、API DTOなどを種類単位で配置する。Repositoryはsource of truth、Serviceは外部システムとの接続を担当する。
- `packages`: アプリから独立してテスト・再利用できる境界を置く。packageの公開APIは `lib/<package_name>.dart` など明示したexportに限定する。
- `tooling`: コード生成、検証、CI補助など、アプリ本体へ含めないスクリプトや設定を配置する。
- UIはfeature単位、data／domainは共有される型・責務単位とするハイブリッド構成を採用する。
- 大規模化して独立した所有・テスト・再利用境界が必要になった業務領域だけをworkspace packageへ昇格する。
- feature間連携はRepository／UseCaseまたはapp層のオーケストレーションを介し、UI feature同士の相互importと循環依存を禁止する。
- `utils`、`helpers`、`common`のような所有者不明の大規模ディレクトリを作らず、責務と利用範囲が分かる場所へ配置する。

## アーキテクチャ

- MVVM を採用する。
  - View: UI の描画とユーザーイベントの通知
  - ViewModel: UI State、画面ロジック、非同期処理の状態管理
  - Repository: アプリケーションデータの source of truth
  - Service: API、ローカル DB、ネイティブ SDK など外部システムとの接続
  - UseCase: 複数 Repository をまたぐ複雑な業務処理に限り導入
- Riverpod と `riverpod_generator` を利用する。
- ViewModel は `Notifier`／`AsyncNotifier` を基本とし、画面の状態を不変な State として公開する。
- 永続化すべき状態や業務状態を Widget 内へ保持しない。
- ディレクトリ構成はFlutter公式の例に合わせ、`ui`をfeature単位、`data`／`domain`を責務・型単位で整理するハイブリッド構成とする。

## UI と状態管理

- View は原則として StatelessWidget／ConsumerWidget で構築し、状態管理を ViewModel 側へ集約する。
- StatefulWidget／ConsumerStatefulWidget は、以下のような Widget のライフサイクルに属する一時的状態に限定する。
  - `AnimationController`
  - `TextEditingController`
  - `FocusNode`
  - `ScrollController`
  - OS や Widget ライフサイクルとの連携
- `StatefulWidget` を禁止事項にはせず、ViewModel へ移すべき状態とローカル UI 状態を区別する。
- `ref.watch(provider.select(...))`、Consumer の局所配置、Widget の分割によって再ビルド範囲を限定する。
- 可能な箇所では const constructor を使用する。
- 大規模リストには `ListView.builder`、`SliverList.builder`、`SliverGrid.builder` などの遅延生成を利用する。
- `SliverToBoxAdapter` 内に大規模な `Column` を配置するなど、仮想化を失う構成を避ける。
- パフォーマンス判断は Stateless／Stateful の種別だけで行わず、Flutter DevTools の frame chart と rebuild 情報で計測する。

## 共有Widgetの扱い

Widgetは最初から共通化せず、最も狭い利用範囲で所有する。配置先は次の順序で判断する。

1. 1画面だけで使用する場合はPageと同じfeatureの `ui/<feature>/widgets` に置く。
2. 同じfeature内の複数画面で使用する場合も、そのfeature内に留める。
3. 複数featureで使用するアプリ固有の複合Widgetは、アプリの `ui/core/ui` へ昇格する。
4. 業務概念に依存せず、見た目・操作・アクセシビリティを標準化するWidgetは `design_system` packageへ昇格する。

`design_system` には以下を含める。

- Color、Typography、Spacing、Radius、Elevationなどのdesign token
- Theme／ThemeExtension
- Button、TextField、Dialog、Loading、Empty Stateなど、業務知識を持たないUI primitive
- 一貫したタップ領域、Semantics、エラー表示、disabled／loading状態

`design_system` には以下を含めない。

- Repository、API client、認証、画像認識SDKへの依存
- Riverpod providerや特定ViewModelの直接参照
- 注文、商品、ユーザー権限など特定featureの業務判断
- 特定画面の遷移や副作用

- 共有Widgetは値とcallbackを引数で受けるpresentational componentを基本とし、providerを直接watchするcontainer Widgetと分離する。
- アプリ固有の複合WidgetではRiverpod利用を許容するが、provider依存を公開APIから判別できる命名・配置とし、再利用可能な見た目部分は分離する。
- 2箇所で似ているだけでは即座に共通化せず、責務、状態、変更理由が同じ場合に昇格する。異なるfeature都合の条件分岐が増えた場合はfeature側へ戻す。
- 共有WidgetのAPIへ多数のboolean flagを追加して画面差を吸収しない。variantを型で表すか、composition、slot、builder、個別Widgetへの分割を検討する。
- `BuildContext` や `WidgetRef` をサービス層へ渡さず、UIイベントをViewModelのメソッドまたはcallbackへ変換する。
- design tokenを経由せず画面ごとに色、余白、文字サイズを直接指定することを避ける。
- `design_system` の主要Widgetには、通常、loading、disabled、error、長文、大きな文字サイズなどのwidget testを用意する。

## Providerのスコープ設計

### 基本方針

- アプリ起動時にroot `ProviderScope`を1つ構築し、App scopeとしてアプリ終了まで維持する。
- `ProviderContainer`を直接作るのは、unit test、Dart-only entrypoint、UIツリーから独立した処理など、状態コンテナを分離する明確な理由がある場合に限定する。
- Routerは画面階層からRiverpodのscopeを自動生成しない。route subtreeとproviderの寿命を対応させる箇所には、scope wrapperとoverrideを明示的に配置する。
- nested `ProviderScope`を置くだけでは、すべてのproviderが自動的に別インスタンスになるわけではない。subtree固有の状態はscoped providerとして定義し、その境界でoverrideする。
- provider定義は巨大な共通ファイルへ集約せず、状態または依存を所有するfeature／packageの近くに置く。
- `app/providers`には、環境設定、事前初期化済みSDK、package実装の結線など、composition rootとして必要なproviderだけを置く。
- ViewModel providerは対応するfeatureの `ui/<feature>/view_models`、Repository providerはdata境界、外部SDK providerは所有packageへ配置する。

### 寿命

- providerの論理的な寿命を、App、Login session、Business flow、Pageの4段階に分ける。
- App scopeには、環境設定、Router、認証Repository、HTTP client、DB、監視、SDK基盤など、未ログイン時を含めアプリ全体で共有する依存を置く。
- Login session scopeはログイン成功後に生成し、current user、権限、メニュー、ユーザー依存cacheなどを保持する。logout時にscope全体を破棄する。
- Business flow scopeはメニューから各業務へ入った時に生成し、その業務配下の小画面間で共有する入力途中データ、選択、スキャン結果、処理状態を保持する。メニューへ戻った時に破棄する。
- Page scopeは各route pageの表示時に生成し、フォーム表示状態、ページ内検索条件、スクロール位置、選択状態などを保持する。pageをpopした時に破棄する。
- `@riverpod`／code generationのauto-disposeをPage scopeの短命な状態の既定とする。ただし、Navigatorが背面pageを保持するかどうかだけに業務状態の寿命を依存させない。
- 引数を受け取るproviderは、引数の組み合わせごとに状態が生成されるため、原則auto-disposeとする。引数には安定した `==`／`hashCode` を持つimmutableな値を使用する。
- `@Riverpod(keepAlive: true)` は、対応するscopeが存在する間は維持する根拠がある状態に限定する。scope自体が破棄された場合はkeepAliveでも破棄される。
- APIレスポンスの一時cacheは無条件にkeepAliveにせず、Repository側のcache方針、`ref.keepAlive()`、明示的な有効期限のいずれかで寿命を定義する。
- Stream、Timer、Controller、subscription、cancel tokenなどは `ref.onDispose` で確実に解放・cancelする。
- logout時はLogin session scopeを破棄し、別ユーザーへ前セッションの状態、cache、認可情報を引き継がない。rootに残る認証Repository内のtokenも明示的に消去する。

### Scopeとoverride

- flavor、テスト、スタブ、Fake、事前初期化済み依存の差し替えにはroot `ProviderScope.overrides`を使用する。
- Login session、Business flowなどroute subtreeと寿命が一致する状態は、`ShellRoute`等の親routeが構築するnested `ProviderScope`で保持する。
- Business flowのscope wrapperは、業務IDまたはflow instance IDをoverrideし、それに依存するViewModelを同じscopeで生成する。子routeへ遷移しても親Shellが存在する間は状態を保持する。
- Page scopeは原則としてpage内でwatchするauto-dispose providerで表現する。同じpageを複数積む場合や明確な一括破棄境界が必要な場合は、page instance ID付きproviderまたはpage固有のnested `ProviderScope`を使用する。
- entity IDや検索条件を渡すだけの用途では、nested scopeより引数付きproviderを優先する。
- scoped providerを導入する場合は `dependencies` を明示し、依存するproviderまで含めたscope境界を設計・テストする。
- Dialog／Overlay／Router shellをまたぐときに、意図した`ProviderScope`が継承されるかをwidget testで確認する。
- provider overrideをサービスロケータのように各画面へ多用せず、環境差、テスト差、明確なsubtree差に用途を限定する。
- Riverpod 3では非表示Widgetのlistenerが`TickerMode`に基づいてpauseされる。pause／resumeは処理負荷の制御として利用し、業務データを保持する保証は明示したscope寿命で与える。

### Viewからの利用

- 描画に必要な状態は `ref.watch`、イベントハンドラからの命令は `ref.read(provider.notifier)`、SnackBarや画面遷移など一度限りのUI副作用は `ref.listen` を基本とする。
- `build`中にAPI呼び出し、provider更新、画面遷移を直接実行しない。
- 画面全体で大きなStateをwatchせず、`select`、局所的なConsumer、Widget分割によって更新範囲を限定する。
- ViewModel同士を相互参照させない。共有処理はRepository／UseCaseへ移し、必要な一方向の依存だけをproviderで表現する。
- providerの状態遷移は `ProviderObserver` で観測可能にするが、token、個人情報、認識したraw dataなどをログへ出さない。

### テスト

- unit testごとに独立した`ProviderContainer`を作成し、test終了時にdisposeする。
- Repository、clock、UUID、環境設定、外部SDKはprovider override可能な境界として定義する。
- ViewModel testではloading、成功、業務エラー、通信エラー、cancel、invalidate／再取得を検証する。
- providerの配置ではなく、公開する状態と依存関係をcontractとしてテストし、内部実装の過度なmockを避ける。

## 起動・認証・画面遷移

起動時の画面とscopeは以下の順序を基本とする。

```text
Native Launch Screen（flutter_native_splash）
└── App scope
    ├── Splash／Bootstrap
    ├── Login
    └── Login session scope
        ├── Session loading
        └── Menu
            └── Business flow scope
                ├── Business root page scope
                └── Child page scope
```

- `flutter_native_splash`を使用し、Flutter Engineの初期化中に表示するiOS／Android／WebのNative Launch Screenを生成する。
- `flutter_native_splash`は生成ツールとしてdev dependencyに置き、通常は最初のFlutter frameでNative Launch Screenを終了する。`preserve()`／`remove()`への実行時依存は使用しない。
- Native Launch Screenの直後にFlutterのSplash／Bootstrap画面を表示し、環境設定、ローカルDB、認証セッション復元、最低限必要なSDKの初期化を非同期で行う。
- Native Launch ScreenとFlutter Splashの背景色、ロゴ位置を合わせ、切り替え時の白画面や視覚的なjumpを抑える。
- `dev`、`stg`、`prod`ごとに `flutter_native_splash-<flavor>.yaml` を用意し、`dart run flutter_native_splash:create --all-flavors`で生成する。ロゴ、背景色、Android 12以降の設定を各flavorで明示する。
- Splash完了後、認証セッションがなければLogin、復元できればSession loadingへ遷移する。
- Login成功後はSession loadingでユーザー情報、権限、メニュー定義などを取得し、Login session scopeを構築してからMenuを表示する。
- Splash、Login、Session loadingから次画面への遷移はreplace／redirectとして扱い、システムbackで過去の起動画面へ戻らないようにする。
- 認証期限切れまたはlogout時はBusiness flowとLogin session scopeを破棄し、Loginへredirectする。
- Menuから業務画面へ入るroute subtreeは `ShellRoute`を基本とし、親にBusiness flow scopeを配置する。小画面へのpush中も親Shellを保持する。
- BottomNavigationBarなど複数branchのNavigator stackを保持する要件がある場合のみ `StatefulShellRoute`を使用する。
- 初期化失敗時は無限Splashにせず、再試行可能なエラー状態、オフライン継続可否、致命的エラーの終了導線を定義する。

## データモデルとコード生成

- `freezed` と `freezed_annotation` を利用する。
- JSON シリアライズには `json_serializable` を利用する。
- ルーティングには `go_router` と `go_router_builder` を利用する。
- API クライアントは OpenAPI 定義から生成し、HTTP クライアントに Dio を利用する。
- 生成ツールのバージョンを固定する。
- CI でコード生成を実行し、生成差分が残らないことを検証する。

## 通信とパース処理

- HTTP 通信は非同期 I/O として実行し、通信処理自体を一律に background isolate へ移さない。
- Dio の `FusedTransformer` を利用し、大規模 JSON の UTF-8／JSON デコードを background isolate へ移す。
- isolate へ切り替えるレスポンスサイズの閾値は設定可能にし、初期値は Dio 標準の 50 KiB とする。
- 閾値を下げる場合は、実機で isolate 起動・データ転送コストを含めて計測する。
- JSON から OpenAPI 生成モデルへの変換は別の CPU 処理として計測し、必要な場合のみ isolate 化する。
- タイムアウト、キャンセル、リトライ、認証更新、エラーマッピングの責務を API package 内に集約する。
- 更新系 API は一律に自動リトライせず、UseCase／Repository などの利用側が操作ごとに型付きの retry policy を指定できるようにする。View や ViewModel から Dio 固有の設定を直接渡さない。
- retry policy は少なくともリトライなし、一時的な通信／サーバー障害、悲観ロック競合などを区別し、対象となるエラー種別、最大試行回数、backoff、jitter、timeout、キャンセル条件を定義できるものとする。
- 悲観ロックの取得競合など業務上再試行が必要な処理は専用 policy を選択する。更新処理そのものを再送する場合は、operation ID／idempotency key とサーバー側の保証によって二重更新を防止できることを前提とする。
- online の即時送信と offline queue からの再送で同じ retry policy とエラー分類を利用し、経路によって再試行判断が変わらないようにする。

## 認証

- `auth0_flutter` を利用する。
- Auth0 への依存は `auth` package 内へ閉じ込め、ViewModel は抽象化された Repository を利用する。
- 認証情報は各プラットフォームの安全なストレージへ保存する。
- Native と Web の認証フローおよびストレージ差異を View へ漏らさない。

## ローカルデータ管理

- アプリのサンドボックス内に SQLite のローカル DB を組み込み、Dart からの型安全なデータアクセス、schema migration、transaction、監視可能な query には Drift を使用する。
- 業務画面の入力途中データは原則としてメモリ上の Business flow scope にだけ保持し、業務画面から離れた場合やアプリが終了した場合は破棄する。明示的な一時保存要件が追加された機能だけを例外とする。
- 画像認識結果は検出時点で業務処理へ渡し、結果そのものや raw image／camera frame は原則として永続化しない。オフライン更新が発生した場合は、認識結果ではなくサーバーへ送信するために必要な更新要求だけをキューへ保存する。
- Auth0 の token は独自に二重保存せず、Auth0 Credentials Manager に管理を委譲する。Theme、Locale などの小さな非機密設定には Shared Preferences を使用し、重要な業務データの保存には使用しない。
- 送信キューには一意な operation ID／idempotency key、ユーザー識別子、処理種別、必要最小限の payload、schema version、作成日時、試行回数、次回試行時刻、状態を保持する。token や不要な個人情報は保存しない。
- 送信キューには操作ごとに選択された retry policy の安定した識別子も保存し、アプリ再起動後の再送でも同じ判断規則を適用する。callback や通信ライブラリ固有の設定値を直接永続化しない。
- 送信キューの payload に個人情報を含めないことを前提とし、初期実装では DB 自体の追加暗号化を必須としない。保存対象の機密区分が変わった場合は、暗号化と鍵管理を再検討する。
- Riverpod の UI State や Business flow scope 全体を永続化せず、再送に必要な更新要求だけを Repository／data 層の outbox として保存する。DB table や Drift 固有の型は上位層へ公開しない。
- 同期基盤は、operation ID ごとの pending、sending、succeeded、failed、cancelled と、未送信件数、最終同期日時、再試行可否を確認できる抽象 interface を提供する。ViewModel はこの interface を介して必要な状態だけを監視する。
- 同期状態を画面へどのように表示するか、キュー追加時点で楽観的に反映するか、サーバー反映後に完了とするかは各機能の UI／業務要件で決定し、同期基盤から一律の表現を強制しない。
- 通常操作では利用者による明示的な送信を要求せず、online 状態への復帰を検知して pending 操作を自動送信する。手動送信は failed 操作の再試行など補助的な導線として扱う。
- 送信成功が確定した操作は outbox から自動削除する。送信に失敗した操作は自動削除せず、operation ID、処理種別、失敗種別、発生日時、再試行可否を状態確認 interface から識別できるようにする。
- 最大試行回数を超えた操作は自動削除せず failed として保持し、状態確認 interface から手動再送または確認後の破棄を行えるようにする。
- 通信断、timeout、サーバーの一時障害などの再試行可能なエラーと、validation、権限不足、対象データ消失など再送だけでは解決しない恒久エラーを分類する。恒久エラーは自動再送せず、利用者が判断可能なエラー種別と対処方法を上位層へ公開する。
- API から取得した読み取りデータは、初期実装では Repository のメモリキャッシュだけに保持し、SQLite へ永続化しない。アプリ終了後のオフライン表示が必要になった場合に、TTL、容量、更新検知、整合性、削除条件を含めて永続キャッシュを再検討する。
- 初期実装では完全な offline-first framework を導入せず、Drift 上に必要最小限の outbox と同期処理を実装する。読み取りモデル全体のローカル化、双方向同期、複雑な競合解決が必要になった場合は専用基盤を再評価する。
- Native と Web で同じ Repository interface を維持し、Drift の保存実装と migration を各対象プラットフォームでテストする。Web に必要な SQLite WASM／worker はビルド成果物として明示的に管理する。
- キューの追加と関連するローカル状態の更新は可能な範囲で同一 transaction とし、アプリ終了やクラッシュによる中途半端な状態を避ける。
- 未送信キューが残っている状態でユーザーが logout／ユーザー切替を開始した場合は、未送信件数と破棄されることを確認画面に表示し、操作の中止または未送信データを破棄して続行する選択肢を提供する。
- logout／ユーザー切替を続行する場合は、そのユーザーの未送信キューとユーザー固有 cache を削除してから Login session scope と認証情報を破棄する。未送信データを別ユーザーへ引き継がず、次回ログインまで暗黙に保持しない。
- outbox を保存する SQLite DB は iCloud Backup／Android Auto Backup の対象外とし、端末移行や再インストール後に古い更新要求を復元・再送しない。各 platform のバックアップ除外設定が有効であることを release build で確認する。
- outbox の件数／容量上限は通常利用では到達しない十分に大きな値とし、異常な増加や端末容量の圧迫を防ぐ安全弁として設定する。上限到達時に新しい操作を無言で破棄せず、追加失敗を状態確認 interface と UI から識別可能にする。
- DB の schema migration、保存期間、具体的な容量上限、破損時の復旧、暗号化を別途定義する。
- OTA patch、Store release、rollback のいずれでも読み書き可能な期間を考慮し、不可逆な schema migration を安易に配信しない。

## オフライン対応

- 読み取りデータはメモリキャッシュに限定し、アプリ再起動後のオフライン表示は初期要件に含めない。
- オフライン中の更新要求はローカル DB の送信キューへ保存し、アプリ終了後も失わない。
- 通信回復、次回起動、foreground 復帰を契機にキューを自動送信し、通常は利用者へ明示的な送信操作を要求しない。アプリが終了している間の background 実行は OS の制約により保証せず、導入する場合も補助的な best effort とする。
- 再送は指数 backoff、最大試行回数、再試行可能なエラーの分類を持ち、サーバー側の idempotency key と組み合わせて二重更新を防止する。
- 最大試行回数を超えた操作は failed として保持し、手動再送または確認後の破棄を可能にする。
- 再接続検知と同期再開
- 楽観的更新の採否と同期状態の表示方法は機能ごとに定義する。
- オフライン中にサーバー側の対象データが更新された場合は、version／ETag 等による不一致をサーバーで検出し、端末側から自動的な last-write-wins で上書きしない。競合した操作は failed として保持し、最新データを取得した上で利用者が内容を再確認して再実行する。
- 永続的な読み取りキャッシュの有効期限は、導入時に別途定義する。
- ローカル DB のスキーママイグレーション
- 機密データの暗号化とログ出力制限

オフライン対応は「画面を表示できる」だけではなく、各機能について読み取り、更新、同期、競合時の期待動作を定義してテストする。

## OTA／Code Push

- OTA は初期 PoC の必須機能とはせず、アプリの基本機能と Store 配布フローを確立した後に追加導入できるものとする。
- OTA を後付けする場合、既に配布済みのバイナリへ updater 自体を追加することはできないため、updater を組み込んだバージョンを一度 Store release する。OTA patch を受信できるのは、そのバージョン以降とする。
- OTA ベンダーの変更やセルフホスト方式への移行でも、updater／Flutter Engine などのネイティブ部分が変わる場合は Store release を必要とする。updater 自体の変更を OTA patch だけで配信しない。
- 後付けと方式変更を容易にするため、更新確認、ダウンロード、適用状態の取得をアプリの業務ロジックから分離し、特定の OTA 実装へ直接依存させない。
- OTA が無効または利用不能な場合も通常の Store 更新だけで運用できる構成を維持する。
- Flutter 向け Code Push として Shorebird の採用を第一候補とする。
- Microsoft App Center CodePush はサービス終了済みであり、採用対象としない。
- Shorebird の release／patch／track を CI/CD に組み込む。
- patch の署名、段階配信、ロールバック、監査ログを運用要件に含める。
- Code Push の確認・ダウンロードをアプリ起動完了の前提にせず、起動をブロックしない。
- patch の適用には再起動が必要であることを UX と運用で考慮する。
- Dart コードだけの変更を OTA patch の対象とする。
- 以下を含む変更は Store release とする。
  - Swift／Objective-C／Kotlin／Java の変更
  - Flutter Engine／Flutter バージョンの変更
  - ネイティブ依存を持つ plugin の追加・更新
  - 権限、entitlement、ビルド設定の変更
  - 画像、フォントなど asset の変更
- OTA によって審査済みアプリの主目的を変更しない。

## ビルド／配布基盤

- CI/CD のオーケストレーションに GitHub Actions、モバイルアプリのビルド・署名・Store連携に Fastlane を利用する。
- GitHub Actions は、トリガー、テスト、コード生成差分確認、キャッシュ、環境選択、承認、成果物保持、Fastlane lane の実行を担当する。
- Fastlane は、iOS／Androidのビルド、コード署名、build number管理、成果物生成、App Store Connect／TestFlightおよびGoogle Play Consoleへのアップロードを担当する。
- ローカルとCIで同じFastlane laneを利用し、CI専用のビルド手順を増やさない。
- flavorとFastlane lane、bundle identifier／application ID、署名設定、Store上のアプリ、配布trackの対応を一元的かつ明示的に定義する。
- `dev`、`stg`、`prod` のビルドおよび配布先を分離し、異なる環境の成果物を誤ったStoreアプリやtrackへアップロードできないよう事前検証する。
- `prod` の署名・アップロードはGitHub Environmentなどの保護された環境を経由し、必要に応じて承認、tag、保護branch等を実行条件とする。
- App Store Connect API key、Google Playのサービスアカウント、署名関連情報は `fnox` から必要なジョブにだけ注入し、最小権限とする。
- iOSジョブは必要なXcodeを持つmacOS runner、Androidジョブは固定したJDK／Flutter／Android SDK環境で実行する。
- FastlaneとRuby gemはBundlerでバージョンを固定し、Flutter、Ruby、Java等のバージョンは `mise` の定義と整合させる。
- Storeへのbinaryアップロードと、審査提出／段階配信／本番公開は別の操作として扱い、自動化範囲と承認条件を環境ごとに定義する。
- 実行したcommit、flavor、version／build number、使用した設定の識別子、成果物、配布結果を追跡可能にする。ただしシークレット値自体は記録しない。

## 強制アップデート

- Firebase Remote Config から以下を配信する。
  - `minimumSupportedVersion`
  - `recommendedVersion`
  - プラットフォーム別 Store URL
  - メンテナンス状態
  - 更新メッセージ
- アプリ内デフォルト値と最後に取得成功した値を保持し、Remote Config の一時的な取得失敗だけで起動不能にしない。
- セキュリティや API 互換性を理由とする最低バージョン制約は、バックエンドでも検証する。
- 必須更新と推奨更新を区別し、推奨更新は延期可能とする。
- Web では Store 更新ではなくデプロイ済みバージョンへの更新誘導を行う。

## iOS 依存管理

- Swift Package Manager を標準とする。
- SPM 非対応の Flutter plugin を採用する場合のみ CocoaPods の利用を個別に検討する。
- 新規 plugin の選定時に、SPM 対応、最低 iOS バージョン、Privacy Manifest、ライセンスを確認する。

## Web とプラットフォーム依存

- プラットフォーム固有機能は共通インターフェースと実装 package に分離する。
- `dart:io` と `dart:js_interop` の実装は conditional import／export で切り替える。
- `kIsWeb` による実行時分岐だけに依存せず、Web のコンパイル対象から `dart:io` を除外する。
- Native SDK の Web 実装には、実処理を模擬するスタブまたは Fake を使用する。
- Web build を CI で実行し、プラットフォーム固有 import の混入を検出する。

## 音声再生

- iOS で音声再生開始時に約 250 ms のメインスレッドブロックが観測されているため、解消または許容値まで短縮することを PoC の評価項目とする。
- 原因を利用ライブラリだけに限定せず、以下を個別に計測する。
  - Flutter から platform channel を呼び出す処理
  - `AVAudioSession` の設定・有効化
  - プレイヤー生成と破棄
  - asset／ファイル／ネットワークの読み込み
  - デコードと初回バッファ生成
  - 音声出力デバイスおよび Bluetooth の切り替え
- Flutter DevTools、Dart Timeline、Xcode Instruments の Time Profiler を用い、Dart UI isolate と iOS main thread のどちらが停止しているかを特定する。
- `play()` の直前に初期化、AudioSession 有効化、バッファ準備を集中させない。
- プレイヤーと AudioSession を可能な範囲で再利用し、音声を事前ロード／prepare する。
- `stop()` とインスタンス破棄によって準備状態が失われるライブラリでは、`pause()`／seek／player pool の利用を検討する。
- 音声再生自体を一律に background isolate へ移す方針とはしない。ネイティブ側で main thread をブロックしている場合、Dart isolate の変更だけでは解決しないためである。
- ライブラリ比較は同一音源、同一端末、release build、初回／2 回目以降、ローカル／ネットワークの条件を揃えて行う。
- バックグラウンド再生が必要な場合は、OS のメディアサービス、通知、ロック画面操作、割り込み、音声出力先変更へ対応する。

## 画像認識

本番では、外部の画像認識 SDK が提供するカメラ機能を利用する。SDK がカメラの起動、プレビュー表示、フレーム解析を行い、読み取りに成功した値をアプリが受け取って業務処理へ渡す構成を想定する。具体的な SDK／製品名は本ドキュメントに記載しない。

- 本 PoC には本番用 SDK を組み込まず、同一インターフェースを実装するスタブを使用する。
- SDK 固有の型、コールバック、例外を ViewModel や業務ロジックへ公開しない。
- 認識結果はアプリ共通のモデルへ正規化してから ViewModel／UseCase へ通知する。
- カメラの開始、停止、一時停止、再開、認識結果の購読、リソース解放を抽象インターフェースとして定義する。
- カメラ権限の未決定、許可、拒否、恒久拒否を区別し、設定画面への誘導を含む状態を ViewModel で管理する。
- 画面遷移、アプリの background／foreground、割り込み時にカメラと解析処理を適切に停止・再開する。
- 画面破棄時はカメラ、認識セッション、結果 Stream／callback を確実に解放する。
- 連続フレームで同じ値が複数回認識されることを前提に、重複排除、debounce、読み取り確定条件を業務要件として定義する。
- 複数候補を同時に認識した場合の選択、優先順位、再スキャン方法を定義する。
- SDK 側で解析可能な場合、raw camera frame を Dart 側へ継続転送しない。Flutter UI isolate の負荷、メモリコピー、GC を抑えるため、原則として認識結果だけを受け取る。
- カメラプレビュー上のガイド、認識範囲、成功・失敗表示は再利用可能な View として分離する。
- 認識結果を受け取った後の API 問い合わせや業務処理中も、追加読み取りの許可／停止状態を明示的に管理する。
- raw image は原則として保存・ログ送信しない。保存が必要な場合は目的、保存期間、暗号化、同意、削除方法を別途定義する。
- 本番実装とスタブ実装は同一インターフェースに準拠し、共通 fixture を用いた contract test を実施する。
- スタブでは、成功、認識なし、重複認識、複数候補、タイムアウト、権限拒否、カメラ利用不可、SDK エラーを再現可能にする。
- Web ではカメラ解析 SDK を使用せず、fixture を選択または順次再生できるスタブ UI を提供する。
- SDK を組み込んだ段階では、iOS／Android の実機でカメラ起動時間、読み取り時間、フレーム落ち、発熱、メモリ、background 復帰を計測する。

## テストと品質

- ViewModel、UseCase、Repository の unit test
- 主要画面と状態遷移の widget test
- API、認証、画像認識スタブの contract test
- 再現可能な E2E／integration test には Patrol を使用し、iOS／Android の権限、認証 WebView、通知、background 復帰などのネイティブ連携を検証する。
- 開発中の AI エージェントによる探索、smoke test、画面操作、スクリーンショット、ログ確認には Marionette／Marionette MCP を使用する。
- Patrol テストの実行、監視、スクリーンショット、native tree の確認を AI エージェントから行うため、Patrol MCP も利用する。
- `marionette_mcp` と `patrol_mcp` はアプリの依存へ含めず、利用する開発者が各自の環境へ global に導入し、使用する AI ツールへ MCP server として登録する。
- Marionette MCP の実行結果だけを品質ゲートとせず、継続的に保証する重要フローは Patrol のテストとしてコード化する。
- MarionetteBinding と Patrol／integration test の Binding は同一プロセスで併用せず、アプリ構築処理を共通化した上で起動経路を分離する。
- 自動操作の対象となる主要な画面、入力欄、ボタンなどのアクション要素と、業務上重要な状態・表示領域には、安定した Key と Semantics.identifier を明示的に付与する。Key から Semantics.identifier への自動変換は前提としない。
- Semantics.identifier は表示内容や状態によって変化させず、非局在化・非機密の固定値とする。個人情報、認証情報、画像認識結果などの動的な業務データを識別子へ含めない。
- 動的な表示内容は固定の Semantics.identifier と Semantics.label／value を組み合わせて表現する。checked、selected、enabled などの標準プロパティも使用し、画面読み上げと自動テストの双方から状態を確認できるようにする。
- Semantics.liveRegion は、画像認識完了やエラーなど利用者へ通知すべき意味のある状態遷移に限定する。音声の再生位置、タイマー、カメラ解析途中の値など、頻繁に更新される情報へ無条件には適用しない。
- 共有 Widget は必要に応じて automation ID を受け取り、内部で Key と Semantics.identifier の両方へ反映できる構成とする。標準 Widget が持つロール、操作、読み上げ情報を維持し、自動操作を表示文言や座標へ過度に依存させない。
- 装飾目的だけの要素には識別子を付与せず、主要画面の widget test で重要な識別子の存在と重複がないことを検証する。
- 自動テストから検証可能にする範囲は、主要操作、重要な表示結果、現在の画面、非同期処理の状態、エラー状態を基本とする。細かなレイアウト、装飾、内部の途中計算値まで Semantics で公開しない。
- 主要画面には画面を一意に識別できる固定の識別子を設け、画面遷移、ダイアログの表示・終了、ローディング表示の終了、要素の非表示・非活性も検証可能にする。
- 非同期処理は固定時間の待機へ依存せず、idle、loading、processing、completed、failed、cancelled などの有限な状態を Semantics.value 等から待機・検証できる構成とする。
- バリデーション、通信失敗、認証期限切れ、権限拒否などのエラーは、ローカライズされた表示文言だけに依存せず、種類を安定して判別可能にする。
- 保存、送信、ログアウト、スキャン確定などの副作用は、画面上の結果に加えて unit test／integration test で Repository や API への要求を検証する。権限ダイアログ、WebView、background 復帰、カメラ、音声割り込みなどのネイティブ連携は Patrol で検証する。
- Semantics の付与漏れはレビューだけに依存せず、共有 Widget の API 制約、Analyzer Plugin、widget test の順で可能な限り機械的に検出する。
- 主要な操作用共有 Widget と動的表示用共有 Widget は automation ID を必須引数とし、コンパイル時に指定漏れを防ぐ。識別子は型付きの共通カタログから選択し、画面ごとの文字列リテラルや動的生成を避ける。
- Dart の公式 Analyzer Plugin をプロジェクト内で管理し、UI 層からの未許可な生の操作 Widget の使用、automation ID の欠落、識別子への文字列補間などを検出対象とする。例外を認める場合は ignore と理由をコード上へ明記する。
- Analyzer だけでは判断できない識別子の重複、実際の Semantics tree への反映、重要な状態の存在は widget test で検証し、`flutter analyze` とテストを pre-push／CI の品質ゲートに含める。
- Review Skill には、新規画面の画面識別子、主要操作、重要な表示値、非同期状態、エラー状態の網羅と、lint 抑制理由の妥当性を確認するチェックリストを持たせる。Review Skill は機械検査を補完するものとし、唯一の品質ゲートにはしない。
- Web build と主要画面の smoke test
- オフライン、復帰、認証期限切れ、強制更新、OTA patch 適用のシナリオテスト
- Flutter DevTools と実機プロファイルによるフレーム落ち、メモリ、起動時間の継続計測

## 非目標

- 本番用画像認識 SDK の性能・精度評価
- すべての画面・業務機能の実装
- 計測根拠のない全面的な isolate 化
- Native／asset 変更を含む OTA patch
