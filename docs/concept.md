# 業務アプリ向けアーキテクチャ検証 PoC

## 目的

中〜大規模の Flutter 業務アプリを想定し、保守性、テスト容易性、オフライン動作、パフォーマンス、ネイティブ SDK 連携を検証する。

本アプリは、実案件へ転用可能なアーキテクチャと開発手法の検証を目的とする。本番で利用予定の画像認識 SDK は組み込まず、同一インターフェースを実装するスタブへ置き換える。

## 設計・実装原則

- YAGNIを基本とし、現在の要件、既知の変更可能性、またはPoCで明示的に検証する仮説に必要なものだけを実装する。将来必要になるかもしれないという理由だけで、層、interface、UseCase、provider、package、設定項目、汎用frameworkを追加しない。
- KISSを優先し、Flutter／Dartの標準機能、採用済みlibraryの標準的な利用方法、単純なcompositionで解決できる場合は、独自framework、過度なwrapper、暗黙的なmagic、複数の実行経路を作らない。
- 自動生成コードを除く手書きのproduction code量を、可読性、正しさ、test容易性を損なわない範囲で最小化する。重複排除は行数だけで判断せず、同じ責務と変更理由が反復した時点で共通化する。生成コードは量の評価から除外するが、依存、build時間、binary size、公開API、保守性は評価対象とする。
- SOLIDは保守可能な責任分離と依存方向を作るために適用し、class、interface、層を増やす目的には使用しない。単一責任は変更理由と所有者、Open／Closedは確認された拡張点、Liskov SubstitutionとInterface Segregationは実際の代替実装と利用者、Dependency Inversionは外部I/Oまたはtestで差し替える必要がある境界を基準に判断する。
- 4原則が競合する場合は、現在の要件を満たす最小で明示的な設計を選ぶ。抽象化は、複数実装、外部I/O境界、独立したlifecycle、再利用、反復する変更軸のいずれかが確認できる場合に導入し、推測だけで先行させない。
- code reviewでは、新しいdependency、層、抽象化、共有化、code generationに対し、解決する現在の問題、より単純な代替案、増える手書きコードと運用経路、削除または再評価条件を確認する。

## 対象プラットフォーム

- iOS／Androidを本番アプリの主対象とし、機能、UI／UX、アクセシビリティ、性能、ネイティブ連携、配布および品質保証は両モバイルプラットフォームを基準に設計・実装・検証する。
- Web／macOS／Windowsは開発補助プラットフォームとする。ネイティブ連携を伴わないUI、状態遷移、Dartロジック、ポータビリティおよびスタブ実装を容易に確認するために利用する。
- 開発補助プラットフォームはモバイルとの完全な機能同等性や専用UXを目標とせず、動作確認に必要な最低限を超える固有実装・性能最適化・配布対応を行わない。
- カメラ、画像認識、音声、Haptic Feedback、secure storage、background処理等のネイティブ固有機能と最終的な品質保証は、iOS／Android実機のintegration testおよびprofile計測で行う。

## 開発ホストOS

- macOSを主要な開発環境とするが、Linuxも正式な開発環境として扱い、Flutter／Dart実装、コード生成、format、analyze、unit／widget test、Web実行、Android開発を支障なく行える状態を維持する。Windowsも将来の開発環境追加を想定し、特定OSへ不要に固定した構成を採用しない。
- iOSのbuild、署名、Simulator／実機test、App StoreへのuploadはXcodeを必要とするためmacOSで実行する。Linux／Windowsの開発者はiOS以外の共通実装とtestをローカルで完結でき、iOS固有部分はmacOSのCIまたは開発環境で検証できる責任分界とする。
- 開発者向け操作はOSにかかわらず`mise` taskを共通の入口とし、同じtask名、引数、flavor指定で実行できるようにする。OS固有処理が必要な場合はtask内部で吸収し、利用者へ異なる手順を要求しない。
- `sh`、`bash`、`open`、`osascript`、`sed`等の特定OS／shell固有コマンドへ共通taskを依存させない。複数OSで必要な非自明な処理はDart製toolingを優先し、OS固有実装が避けられない場合だけ小さなadapterへ分離する。
- source codeと設定ではOS固有の絶対path、path separator、shell展開、command quotingへ依存せず、Dart／Flutterのpath APIとリポジトリ相対pathを使用する。ファイル名の大文字／小文字、改行コード、実行権限の差もCIで問題化しない構成とする。
- Flutter、Dart、Java、Ruby、jj、lefthook、fnox等の必要toolとversionは`mise`を中心に再現可能にする。ホストOSごとに導入方法や未対応toolが異なる場合も、代替手段と制約を開発手順へ明記する。
- format、analyze、unit／widget test、コード生成差分、主要なtooling taskは少なくともmacOSとLinuxで継続的に検証する。Windowsを正式導入する時点で同じquality gateをWindows CIへ追加する。
- native SDKやpluginを選定・更新する際は、対象アプリplatformだけでなく開発ホストOS上でのdependency解決、コード生成、testへの影響も確認し、iOS SDKが利用できないLinux／Windowsではstubによって共通開発を阻害しないようにする。

## Flavor／環境管理

- Flutter の flavor を利用し、最低限 `dev`、`stg`、`prod` を提供する。
- 環境は将来の追加・削除を前提とし、環境名をアプリコードや CI/CD の条件分岐へ散在させない。環境定義と Store 配布先の対応を一元管理する。
- iOS は Scheme／Build Configuration、Android は product flavor を環境定義と対応させる。
- 各環境で、bundle identifier／application ID、表示名、アイコン、API endpoint、認証設定、認証callback URL、ログ・監視設定を分離できる構成とする。
- 同一端末へ複数環境をインストールできるよう、少なくとも非本番環境と本番環境の application ID を分ける。
- ビルド時に対象 flavor を必須指定し、指定漏れによって誤った環境へ接続しないようにする。
- `prod` の値を暗黙のデフォルトとして扱わず、環境と配布先の組み合わせをビルド前に検証する。

## 環境依存値／シークレット管理

- 開発ツール、Flutter、Rubyなどのバージョンと共通タスクの入口を `mise` で管理する。
- 環境依存値とシークレットは `mise` と `fnox` を組み合わせて管理し、`dev`、`stg`、`prod` に対応する profile／設定を明示する。
- シークレットの実体、平文の `.env`、署名鍵、Store API key、サービスアカウント鍵をリポジトリへコミットしない。
- ローカル開発と GitHub Actions の双方で、同じ名前と解決規則を用いて必要な値を実行時またはビルド時に注入する。
- 値の必須チェックをビルド開始前に行い、不足、空文字、対象環境との不一致がある場合はfail-fastする。
- debug実行ではAPI通信やSDK挙動の確認を優先し、Talkerのconsole／in-memory historyへ認証header、token、request／response payload等のシークレットが出ることを許容する。debug logは機密な開発データとして扱い、共有、export、問い合わせ添付、外部サービスへの送信を行わない。
- CIのdebug testはstub／fixtureと非機密のtest dataを使用し、実際のtokenや機密payloadをTalkerへ流すcredential付きシナリオを通常のCIで実行しない。CI出力、test成果物、profile／release log、Crashlytics等の外部telemetry、ビルド成果物へシークレットを出力しない。必要な一時ファイルはジョブ終了時に破棄する。
- モバイルアプリへ埋め込まれた値は利用者が解析できるため、クライアントシークレットとして扱わない。秘匿が必要な資格情報や認可判断はバックエンド側へ保持する。
- シークレットの保管先、アクセス権、ローテーション、失効手順、緊急時対応の詳細は別途定義する。

## 多言語化／日時／数値

### 多言語化

- 多言語化は初期要件とし、画面実装の開始時点からFlutter標準の`flutter_localizations`、`intl`、`gen_l10n`を導入する。初期対応言語は日本語`ja`と英語`en`とし、未対応言語に対するfallbackは英語とする。
- 翻訳sourceはARBで管理し、日本語ARBを原文および`gen_l10n`のtemplateとする。リポジトリ管理する`l10n.yaml`に入力先、生成先、template locale、未翻訳一覧等の生成条件を集約する。生成された型付きAPIから参照し、利用者向け文言をWidget、ViewModel、例外、validationへ文字列literalとして散在させない。
- localeはBCP 47のlanguage／script／regionを保持できる形で扱い、`ja`と`ja-JP`、将来の`zh-Hans`と`zh-Hant`等を単純なlanguage codeだけで同一視しない。対応localeの正規化と照合は共通resolverへ集約する。
- 初期実装ではアプリ独自の言語選択を設けず、端末の優先言語設定へ追従する。端末で選択されている言語のlanguage codeが`ja`なら日本語を使用し、それ以外は英語を使用する。regionが異なる`ja-*`は日本語、`en-*`は英語として扱い、未対応のOS localeでも起動不能にしない。
- message IDは表示文言ではなく意味に基づく安定した識別子とし、placeholderの型、説明、複数形、select表現をARB metadataへ記載する。同じ日本語に見えても意味や文脈が異なる文言を安易に共用しない。
- ViewModel／Repositoryは原則として翻訳済み文字列を保持せず、型付きの状態、error code、message parameterを公開する。Viewが現在localeの文言へ変換し、locale変更時に再取得を伴わず再buildできる構成とする。
- app固有文言はapp側のlocalizationへ集約する。再利用packageはappの生成localizationへ依存せず、表示文言を引数で受け取るか、package単独で意味が完結する場合のみpackage自身のlocalizationを持つ。
- 動的メニューの表示名はロードデータから受け取る。route ID／screen ID等の技術識別子と表示名を分離し、ロードデータには日本語と英語の表示名を保持する。日本語表示時に日本語名が欠けている場合は英語へfallbackし、英語名が存在しない設定はSession loading時のvalidation errorとする。
- APIや動的設定から返る業務エラーは安定したerror codeと型付きparameterを基本とし、アプリ側で翻訳する。サーバーだけが内容を決定できる文言は対応localeまたはlocale別文言集合を明示して返し、未分類のserver messageを翻訳sourceとして恒常的に利用しない。
- API requestには解決済みlocaleに対応する`Accept-Language`を付与する。locale依存のresponseをcacheする場合はlocaleをcache keyへ含め、端末言語の変更時に異なる言語のresponseを再利用しない。日本語／英語を同時に保持する動的メニューはlocale変更だけで再取得しない。
- 解決済みlocaleはApp scopeで管理する。OSの言語設定がアプリ実行中に変更された場合はFlutterのlocale変更通知を受けて日本語／英語を再解決し、アプリの再起動や再ログインを要求せず画面全体へ反映する。
- Semanticsのlabel／value、Dialog、SnackBar、validation、エラー画面、通知用文言も翻訳対象とする。`Semantics.identifier`、automation ID、route ID、log event IDはlocaleに依存させない。
- iOSの`InfoPlist.strings`、Androidのlocale別resource等を使用し、アプリ表示名、カメラ等のpermission説明、OSが表示するnative文言も対応localeへ翻訳する。Auth0等の外部画面やnative SDKが表示するUIも、対応localeの指定方法とfallbackをadapter境界で管理する。
- 左右方向を示す余白、配置、iconは`EdgeInsetsDirectional`、`AlignmentDirectional`、`Directionality`等を使用し、RTL localeを構造上排除しない。実際にRTL言語を対象とする場合は、文字方向、戻るicon、数値、画像内文字を実機とgolden testで確認する。
- fontは各対応言語のglyph、太さ、記号を表示できるfallback構成とし、翻訳による文字数増加、改行、CJKと欧文のbaseline、large textを考慮する。画像へ利用者向け文言を埋め込まず、やむを得ない場合はlocale別assetとして管理する。
- 日本語IMEの未確定文字列を入力途中で破壊しないよう、TextInputFormatter、即時validation、文字置換はcomposing rangeを考慮する。文字数制限や切り詰めはUTF-16 code unitではなく利用者が認識するgrapheme clusterを基準とし、絵文字や結合文字でも不正に分割しない。
- 一覧の並び順、検索、大小文字比較をUnicode code pointの単純比較へ依存させない。業務上の順序をAPIが返す場合はその順序を優先し、client側で並べ替える場合は対象localeと業務上の正規化規則を明示してtestする。
- 日本語原文、英語翻訳、業務レビューの責任者と更新手順を定義する。機械翻訳は英訳の下訳に利用できるが、その結果だけでrelease確定せず、人による意味、業務用語、placeholder、画面文脈の確認を必須とする。
- 日本語／英語ARB間のkey／placeholder不一致、英語の未翻訳key、生成差分をCIでerrorとして検出し、英訳が揃わない変更を完了扱いにしない。widget testでは日本語、英語、擬似的な長文、複数形、英語fallback、large textを確認し、固定幅や日本語の文字数を前提としたlayoutを避ける。

### 日時

- 日時の表示と入力に使用するtimezoneは端末設定から取得し、端末のlocal timezoneを初期の基準とする。固定の`Asia/Tokyo`をアプリへ埋め込まず、端末timezoneが変わった場合はforeground復帰等の適切な境界で再取得して以後の表示へ反映する。
- 日付だけを表す業務値、時刻を伴うlocal date-time、世界上の一時点を表すinstantを同じ`DateTime`の暗黙運用で混在させず、意味が分かる型またはvalue objectで区別する。
- API通信で日時をUTC、offset付き日時、timezone ID付き日時のどれとして送受信するかはAPI仕様と併せて別途決定する。変換とserializationはAPI client／data層へ閉じ込め、ViewModelやViewへwire formatを公開しない。
- API仕様確定まではtimezone情報を失う変換を避け、fixtureとcontract testに日跨ぎ、月末、年末年始、UTC offsetの正負、夏時間の切替、実行中の端末timezone変更を含める。
- 現在時刻は`DateTime.now()`を各所から直接呼ばず、差し替え可能なclockをApp scopeから供給し、期限、retry、outbox、表示のtestを決定的にする。

### 数値／通貨

- 初期の通貨基準は日本円とし、通貨codeは`JPY`を使用する。表示は`intl`のlocale対応formatterを介し、桁区切り、通貨記号、負数表現を画面ごとに実装しない。
- 金額を浮動小数点で保持せず、初期のJPYは整数の最小単位で扱う。将来ほかの通貨を追加する場合に備え、金額と通貨codeを分離したvalue objectを使用できる境界を設ける。
- APIの数値表現、丸め、税計算、上限／下限、入力可能桁数は業務仕様として別途定義する。表示上の丸めと業務計算上の丸めを混同しない。
- 数値入力はlocale依存の区切り文字と全角入力を考慮し、表示文字列をそのままdomain値として保持しない。parse errorと業務validationを区別して利用者へ翻訳可能なerror codeを返す。

## パッケージ構成

- Dart の Pub workspace を利用した monorepo 構成とする。
- アプリ固有機能と再利用可能な機能を package 単位で分離する。
- 初期候補は以下とする。
  - `app_core`: 共通モデル、エラー型、基盤インターフェース
  - `api_client`: OpenAPI 生成コード
  - `auth`: Auth0 の抽象化と認証状態管理
  - `design_system`: Theme と共通 Widget
  - `image_recognition`: 画像認識インターフェースとスタブ
- 過度な細分化は避け、独立した責務、テスト境界または再利用性がある単位だけを package 化する。

### 推奨ディレクトリ構造

repository rootを実行可能アプリ兼Pub workspace rootとし、再利用 packageを`packages/`へ分離する。以下は主要な境界を示す概略であり、実際の構成を変更した場合は同じ変更で更新する。

```text
.
├── lib/
│   ├── bootstrap/
│   │   ├── bootstrap.dart
│   │   └── platform_app_config_loader.dart
│   ├── app/
│   │   ├── app.dart
│   │   ├── composition/
│   │   │   └── <responsibility>/
│   │   └── locale/
│   ├── usecase/
│   │   └── <business_domain>/
│   │       └── use_cases/
│   ├── config/
│   ├── measurement/
│   ├── measurement_main.dart
│   ├── routing/
│   ├── ui/
│   │   ├── core/
│   │   │   ├── page/
│   │   │   ├── ui/
│   │   │   └── themes/
│   │   ├── splash/
│   │   │   ├── splash_screen.dart
│   │   │   └── widgets/
│   │   ├── login/
│   │   │   ├── login_screen.dart
│   │   │   └── widgets/
│   │   ├── menu/
│   │   │   ├── menu_screen.dart
│   │   │   └── widgets/
│   │   └── sample_feature/
│   │       ├── flow/
│   │       │   └── sample_flow_view_model.dart
│   │       ├── pages/
│   │       │   └── sample/
│   │       │       ├── sample_page.dart
│   │       │       ├── sample_page_controller.dart
│   │       │       └── widgets/
│   │       └── widgets/
│   ├── domain/
│   │   └── <business_or_contract_domain>/
│   │       ├── models.dart
│   │       └── repository.dart
│   └── data/
│       └── <data_source_adapter_or_domain>/
│           ├── *_repository.dart
│           ├── *_service.dart
│           └── *_dto.dart
├── test/
├── integration_test/
├── android/
├── ios/
├── packages/
│   ├── api_client/
│   ├── design_system/
│   └── image_recognition/
├── tools/
│   ├── checks/
│   ├── dart/
│   ├── mock_api/
│   └── openapi/
├── pubspec.yaml
├── mise.toml
└── fnox.toml
```

- `bootstrap`: flavor設定の読み込み、Flutter binding、SDK初期化、root `ProviderScope` の構築を担当する。
- `app`: アプリ全体のRouter、Theme、root provider overrideなどcomposition rootを配置する。`app/composition/<responsibility>`にはRepository実装、UseCase、SDK等のstatelessな結線providerだけを責務単位で置き、featureのmutable stateや外部SDKの具象adapterは置かない。業務機能は置かない。
- `usecase`: 業務領域単位の`use_cases`に、ViewModelとdomain Repositoryの境界となるstateless UseCaseを配置する。抽象的な`application`層ではなく、実際に所有する責務をトップレベル名で表す。UseCaseは利用者のaction／query単位で責務を表し、Repository methodを機械的に一対一で包むだけの命名不明瞭なclassを量産しない。
- `config`: flavorから解決した環境設定とアプリ設定の型を配置する。
- `measurement`: opt-inの実機profile計測、runtime monitor、成果物生成を配置する。通常の`main.dart`と業務compositionからimportせず、`measurement_main.dart`だけが具象probeとmonitorを生成・注入する。
- `routing`: route定義、redirect、ShellRoute、routeごとのscope ID発行、familyをwatchするlifecycle hostを配置する。
- `ui`: Flutter公式の構成に合わせ、feature単位でView、ViewModel、UI Stateを近接させる。
- `ui/core`: 同一アプリの複数featureで使用するWidgetとThemeを配置する。別アプリでも再利用する要素は `design_system`へ昇格する。
- `domain`: 業務領域または上位層が利用する技術契約の単位に、業務モデル、pureなpolicy、抽象Repository／Serviceを配置する。Flutter、Riverpod、data実装、UseCase orchestrationへ依存させない。
- `data`: data source、外部SDK adapterまたは業務領域単位のディレクトリに、statelessなRepository実装、Service、Storage、API DTOを配置する。Repositoryは上位層とdata accessの境界、Service／adapterは外部システムとの接続、Storageは永続状態の所有を担当する。`repositories`／`services`／`models`だけで全領域を横断する巨大な分類ディレクトリにはしない。
- `packages`: アプリから独立してテスト・再利用できる境界を置く。packageの公開APIは `lib/<package_name>.dart` など明示したexportに限定する。
- `tools`: コード生成、検証、CI補助など、アプリ本体へ含めない開発toolを集約する。汎用checkは`tools/checks`のBun／TypeScript projectで所有し、tsgoで型検査、Biomeでlint／formatする。Flutter／Dart toolchainに密接なlauncherは`tools/dart`、Go製mock serverは`tools/mock_api`、OpenAPI生成設定は`tools/openapi`に置き、rootに`tool`／`tooling`を併設しない。
- repository rootの`pubspec.yaml`はbusiness appとworkspace定義を兼ねる。単一アプリを`apps/`へ一段深く置くためだけのwrapper packageは作らない。
- UIはfeature単位、data／domainは共有される型・責務単位とするハイブリッド構成を採用する。
- 大規模化して独立した所有・テスト・再利用境界が必要になった業務領域だけをworkspace packageへ昇格する。
- feature間連携はRepository／UseCaseまたはapp層のオーケストレーションを介し、UI feature同士の相互importと循環依存を禁止する。依存方向は`ui → usecase → domain`、`data → domain`を基本とし、usecaseからdata実装へ依存しない。
- `lib`内のtop-level layer間importは、architecture validatorが所有する許可依存グラフを正本として検査する。禁止edgeの個別列挙ではなく、同一layerまたは明示的に許可したtargetだけを受け入れ、新しいlayerまたはedgeは責務と失敗形態を確認してgraphとrule testを同時に更新する。
- `utils`、`helpers`、`common`のような所有者不明の大規模ディレクトリを作らず、責務と利用範囲が分かる場所へ配置する。

## アーキテクチャ

依存方向、state所有、Riverpod providerの分類、scan actionの具体的な流れは
[`state_ownership_dependency_graph.md`](state_ownership_dependency_graph.md)にも図示する。

- MVVM を採用する。
  - View: UI の描画とユーザーイベントの通知
  - ViewModel: UI State、画面ロジック、非同期処理の状態管理
  - Repository: ViewModel／UseCase と data access の stateless な境界
  - Service: API、ネイティブ SDK など外部システムとの接続
  - Storage: DB等の永続状態とtransactionの所有
  - UseCase: ViewModelとRepositoryの間に置くstatelessなapplication action／query境界
- 一つのPage／意味のあるViewと、その表示状態・操作を担うprimary ViewModelを基本的に1対1で対応させる。再利用する局所componentまで一律にViewModelを作らず、複数の独立した状態責務がある大画面では責任境界を明示してsub-ViewModelへ分割する。
- Repositoryは上位層へabstract interfaceを公開し、実装class、Storage、API client、SDK固有型を隠蔽する。Repository自体はruntime state、cache、購読中snapshotを持たず、各操作をService／Storageへ委譲して値またはstreamを返すstatelessな境界とする。View／ViewModel／UseCaseからService／Storageを直接更新しない。
- data層のRepository実装は、生成API client／DTOやStorage rowをdomainのRepository契約modelへ変換するadapterとする。生成型をRepository interface、UseCase、ViewModelへ公開せず、domainからdata実装または生成packageへ依存させない。
- メモリ上の業務状態とstale read dataは、要件を満たす最小寿命のPage／Business flow／Login session ViewModelまたは明示的なStoreを唯一のsource of truthとする。永続状態のsource of truthはStorage／DBとし、Repositoryへ所有させない。
- 同じ業務上の事実を表すmutableなsource of truthを複数箇所へ複製しない。表示用のfilter、sort、集計等は正本から導出し、独立したmutable fieldとして同期しない。未保存入力、楽観更新差分、処理開始時snapshot等は、正本とは意味と寿命が異なることを型と所有scopeで明示する。性能目的でprojectionをmemoizeする場合も、正本のrevisionに追従して無効化できる派生cacheとする。
- UseCaseはplain Dartのstatelessなclassまたはfunctionとし、`Ref`、provider、処理結果cacheを持たせない。Repository等への依存が必要な場合はconstructor injectionし、Riverpodによる生成が必要ならcomposition側にproviderを置く。共有される複雑な業務orchestrationがない処理のためにUseCase providerを増やさない。
- ViewModel／Controllerからbusiness Repository providerを直接read／watchせず、data accessを伴うaction／queryはUseCaseを介する。Repository実装とUseCaseの結線はcomposition providerだけが担当する。
- Serviceは原則として外部data sourceを包むstatelessな接続境界とする。camera、画像認識、audio等で状態を持つnative sessionが不可避な場合は、session IDと所有scopeを持つresource／controllerとしてService本体から分離し、生成、停止、disposeの所有者を明示する。
- データ更新は `View → ViewModel → UseCase → Repository → Service／Storage`、状態通知は `Service／Storage → Repository → UseCase → ViewModel → View` の単方向データフローを基本とする。層を飛び越えた更新、View／ViewModelからRepository／Service／Storageへの直接アクセス、ServiceからViewModel／UIへの直接通知を行わない。
- Riverpod と `riverpod_generator` を利用する。production codeのprovider宣言はすべて`@riverpod`／`@Riverpod`から生成し、`Provider(...)`、`NotifierProvider(...)`等を手書きしない。
- Riverpodの利用を、stateless objectを組み立てるDependency providerと、mutable stateを所有するViewModel／明示的なStore providerに区別する。Dependency providerはDIであって業務stateのsource of truthとみなさない。業務dataを返す`FutureProvider`／`StreamProvider`をRepositoryやViewModelの代替として増やさない。
- ViewModel はgeneratorが生成する`_$ViewModel`を継承した`Notifier`／`AsyncNotifier`を基本とし、画面の状態を`freezed`で生成した不変なStateとして公開する。ViewModel／Controllerのproviderや公開Stateを手書きする例外は設けない。
- Flutter公式Architecture GuideのCommand patternは別のCommand classを必須とせず、ViewModelの型付きmethod、実行中／成功／失敗を表すimmutable state、必要に応じた`UiEffect`の組み合わせで実現する。Viewはmethodを呼ぶだけとし、非同期処理や重複実行制御をViewへ持たせない。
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
- Widget分割は行数の短縮ではなく、独立した責務、局所的な再build、Widget lifecycle、Semantics、testまたはcatalog use caseを基準に行う。単発の装飾を機械的にclassやfactoryへ移さない。
- 再利用するUIはconst constructorを持つ命名済みWidgetとcompositionを基本とする。Widgetを返すglobal factoryや、任意のWidgetへpadding／center等を生やす汎用extensionを既定にせず、layout所有者とWidget treeを明示する。
- `BuildContext` extensionはThemeやdesign token等のUI-onlyな安定accessorに限定し、provider、Repository、navigation、外部I/Oを解決するservice locatorとして使用しない。
- 大規模リストには `ListView.builder`、`SliverList.builder`、`SliverGrid.builder` などの遅延生成を利用する。
- `SliverToBoxAdapter` 内に大規模な `Column` を配置するなど、仮想化を失う構成を避ける。
- パフォーマンス判断は Stateless／Stateful の種別だけで行わず、Flutter DevTools の frame chart と rebuild 情報で計測する。

## 入力フォーム／Validation

- 初期の業務画面は入力項目が少ないため、`reactive_forms`、`flutter_form_builder`等の包括的なform libraryを導入せず、Flutter標準の`Form`／`FormField`／入力WidgetとRiverpod ViewModelの型付きForm Stateを使用する。動的な項目追加、深いFormArray、複雑なcross-field依存、非同期validationが多数の画面で反復する段階になった場合に再評価する。
- Form Stateは少なくとも各項目の型付きvalue／error code／dirty、form全体の`isDirty`／`isValid`、submission stateを保持する。`TextEditingController`、`FocusNode`、`ScrollController`等のFlutter objectはPageローカルで管理し、ViewModelへ保持させない。
- client validationは利用者が入力を開始した後、入力変更のたびに実行して表示へ反映する。初期表示直後から未入力errorを一斉表示せず、編集された項目または送信操作後の項目を対象とする。
- 必須、形式、文字数、値域、項目間整合等の即時計算可能な規則はclientで検証し、同じ制約をserverでも検証する。client validationは操作支援、server validationは最終的な正当性保証とし、clientを通過したことをserverが信頼する前提にしない。
- 入力中にserverへ問い合わせる非同期validationは、業務上必要な重複確認等に限定し、debounce、古いrequestのcancel／結果無視、loading表示を設ける。通常のserver validationは送信時に行う。
- client／serverのvalidation結果は共通の型付きfield IDとerror codeへ正規化し、現在localeの文言へViewで変換する。特定項目へ対応しない業務error／通信errorはform全体のerror領域へ表示し、server message文字列だけで項目を特定しない。
- scanner、選択Dialog、手入力等の入力経路は、同じViewModelのfield更新methodを経由してdirty判定とvalidationを実行する。入力経路ごとに別のform stateを持たない。
- 送信操作は一度に1件だけ実行し、submission stateが`submitting`の間は送信buttonを非活性にしてspinner等で処理中を表示する。連打防止をUIだけに依存せず、ViewModel側でも二重実行を拒否し、更新APIでは必要に応じてoperation ID／idempotency keyも使用する。
- 成功が前提に見える送信actionもfire-and-forgetにせず、原則として完了をawaitして成功／失敗を状態へ反映する。画面をblockingしない操作はbackground処理として責任境界、失敗通知、retry可否を明示し、戻り値を意図せず破棄しない。
- 送信前のclient validationまたはserver validationでerrorとなった場合は、field errorとform errorを表示し、画面上で最初のerror項目までscrollしてfocusする。折りたたみ、tab、子画面内の項目は必要な領域を開いてから移動し、focus不能なerrorはform error summaryから特定可能にする。
- `isDirty`は初期値または直近の送信成功値と現在の正規化済みvalueを比較して判定する。送信成功時は現在値を新しいbaselineとしてdirtyを解除し、単なるfocus／blurや表示formatの差だけでdirtyにしない。
- dirtyなformから離脱する場合は確認Dialogを表示し、編集を継続するか入力途中データを破棄して遷移するかを選択させる。AppBar back、Android system back、iOS back gesture、Routerによるpopを同じ`PopScope`方針で扱い、送信成功後または明示的な破棄後はDialogを表示しない。
- dirty離脱Dialogは利用者が開始した通常の離脱操作を対象とする。認証期限切れ、強制更新、致命的なsession破棄、OSによるprocess終了では遷移を阻害せず、既定方針どおり入力途中データを破棄する。
- 入力途中データはPage／Business flow scopeの既存方針どおり永続化せず、破棄を選択した場合またはscope終了時に消去する。アプリ終了やOSによるprocess終了後の復元は行わない。
- unit testではfield単位、cross-field、dirty、submissionの状態遷移を検証し、widget testでは入力中error、二重送信抑止、最初のerrorへのscroll／focus、dirty離脱Dialogを検証する。

## 共有Widgetの扱い

Widgetは最初から共通化せず、最も狭い利用範囲で所有する。配置先は次の順序で判断する。

1. 1画面だけで使用する場合はPageと同じfeatureの `ui/<feature>/widgets` に置く。
2. 同じfeature内の複数画面で使用する場合も、そのfeature内に留める。
3. 複数featureで使用するアプリ固有の複合Widgetは、アプリの `ui/core/ui` へ昇格する。
4. 業務概念に依存せず、見た目・操作・アクセシビリティを標準化するWidgetは `design_system` packageへ昇格する。

`design_system` には以下を含める。

- Color、Typography、Spacing、Radius、Elevationなどのdesign token
- Theme／ThemeExtension
- Dialog、Loading、Empty Stateなど、Material標準Widgetだけでは表せない共有UI primitive
- 一貫したタップ領域、Semantics、エラー表示、disabled／loading状態

Materialの`FilledButton`、`OutlinedButton`、`TextButton`等はThemeで見た目を統一し、単なる転送wrapperをDesign Systemに作らない。強調度は画面内の役割に応じてMaterial標準variantから選び、安定した`SemanticId`は呼び出し側の`Semantics.identifier`へ明示する。複数featureで同じ独自状態と操作契約が実際に共有された場合だけ、責務を限定したcomponentへの昇格を再検討する。

`design_system` には以下を含めない。

- Repository、API client、認証、画像認識SDKへの依存
- Riverpod providerや特定ViewModelの直接参照
- 注文、商品、ユーザー権限など特定featureの業務判断
- 特定画面の遷移や副作用

- アクセシビリティの詳細仕様はUI／UX設計で具体化するが、初期実装から最低限のtechnical baselineを適用する。Material等の標準Widgetが持つSemanticsを壊さず、主要操作をVoiceOver／TalkBackから識別・実行可能にし、tap targetを原則48×48 logical pixel以上とする。大きなtext／display scaleでも主要な情報と操作を失わず、色やHapticだけで状態を伝えず、Form errorには修正可能な案内を表示する。
- contrast、読み上げ順、focus移動、keyboard／switch操作、motion低減、画像説明等の最終基準はデザイナーと別途定義し、design token、共通Widget、受け入れtestへ反映する。Semantics／automation ID方針は自動テスト可能性を確保する最低限の技術方針であり、最終的なアクセシビリティ仕様を代替しない。
- モバイル中心でもphone／tablet、回転、split view、safe area、software keyboard、text scaleの差へ対応し、固定pixel幅だけを前提とした画面を作らない。compact／medium等のlayout breakpointとresponsive primitiveはdesign systemへ集約し、主要Form、Menu、scanner画面をiOS／Androidの代表的な画面幅で確認する。
- Webは同じresponsive primitiveで基本操作が成立する範囲までとし、Web専用UXやモバイルとの完全なlayout同一性は求めない。

- 共有Widgetは値とcallbackを引数で受けるpresentational componentを基本とし、providerを直接watchするcontainer Widgetと分離する。
- アプリ固有の複合WidgetではRiverpod利用を許容するが、provider依存を公開APIから判別できる命名・配置とし、再利用可能な見た目部分は分離する。
- 2箇所で似ているだけでは即座に共通化せず、責務、状態、変更理由が同じ場合に昇格する。異なるfeature都合の条件分岐が増えた場合はfeature側へ戻す。
- 共有WidgetのAPIへ多数のboolean flagを追加して画面差を吸収しない。variantを型で表すか、composition、slot、builder、個別Widgetへの分割を検討する。
- `BuildContext` や `WidgetRef` をサービス層へ渡さず、UIイベントをViewModelのメソッドまたはcallbackへ変換する。
- design tokenを経由せず画面ごとに色、余白、文字サイズを直接指定することを避ける。
- `design_system` の主要Widgetには、通常、loading、disabled、error、長文、大きな文字サイズなどのwidget testを用意する。

### Design system catalog／Widgetbook

- 実行可能なWidgetbook runtimeと単一`main()`は開発専用の`apps/widgetbook`だけが所有する。Design SystemのWidgetbook runtime、annotation、generatorは`packages/design_system`のdev dependencyに限定し、通常依存と公開production APIへ露出させない。所有sourceに同居するUse Case symbolはproduction向けの`show` exportから除外し、production applicationのplugin graphにtransitive native pluginが登録されていないことを生成済みplugin metadataで検査する。
- 実行可能なWidgetbookの`main()`は`apps/widgetbook`だけに置く。この単一catalogはDesign System primitive／componentとアプリScreenのUse Caseを一つのnavigation treeとして生成する。aggregate navigationではアプリScreenを`[App Screens]`、Design Systemを`[Design System]` category配下へ明示的に分ける。
- Design SystemのUse CaseはWidget、Foundation、function-based surface、Material specimenそれぞれの所有sourceへ同居させ、dev-only生成treeだけを専用`widgetbook_catalog.dart` entrypointから`apps/widgetbook`の単一catalogへ合成する。Knobとconstructor引数の対応を明示し、複数引数のconstructor不変条件は一つのUse Case内で関連引数をまとめて構築する。Use Case symbolと生成treeを通常の`design_system.dart` production APIからexportしない。
- アプリScreenおよびアプリ所有のfull-screen patternのUse Caseとfixtureも`apps/widgetbook`で所有する。Use Caseはroot applicationにある実Screenだけを定義し、Repository、環境差、初期ViewModel state等のmockは唯一のWidgetbook `main()`にあるroot `ProviderScope`から注入する。
- root applicationとDesign Systemのproduction APIはWidgetbook packageを知らず、`widgetbook_catalog`からroot applicationとDesign Systemへの一方向依存だけを許可する。Design Systemの所有sourceでは同居Use Caseのためにdev dependencyのWidgetbook importだけを限定許可し、business app、Riverpod、Repository、外部SDK、flavor、secretを持ち込まない。
- 状態として意味のあるvisual primitiveには通常、loading、disabled、error等の固定use caseを用意する。長文、light／dark、大きなtext scale、phone／tablet幅は代表fixtureとaddonを組み合わせ、catalog全体を横断して観察可能にする。全primitiveと全条件の直積は要求しない。
- Widgetbookは探索とdesign reviewの補助であり、widget／Semantics test、golden test、VoiceOver／TalkBack、実機layout検証を代替しない。Widgetbook Cloudや外部visual regression serviceは初期範囲に含めない。
- 開発者向け起動、test、Web buildは`mise` taskを入口とする。`mise run widgetbook`は`apps/widgetbook`にある唯一の実行可能catalogを起動する。独自Use Case generatorは持たず、`widgetbook_generator`のnavigation tree生成と生成差分検査だけを一組で維持する。

### Dialog／BottomSheet／Loadingの階層

- 表示フィードバックは、`design_system` のUI primitive、アプリ共通の `ui/core`、feature固有UIの3階層に分ける。
- `design_system` は `ConfirmDialog`、`LoadingIndicator`、`BlockingOverlay`、`showBottomSheet`、`showSnackbar` 等の見た目と基本操作を提供し、Riverpod、Repository、通信エラー分類、画面遷移へ依存しない。
- アプリで使用する確認Dialogは対象platformによらずCupertino alertの視覚・操作様式へ統一し、`design_system`の`ConfirmDialog`／`showConfirmDialog`を唯一の共通入口とする。Material component catalogに置く標準Widgetの参照見本は、プロダクト用Dialogの実装方針には含めない。
- `ui/core` はdesign systemのprimitiveを組み合わせ、AppBar、SafeArea、キーボードdismiss、Page loading、エラー領域、Semantics等の画面共通動作を担う `AppPageFrame` を提供する。多数のboolean flagで状態を表現せず、型付きstate、slot、compositionを使用する。
- feature固有のDialog／BottomSheet／Snackbarは、ViewModelが型付きの `UiEffect` を一度限りの副作用として公開し、Page scopeのView／`AppPageFrame`が`ref.listen`で受け取って表示する。ViewModelやRepositoryから`showDialog`等を直接呼び出さない。
- Loadingはcomponent、page、global blockingに分ける。すべてのHTTP通信をglobal loadingへ自動連動させず、ボタンや一覧の局所処理、画面全体の処理、起動／Session loading／強制更新等のアプリ全体処理をそれぞれ適切な階層で表示する。
- `MaterialApp.router`付近にApp scopeの `AppOverlayHost` を配置し、認証期限切れ、メンテナンス、強制アップデート、サービス全体停止、致命的な初期化エラー、DB／outbox基盤の継続不能な異常など、アプリ横断で一貫した扱いが必要な通知を表示する。
- 通信層とRepositoryは例外を共通のエラー型へ変換して上位層へ返し、UIを直接操作しない。画面の取得／送信失敗、validation、業務エラー、outboxの個別失敗は原則としてfeature側で扱い、認証期限切れやサービス全体停止等だけをglobal通知へ昇格する。
- `AppOverlayHost` は通知の一意なeffect ID、重複排除、優先度、直列表示、background中の保留、logout時のユーザー固有通知破棄を管理し、複数のDialogやOverlayを同時表示しない。
- 共通FrameとOverlayには安定したSemantics.identifierを付与し、表示、操作、重複抑止、優先度、route遷移中／background復帰時の挙動をwidget testおよびPatrolで検証する。

## Providerのスコープ設計

### 基本方針

- アプリ起動時にroot `ProviderScope`を1つ構築し、App scopeとしてアプリ終了まで維持する。
- `ProviderContainer`を直接作るのは、unit test、Dart-only entrypoint、UIツリーから独立した処理など、状態コンテナを分離する明確な理由がある場合に限定する。
- App、Login session、Business flow、Pageというscope名は業務上の論理的な寿命を表し、それぞれにmutable stateを保持するnested `ProviderScope`／`ProviderContainer`を必ず作ることを意味しない。
- Login session、Business flow、Pageの状態は、安定した`sessionId`、`flowInstanceId`、`pageInstanceId`等をkeyにしたprovider familyとauto-disposeを基本とする。route subtreeのhostが必要なfamilyをwatchし、最後のlistenerが外れた時点でdisposeできる構成にする。
- nested `ProviderScope`は、現在のcontext ID、flavor／stub／事前初期化済み実装の注入など、明確なsubtree差が必要な場合に限定する。mutableなViewModel／業務state一式をoverrideして寿命管理する用途には使用しない。
- familyのkeyは型付きのimmutable valueとし、安定した`==`／`hashCode`を持たせる。業務model全体や可変collectionをkeyへ使用しない。
- provider定義は巨大な共通ファイルへ集約せず、状態または依存を所有するfeature／packageの近くに置く。
- mutable stateを所有できるproviderは、責務と寿命を明示したViewModelまたはPage／Business flow／Login session Storeに限定する。単なる依存注入providerとstate owner providerを命名・配置・reviewで混同しない。
- `app/composition/<responsibility>`には、環境設定、事前初期化済みSDK、Repository実装とUseCaseの結線など、composition rootとして必要なDependency providerだけを責務単位で置く。mutable state owner、Widget、外部SDKの具象adapterを置かず、巨大な単一providerディレクトリへ戻さない。
- Page state ownerは`ui/<feature>/pages/<page>`、複数PageをまたぐBusiness flow state ownerは`ui/<feature>/flow`へ配置する。Login session／App state ownerは`app/<responsibility>`へ置き、App全体のUI表現だけを`ui/core`へ置ける。Repository実装、UseCase、外部SDK等の実装選択を行うproviderは`app/composition/<responsibility>`へ置き、独立package自身がruntime instanceを所有する場合だけそのpackageへ配置する。所有寿命を隠す汎用`view_models`ディレクトリへstate ownerを置かない。

### 寿命

- providerの論理的な寿命を、App scope、Login session scope、Business flow（Tree）scope、Page scopeの4段階に分ける。
- App scopeには、環境設定、Router、認証Repository、HTTP client、DB、監視、SDK基盤など、未ログイン時を含めアプリ全体で共有する依存を置く。
- 画面を離れてもアプリプロセスの終了まで保持したいFilter条件などは、所有者とキーを明示したApp scopeの状態として保持できる。ただし、ユーザー固有の条件はLogin session scopeを優先し、App scopeへ置く場合もlogout／ユーザー切替時の初期化またはユーザーごとの分離を必須とする。
- Filter条件は一律にApp scopeへ集約せず、Page内だけならPage scope、同一業務内ならBusiness flow scope、再ログインまで共有するならLogin session scope、未ログイン状態を含めアプリ全体で共有する場合だけApp scopeとする。
- App scopeはメモリ上でアプリプロセス中に維持される寿命を表す。App scopeのFilter条件はShared PreferencesやDBへ永続化せず、プロセス終了・アプリ再起動時に初期値へ戻す。
- Login session scopeはログイン成功後の`sessionId`をkeyとするViewModel／Store providerとしてcurrent user、権限、メニュー、ユーザー依存のメモリstate等を保持する。logout／認証期限切れ時は対応familyを明示的にinvalidateし、別ユーザーへ引き継がない。
- Business flow scopeはメニューから業務へ入るたびに発行する`flowInstanceId`をkeyとし、配下の小画面間に共有する入力途中データ、選択、スキャン結果、処理状態がある場合だけauto-dispose familyを作る。stateのない論理寿命を表すためだけのmarker providerは作らない。flow stateをhostから直接watchできない構成では、通常のflow exit navigationが確定した後に該当keyを明示的にinvalidateし、logout／認証期限切れではsession終了処理から破棄する。
- Page scopeは各route pageの`pageInstanceId`または同一instanceを特定できる安定したkeyを使うauto-dispose familyで、フォーム表示状態、ページ内検索条件、スクロール位置、選択状態等を保持する。pageをpopして最後のlistenerが外れた時にdisposeする。
- Business flowのTree scopeとPage scopeはNavigator上の対応するroute subtree／pageの寿命に結び付けるが、Navigatorがprovider instanceを自動生成・破棄するとはみなさない。stateがある場合はroute hostのwatchとkey付きprovider、またはflow exit navigationの確定後に実行する明示的なinvalidateによって関係を示す。
- 子画面をpushしている間は親のPage scopeとBusiness flowのTree scopeを維持する。子画面をpopした場合は子のPage scopeだけを破棄し、最初のMenuへ戻った場合は業務配下のすべてのPage scopeとTree scopeを破棄する。
- `@riverpod`／code generationのauto-disposeをBusiness flow／Pageの短命な状態の既定とする。Business flow host等、必要な期間だけwatchを維持する所有者を明示し、偶発的なWidgetのwatch状態だけに業務stateの寿命を依存させない。
- 引数を受け取るproviderは、引数の組み合わせごとに状態が生成されるため、原則auto-disposeとする。引数には安定した `==`／`hashCode` を持つimmutableな値を使用する。
- `@Riverpod(keepAlive: true)` はApp scope等、listener不在でも維持する根拠と明示的な破棄条件がある状態に限定する。Business flow／Page stateを安易にkeepAliveにしない。
- APIレスポンスをメモリ上でstale dataとして保持する場合は、所有するViewModel／Storeのscope、再取得契機、有効期限、破棄条件を明示する。Repository内部にはcacheしない。
- Stream、Timer、Controller、subscription、cancel tokenなどは `ref.onDispose` で確実に解放・cancelする。
- logout／認証期限切れ時はLogin session、Business flow、Pageのroute hostをtreeから外して対応するauto-dispose familyを破棄し、別ユーザーへ前セッションの状態、cache、認可情報を引き継がない。route hostに直接所有されないsession Storeだけをcomposition rootから明示的にinvalidateし、tokenは認証Storage／SDKから明示的に消去する。
- Business flowの終了時は該当`flowInstanceId`のhostと配下のPage hostをroute treeから外すことを通常の破棄経路とする。listenerが残る状態でfamilyを先にinvalidateすると同一keyのstateを再生成し得るため、route所有providerには二重の破棄責任を持たせない。route外に所有されるfeature stateだけをflow終了後に明示的にinvalidateする。

### Scopeとoverride

- flavor、テスト、スタブ、Fake、事前初期化済み依存の差し替えにはroot `ProviderScope.overrides`を使用する。
- Login session、Business flow、Pageのmutable stateはID付きfamilyで表現し、route側は対応IDの発行、受け渡し、hostでのwatch、host除去によるauto-disposeを担当する。
- Business flow hostは`flowInstanceId`付きproviderをwatchし、子routeへ遷移しても親Shellが存在する間は同じstateを維持する。具体的な業務dataは同じkeyのfamilyから参照し、root providerへ退避して延命しない。
- Page scopeはpage内でwatchする`pageInstanceId`付きauto-dispose providerで表現する。同一screenを複数積む例外機能でもkeyによってinstanceを分離する。
- 動的routingでは、ロードデータにBusiness flowの境界とroute groupを定義し、routing層が業務用`ShellRoute`、flow ID、hostへ変換する。具体的なprovider名、override実装、mutable stateをロードデータへ含めない。
- 最初のMenuはBusiness flowの`ShellRoute`外に配置し、戻る操作で業務Shellがroute treeから削除されたことをTree scopeの終了条件とする。該当flow／page familyはhostのlistener終了によってauto-disposeされることをlifecycle testで保証する。
- entity IDや検索条件を渡す用途では引数付きproviderを使用し、値を渡すためだけのnested scopeを作らない。
- context ID等のscoped providerを例外的に導入する場合は`dependencies`を明示し、`riverpod_lint`で不足を検出する。Dialog／Overlay／Router shellをまたぐ利用では意図したoverrideが継承されることをwidget testで確認する。
- Business flowへの進入、子画面のpush／pop、最初のMenuへの復帰、logoutについて、対応familyが意図した時点でdispose／invalidateされ、`ref.onDispose`による通信、Stream、Timer等のcancelが実行されることをwidget testで確認する。
- provider overrideをサービスロケータのように各画面へ多用せず、環境差、テスト差、明確なsubtree差に用途を限定する。
- Riverpod 3では非表示Widgetのlistenerが`TickerMode`に基づいてpauseされる。pause／resumeは処理負荷の制御として利用し、業務データを保持する保証は明示したscope寿命で与える。

### Viewからの利用

- 描画に必要な状態は `ref.watch`、イベントハンドラからの命令は `ref.read(provider.notifier)`、SnackBarや画面遷移など一度限りのUI副作用は `ref.listen` を基本とする。
- `build`中にAPI呼び出し、provider更新、画面遷移を直接実行しない。
- 画面全体で大きなStateをwatchせず、`select`、局所的なConsumer、Widget分割によって更新範囲を限定する。
- ViewModel同士を相互参照させない。共有処理はRepository／UseCaseへ移し、必要な一方向の依存だけをproviderで表現する。
- providerの状態遷移は`ProviderObserver`で観測可能にする。debugのローカルTalkerログでは状態値も記録し、release telemetryには状態値を送らない。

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
    ├── Session loading
    └── Login session scope
        └── Menu
            └── Business flow scope
                ├── Business root page scope
                └── Child page scope
```

- `flutter_native_splash`を使用し、Flutter Engineの初期化中に表示するiOS／Android／WebのNative Launch Screenを生成する。
- `flutter_native_splash`は生成ツールとしてdev dependencyに置き、通常は最初のFlutter frameでNative Launch Screenを終了する。`preserve()`／`remove()`への実行時依存は使用しない。
- Native Launch Screenの直後にFlutterのSplash／Bootstrap画面を表示し、環境設定、ローカルDB、認証セッション復元、最低限必要なSDKの初期化を非同期で行う。
- OSによるプロセス終了後は、業務Navigator stack、Navigation Intent／UiEffect、App scopeのFilter条件、Page scope、Business flowのTree scope、入力途中状態を復元しない。Flutterのstate restorationを業務画面の復元には使用せず、再起動時はSplashからbootstrapをやり直す。
- Auth0 Credentials Managerに有効な認証セッションが残っている場合も、Session loadingでユーザー情報、メニュー定義、route graphを再取得し、以前の業務画面ではなく最初のMenuを表示する。
- SQLiteのoutboxはプロセス終了後も維持し、bootstrap完了後に状態を復元して、認証と通信が利用可能になった時点でpending操作の自動送信を再開する。
- Native Launch ScreenとFlutter Splashの背景色、ロゴ位置を合わせ、切り替え時の白画面や視覚的なjumpを抑える。
- `dev`、`stg`、`prod`ごとに `flutter_native_splash-<flavor>.yaml` を用意し、`dart run flutter_native_splash:create --all-flavors`で生成する。ロゴ、背景色、Android 12以降の設定を各flavorで明示する。
- Splash完了後、認証セッションがなければLogin、復元できればSession loadingへ遷移する。
- Login成功後はSession loadingでユーザー情報、権限、メニュー定義などを取得し、Login session scopeを構築してからMenuを表示する。
- Splash、Login、Session loadingから次画面への遷移はreplace／redirectとして扱い、システムbackで過去の起動画面へ戻らないようにする。
- 認証期限切れまたはlogout時はBusiness flowとLogin session scopeを破棄し、Loginへredirectする。
- 認証期限切れ時は動的route graphを固定ルートだけの状態へ戻し、業務Navigator stack、未処理のNavigation Intent、Page scope、Business flow scope、Login session scopeを破棄してLoginへ遷移する。App scopeは維持する。
- 再ログイン後はSession loadingでメニューとroute graphを再取得し、期限切れ前の業務画面やroute parameterへ自動復帰しない。
- Menuから業務画面へ入るroute subtreeは `ShellRoute`を基本とし、親にBusiness flow scopeを配置する。小画面へのpush中も親Shellを保持する。
- BottomNavigationBarなど複数branchのNavigator stackを保持する要件がある場合のみ `StatefulShellRoute`を使用する。
- 初期化失敗時は無限Splashにせず、再試行可能なエラー状態、オフライン継続可否、致命的エラーの終了導線を定義する。

### 動的な業務ルーティング

- 業務ルートの path、親子関係、遷移可能な画面構成、メニューからの遷移先は、Login 後にロードするデータに基づいて可変とする。
- アプリが実装済みの画面と builder は screen ID をキーとする静的 registry へ登録し、ロードデータから任意の Dart コードや未知の Widget を生成しない。ロードデータは registry 上の画面を組み合わせて route graph を構築するために使用する。
- route設定データはschema versionを持ち、アプリが対応するversionだけを受け入れる。route ID、screen ID、path、親子関係、表示方法、scope種別などの具体的なschemaは設計工程で定義する。
- 動的な route graph は `GoRouter.routingConfig` と `RoutingConfig` を用いて反映し、固定ルートと同じ Router 配下で管理する。動的ルートにも必要なShellRoute、flow ID、Business flow providerをwatchするlifecycle hostを構築する。
- route graph は Login 後の Session loading でメニュー定義とともに一度だけ取得・検証し、Login session scope にimmutableな設定 snapshot と version を保持する。取得または検証に失敗した場合は Menu を表示せず、再試行可能な設定エラーとして扱う。
- Login session中はroute graphとメニュー定義を再取得・更新せず、同じin-memory snapshotを使用する。次回の取得はlogout後の再ログイン、認証期限切れ後の再認証、またはLogin session全体を明示的に再初期化する場合に限定する。
- `GoRouter.routingConfig` は固定の起動／認証ルートへ、Session loadingで構築した業務route graphを一度反映するために使用し、操作中のhot update機構としては使用しない。logout／認証期限切れ時は業務route graphを破棄して固定ルートだけへ戻す。
- route graph のロード時に、未知の screen ID、重複する route name／path、存在しない親、循環、到達不能な画面、不正な初期画面を検証する。開発・テストでは fail-fast し、fixture を用いた自動テストで設定不備をバグとして検出する。
- 未知のroute ID、必須parameter不足、型変換失敗は通常の業務エラーとして扱わず、開発・設定上の不具合としてassert、route validator、fixture test、CIで事前に検出する。本番専用の詳細な復旧UIは作り込まない。
- release buildでは想定外のNavigation Intent／route parameter不整合によってアプリ全体をcrashさせない最小限のguardを設け、遷移を実行せず現在画面を維持して診断情報だけを記録する。
- Session loadingで取得したメニュー／route graphのvalidationに失敗した場合は利用者が遭遇し得る起動エラーとして扱い、Menuへ進めず、設定の再取得とlogoutを選択できる汎用エラー画面を表示する。前回の設定snapshotは永続化しないため、未検証または古いgraphへfallbackしない。
- 利用者向けには設定の内部構造やscreen IDを表示せず、再試行案内と問い合わせ用の非機密なerror IDを提示する。開発／stgではvalidationの詳細を出力し、本番ではconfig version、error ID、検証項目を監視ログへ記録する。
- 画面遷移はロード・検証済みの menu／route model を起点とし、任意の文字列 path を UI 層へ散在させない。未知の route へ利用者が直接遷移する利用形態は初期要件に含めない。
- 動的routeのlocation生成は登録済みroute nameと`GoRouter.namedLocation`の`pathParameters`／`queryParameters`へ一本化し、path templateの文字列置換や事前encodeを独自実装しない。
- route経由で受け渡す値はpath parameterとquery parameterに限定する。必須の識別子はpath、任意の表示条件やfilterはqueryを基本とし、Router境界で型変換とvalidationを行う。
- 親画面から子画面へ引き継ぐ具体的な業務データや入力状態は、routeの`extra`や任意のMapへ格納せず、Business flow scopeまたはPage scopeのproviderを介して共有する。route parameterには共有状態を特定するために必要な安定したIDだけを含める。
- 子画面で選択・編集した具体的な業務データはTree／Page scopeのproviderを更新し、戻り先の画面が同じproviderを監視して反映する。Navigatorの戻り値へ業務modelや任意のMapを格納しない。
- `push<T>`の戻り値を使用する場合は、確定、キャンセル、削除等の画面制御に必要な小さなsealed class／enumに限定する。戻る操作自体は通常の`pop`とし、業務データのsource of truthはscope内のproviderに維持する。
- 画面遷移の要求はsealed class等で表現した型付きのNavigation Intentとし、route ID、型付きpath parameter、型付きquery parameterを保持する。任意の文字列pathや`Map<String, dynamic>`をViewModelから直接渡さない。
- ViewModelはNavigation Intentを一度限りのUI副作用として公開し、View側の`ref.listen`が動的route graph上のpathへ解決して`GoRouter`を実行する。ViewModelへ`BuildContext`、`GoRouter`、Navigator keyを渡さない。
- `build`中に画面遷移を実行せず、各Navigation Intentに一意なeffect IDを持たせるなど、rebuildやlistener再登録によって同じ遷移を複数回実行しない仕組みを設ける。
- 同一Navigator stackへ同じscreen IDを複数積む構成は原則として採用しない。現在のstack上に存在するscreenへの重複pushを検出し、同一intentの無視、既存画面への復帰、設定エラーのいずれかとしてrouteの用途に応じて処理する。
- 同一screenを異なる対象について複数積む必要が生じた機能だけを例外とし、page instance ID、Page key、provider family／scopeの分離、back時の破棄を個別に設計する。初期構成では汎用的な複数instance対応を前提にしない。
- Back操作は原則としてNavigator stackをpopし、固定のMenu routeへ直接遷移せず遷移元の画面へ戻る。Androidのsystem back、iOSのback gesture、AppBarの戻る操作で同じstackと離脱規則を使用する。
- Business flowのrootから戻った結果として最初のMenuが再表示された場合に、業務用ShellRouteとTree scopeを破棄する。「Menuへ戻る」専用操作は基本フローに含めず、必要な業務だけ例外として明示する。
- 離脱確認、処理中のBack抑止、カメラ／音声等の停止は各画面またはBusiness flowの要件として定義し、動的route設定から任意の処理を実行させない。
- 動的route graphは通常のPageと必要なfullscreen dialogを対象とする。一般的なDialog／BottomSheet／Snackbar／Loadingはrouteとして動的定義せず、design systemと各画面の`AppPageFrame`／`UiEffect`で管理する。
- 初期実装のクライアント側制御は、ロードデータに基づくメニューおよび route の表示・非表示までとし、詳細なクライアント認可モデルは設けない。
- メニュー／routeの非表示はUX上の制御でありsecurity boundaryとはしない。APIの認証・認可はバックエンドで常に検証し、非表示routeへ到達できないことだけを権限保証として扱わない。
- Deep Link／Universal Link／App Link から業務ルートへ直接遷移する機能は初期検討対象外とする。

## データモデルとコード生成

- `freezed` と `freezed_annotation` を利用する。
- JSON シリアライズには `json_serializable` を利用する。
- ルーティングには `go_router` を利用する。`go_router_builder` による型安全な生成は Splash、Login、Session loading、Menu、エラー画面などの固定ルートに使用し、業務ルートはロードデータから実行時に構築する。
- generator packageを依存へ置くだけでは導入済みとみなさない。生成annotation、`part`、生成物、生成コマンド、生成差分検査を一組として維持し、構造検査で手書きProvider／ViewModel provider／ViewModel Stateと固定ルートの生成漏れを拒否する。
- recordはprivate／localな一時結果と分解代入に限定する。公開API、ViewModel State、domain value、永続化／serialization、field追加が見込まれる契約には命名済みimmutable型を使用する。
- 異なるvariantが異なるdataまたはbehaviorを持つ有限状態にはsealed型とexhaustive switch、dataを伴わない単純な閉じた選択肢にはenumを使用する。
- FreezedはDTO、Application／Query Model、ViewModel State、およびRepository契約のpure data carrierに適用する。Repositoryのrequest／result／snapshot／itemのようにimmutableな値を受け渡すだけの型はFreezedを標準とし、生成API DTO／Storage rowとは別型のままdata adapterで明示変換する。強い不変条件や状態遷移を所有するDomain Entity／Value Object、mutable lifecycleを持つresource、exception／error境界には機械的に採用しない。公開`copyWith`から不正状態を作れないかを確認し、OpenAPI生成model等、別generatorがsource of truthを所有する型をFreezedへ置換しない。
- Freezedのcollection viewだけをdefensive copyとみなさない。Repository snapshot等が呼び出し元のmutable collectionから独立する必要がある場合は、public factoryまたは境界処理で`List.unmodifiable`／`Map.unmodifiable`へコピーしてから生成constructorへ渡し、その不変性をtestする。
- constは不変Widget、token、fixtureの再生成抑制、code generationはState、provider、route、serializationの構造契約とboilerplate削減を担う。行数削減をruntime性能改善とみなさず、性能判断は計測する。
- API クライアントは OpenAPI 定義から生成し、HTTP クライアントに Dio を利用する。
- Flutter appは`swagger_parser`がFreezed／Retrofit向けに生成する`api_client`を利用する。比較で劣勢かつruntime未使用だったOpenAPI Generator版は、二重生成・依存・品質gateの保守費を避けるため削除し、rollback候補として保持しない。
- API契約のsource of truthはOpenAPI 3.1.0とし、nullableは`type: [T, "null"]`または`anyOf`で表現する。契約を消費するclient／mock generatorは3.1対応版へ固定し、同じ契約からの生成差分をCIで検証する。
- 生成ツールのバージョンを固定する。
- CI でコード生成を実行し、生成差分が残らないことを検証する。

## 通信とパース処理

- HTTP 通信は非同期 I/O として実行し、通信処理自体を一律に background isolate へ移さない。
- Dio の `FusedTransformer` を利用し、大規模 JSON の UTF-8／JSON デコードを background isolate へ移す。
- isolate へ切り替えるレスポンスサイズの閾値は設定可能にし、初期値は Dio 標準の 50 KiB とする。
- debugではDio transformerへ渡るgzip等の展開後body byte数を計測し、isolate切替の判断に使用する。`Content-Length`は圧縮、chunked transfer、Webのheader公開条件で一致しない可能性があるため参考値として併記する。
- 閾値を下げる場合は、実機で isolate 起動・データ転送コストを含めて計測する。
- JSON から OpenAPI 生成モデルへの変換は別の CPU 処理として計測し、必要な場合のみ isolate 化する。
- タイムアウト、キャンセル、リトライ、認証更新、transport error正規化の責務を`lib/data/api/runtime`へ集約する。HTTP status／response bodyを業務errorへ変換する責務はdata adapterへ残し、OpenAPI再生成対象の`api_client`へ手書き処理を置かない。独立した再利用先が生じるまでは、アプリ専用通信基盤をpackageへ分割しない。
- 更新系 API は一律に自動リトライせず、UseCase／Repository などの利用側が操作ごとに型付きの retry policy を指定できるようにする。View や ViewModel から Dio 固有の設定を直接渡さない。
- retry policy は少なくともリトライなし、一時的な通信／サーバー障害、悲観ロック競合などを区別し、対象となるエラー種別、最大試行回数、backoff、jitter、timeout、キャンセル条件を定義できるものとする。
- 悲観ロックの取得競合など業務上再試行が必要な処理は専用 policy を選択する。更新処理そのものを再送する場合は、operation ID／idempotency key とサーバー側の保証によって二重更新を防止できることを前提とする。
- online の即時送信と offline queue からの再送で同じ retry policy とエラー分類を利用し、経路によって再試行判断が変わらないようにする。

## エラー処理と観測性

- App scope／Login session scopeの構築に必要な環境設定、認証状態、ユーザー情報、メニュー／route graph、必須SDK、必須DB等を確定できない場合は先へ進めず、Splash／Session loading上で再試行可能なエラー画面を表示する。
- Analytics、Crash Reportingの送信、Haptic Feedback、推奨更新情報、補助的な監視設定等の縮退可能な依存は、初期化に失敗しても該当機能を無効化してアプリ起動を継続する。outbox送信や補助ログ送信等の回復可能な処理は状態を公開しながらbackgroundで再試行する。
- Native releaseのクラッシュ／非fatal例外／ANRの一次解析基盤としてFirebase Crashlyticsを採用する。AndroidはGoogle Play ConsoleのAndroid Vitals、iOSはApp Store Connect／Xcodeのクラッシュ・ハング情報を併用し、SDK初期化前やplatform固有の問題を補完する。
- `FlutterError.onError` と `PlatformDispatcher.instance.onError` をbootstrapで設定し、Flutter framework内の未処理例外と非同期の未処理例外を自動収集する。開発中の例外表示を失わず、debugではconsole、releaseではCrashlyticsへ適切に転送する。
- アプリ固有のlogger／telemetry interfaceを定義し、debug consoleとCrashlyticsの実装を差し替え可能にする。ViewModel、Repository、routing、outboxから特定ベンダーのSDKを直接呼び出さない。
- 開発中の診断ログ基盤にはTalkerを採用し、`kDebugMode`のときだけ初期化する。追加の診断flagは設けず、profile／releaseではTalker連携をtree shakingの対象とする。`lib`から参照するpackageはlintと依存解決の整合性のため通常の`dependencies`に置くが、native pluginを持たないpure Dartのcore packageだけを使用し、releaseへ不要なnative codeやassetを混入させない。debugではconsoleと上限付きin-memory historyを有効にする。
- Talker導入後に一度だけrelease buildのsize analysisと成果物を確認し、Talkerの到達可能codeやnative pluginが含まれないことを検証する。仕組みを確認した後はpackage構成や初期化条件を変更しない限り、毎回のCI gateにはしない。
- Repository／UseCaseが契約どおり動作することはunit test／contract testで担保し、debug logをその代替にしない。全methodの引数と戻り値を一律にtraceするproxyや独自AOP generatorは設けない。実行時にしか得られない外部I/Oの成否、所要時間、timeout、retry、cancel、非同期状態遷移は、Dio diagnostics、performance logger、型付き境界eventで要約して記録する。詳細payloadの診断が必要な場合も対象境界へ一時的かつ明示的に追加し、機密情報と巨大値を既定で出力しない。
- RiverpodはTalkerの`ProviderObserver`連携によりproviderの生成、更新、破棄、失敗とstate／errorの実値をdebugで自動記録する。既定では全providerを対象とし、実測でログ量または性能上の問題が確認された高頻度providerだけを例外的にfilterする。
- Routerは`NavigatorObserver`でpush／popを自動記録する。ログ対象は固定のroute ID／screen IDに限定し、route arguments、location、path parameter、query parameterを記録しない。
- debugのDioには`talker_dio_logger`を接続し、request／response／error、method、実URL、path、query、headers、body、redirect、status、所要時間を自動記録する。認証headerを含めマスクせず、ローカルでAPI挙動を再現・確認できる情報を優先する。
- Dioのデコード前streamを数え、transportによるgzip等の展開後かつUTF-8／JSONデコード前のresponse body byte数を出力する。取得可能な場合は`Content-Length`と`Content-Encoding`も併記し、通信量とデコード対象サイズを区別する。
- outboxのenqueue／送信開始／再試行／成功／恒久失敗、認証遷移、動的route設定のvalidation等、業務上意味のある境界イベントだけはアプリ側で明示的に記録する。個々のViewに`print`やlogger呼び出しを散在させない。
- `print`／`debugPrint`の直接利用とlogging層以外からのTalker直接参照を禁止し、既存lintで検出できない規則はcustom lintまたはreview skillで補完する。
- 明示ログのevent名は`領域.対象.結果`を基本とする固定の技術識別子とし、operation ID／flow IDを相関付ける。文字列を各Viewへ散在させず、logging層の型または共通catalogで管理する。
- debugでは共通performance loggerにより同期／非同期処理を計測し、Talkerへ経過時間を記録すると同時にDart Timelineへtraceを出す。API、response decode、OpenAPI model変換、音声開始、scanner開始／終了、outbox送信を主な計測境界とし、初期slow thresholdは100 ms、音声開始は観測事象に合わせ250 msも明示的な評価点とする。
- アプリが生成するbackground isolateは共通runner経由で起動し、operation名を付けて例外を親isolateのloggerへ転送してからrethrowする。SDKやpackageが内部生成するisolateはFuture／callbackへ返るerrorを各adapter境界で記録し、長寿命isolateを直接生成する場合はerror portも接続する。
- debugでは利用SDKが提供するnative loggingを有効にし、iOSはXcode Console／Console.app、AndroidはLogcatで確認可能にする。SDKがlog callbackを提供する場合はTalkerへ中継し、アプリ独自のSwift／Kotlin処理は共通MethodChannel／EventChannel adapterからlevel、category、messageを送る。OSや第三者SDKのnative log全体を無理に横取りせず、callbackを提供しないものはplatform consoleを一次情報とする。
- crash reportには、flavor、アプリversion／build number、Flutter version、OTA release／patch、route ID、screen ID、route config version、flow instance ID、operation ID、error分類等の非機密contextをcustom key／breadcrumbとして付与する。
- debugのTalkerログは認証情報、API payload、画像認識値等を含み得る機密な開発データとして扱い、consoleとin-memory historyに限定する。ファイルexport、問い合わせ添付、外部ログサービスへ自動転送しない。CIではTalker自体を別flagで切り替えず、機密データを使用しないtest構成によってCI logへの流出を防ぐ。
- releaseのCrashlytics／platform telemetryにはtoken、認証情報、個人情報、画像認識値、raw image、API payload、任意のpath／query parameterを送らない。自動収集する例外messageやDio errorにもこれらが含まれ得るため、release adapterで送信対象のerror型、reason、custom keyを安全な値へ正規化する。識別子を付与する場合も個人を特定しない安定した技術識別子に限定する。
- releaseではすべてのdebug logを外部送信せず、重要な状態遷移、warning、error、crash解析に必要な直近breadcrumbだけを保持する。ログ量、重複、samplingを制御し、ログ送信失敗によって業務処理を失敗させない。
- CrashlyticsはflavorごとのFirebase project／設定ファイルを用意した時点で`AppLogger`のrelease adapterとして接続し、`FlutterError.onError`をfatal、`PlatformDispatcher.instance.onError`をfatal、捕捉済みの回復可能な例外をnon-fatalとして記録する。同一例外の重複送信を避け、初期化失敗時はNo-opへ縮退する。
- Firebase Analyticsによる自動breadcrumbは利用目的、収集データ、同意要件を確認してから追加し、Crashlytics導入の必須条件とはしない。初期実装ではアプリ固有loggerから必要最小限のbreadcrumbを明示的に記録する。
- CI／FastlaneでiOSのdSYMと、難読化／`--split-debug-info`を使用する場合のFlutter／Android debug symbolを対応するreleaseへアップロードし、各flavorのrelease buildでtest crashがsymbolicateされることを確認する。
- Datadogは本稼働アプリでの採用候補とするが、本PoCにはSDK、adapter、RUM、ログ送信、分散traceを導入しない。本PoCの観測性はCrashlyticsとplatform標準情報に限定する。
- WebはCrashlyticsの対象とせず、debug consoleとテスト結果による確認に限定する。

## 認証

- `auth0_flutter` を利用する。
- Auth0 への依存は `auth` package 内へ閉じ込め、ViewModel は抽象化された Repository を利用する。
- 認証情報は各プラットフォームの安全なストレージへ保存する。
- Native と Web の認証フローおよびストレージ差異を View へ漏らさない。

## ローカルデータ管理

- アプリのサンドボックス内に SQLite のローカル DB を組み込み、Dart からの型安全なデータアクセス、schema migration、transaction、監視可能な query には Drift を使用する。
- 業務画面の入力途中データは原則としてメモリ上の Business flow scope にだけ保持し、業務画面から離れた場合やアプリが終了した場合は破棄する。明示的な一時保存要件が追加された機能だけを例外とする。
- 画像認識結果は検出時点で業務処理へ渡し、結果そのものや raw image／camera frame は原則として永続化しない。オフライン更新が発生した場合は、認識結果ではなくサーバーへ送信するために必要な更新要求だけをキューへ保存する。
- Auth0のtokenは独自に二重保存せず、Auth0 Credentials Managerに管理を委譲する。Themeなどの小さな非機密設定にはShared Preferencesを使用し、重要な業務データの保存には使用しない。初期実装のlocaleは端末設定へ追従するため独自に保存しない。
- 送信キューには一意な operation ID／idempotency key、ユーザー識別子、処理種別、必要最小限の payload、schema version、作成日時、試行回数、次回試行時刻、状態を保持する。token や不要な個人情報は保存しない。
- 送信キューには操作ごとに選択された retry policy の安定した識別子も保存し、アプリ再起動後の再送でも同じ判断規則を適用する。callback や通信ライブラリ固有の設定値を直接永続化しない。
- 送信キューの payload に個人情報を含めないことを前提とし、初期実装では DB 自体の追加暗号化を必須としない。保存対象の機密区分が変わった場合は、暗号化と鍵管理を再検討する。
- Riverpod の UI State や Business flow scope 全体を永続化せず、再送に必要な更新要求だけを Repository／data 層の outbox として保存する。DB table や Drift 固有の型は上位層へ公開しない。
- 同期基盤は、operation IDごとのpending、sending、failed、cancelledと、未送信件数、最終同期日時、再試行可否を確認できる抽象interfaceを提供する。送信成功はeventとして通知した後にoutbox recordを削除し、永続状態としてsucceededを保持しない。ViewModelはこのinterfaceを介して必要な状態だけを監視する。
- 同期状態を画面へどのように表示するか、キュー追加時点で楽観的に反映するか、サーバー反映後に完了とするかは各機能の UI／業務要件で決定し、同期基盤から一律の表現を強制しない。
- 通常操作では利用者による明示的な送信を要求せず、online 状態への復帰を検知して pending 操作を自動送信する。手動送信は failed 操作の再試行など補助的な導線として扱う。
- 送信成功が確定した操作は outbox から自動削除する。送信に失敗した操作は自動削除せず、operation ID、処理種別、失敗種別、発生日時、再試行可否を状態確認 interface から識別できるようにする。
- 最大試行回数を超えた操作は自動削除せず failed として保持し、状態確認 interface から手動再送または確認後の破棄を行えるようにする。
- 通信断、timeout、サーバーの一時障害などの再試行可能なエラーと、validation、権限不足、対象データ消失など再送だけでは解決しない恒久エラーを分類する。恒久エラーは自動再送せず、利用者が判断可能なエラー種別と対処方法を上位層へ公開する。
- APIから取得した読み取りデータは、初期実装では必要な最小scopeのViewModel／Storeだけに保持し、Repositoryへcacheせず、SQLiteへ永続化しない。アプリ終了後のオフライン表示が必要になった場合に、TTL、容量、更新検知、整合性、削除条件を含むStorageを再検討する。
- 初期実装では完全な offline-first framework を導入せず、Drift 上に必要最小限の outbox と同期処理を実装する。読み取りモデル全体のローカル化、双方向同期、複雑な競合解決が必要になった場合は専用基盤を再評価する。
- Native と Web で同じ Repository interface を維持するが、永続outboxとDrift migrationの品質保証はiOS／Androidを主対象とする。WebではUI・状態遷移の確認に必要なstub／in-memory実装を使用し、SQLite WASM／worker等のWeb専用永続化基盤は初期実装に含めない。
- キューの追加と関連するローカル状態の更新は可能な範囲で同一 transaction とし、アプリ終了やクラッシュによる中途半端な状態を避ける。
- 未送信キューが残っている状態でユーザーが logout／ユーザー切替を開始した場合は、未送信件数と破棄されることを確認画面に表示し、操作の中止または未送信データを破棄して続行する選択肢を提供する。
- logout／ユーザー切替を続行する場合は、そのユーザーの未送信キューとユーザー固有 cache を削除してから Login session scope と認証情報を破棄する。未送信データを別ユーザーへ引き継がず、次回ログインまで暗黙に保持しない。
- outbox を保存する SQLite DB は iCloud Backup／Android Auto Backup の対象外とし、端末移行や再インストール後に古い更新要求を復元・再送しない。各 platform のバックアップ除外設定が有効であることを release build で確認する。
- outbox の件数／容量上限は通常利用では到達しない十分に大きな値とし、異常な増加や端末容量の圧迫を防ぐ安全弁として設定する。上限到達時に新しい操作を無言で破棄せず、追加失敗を状態確認 interface と UI から識別可能にする。
- DB の schema migration、保存期間、具体的な容量上限、暗号化を別途定義する。outbox DB は起動時または復旧導線へ入る前に SQLite の integrity check で健全性を確認し、破損を検出した場合は必須 DB の初期化失敗として fail closed にする。未送信更新を失うため自動削除／自動再作成はせず、再試行可能なエラーと未送信データを失う可能性を表示する。利用者が破棄を明示確認した場合だけ DB と WAL／SHM を backup 対象外領域内へ隔離し、新規 DB を作成する。隔離 DB は自動 replay せず、payload を telemetry へ送信しない。初期運用では隔離物を期間によって自動削除せず、アプリのuninstallまたは将来追加するsupport主導の明示削除だけを削除条件とする。保存上限やsupport回収手順を導入する場合は、未送信データの機密区分と利用者同意を再確認して別途定義する。
- OTA patch、Store release、rollback のいずれでも読み書き可能な期間を考慮し、不可逆な schema migration を安易に配信しない。

## オフライン対応

- 読み取りデータはメモリキャッシュに限定し、アプリ再起動後のオフライン表示は初期要件に含めない。
- オフライン中の更新要求は「ローカルデータ管理」で定義したoutboxへ保存し、アプリ終了後も失わない。保存形式、状態、retry policy、削除、logout、容量上限、backup除外は同節をsource of truthとし、この節で別仕様を重複定義しない。
- 通信回復、次回起動、foreground復帰を契機にキューを自動送信し、通常は利用者へ明示的な送信操作を要求しない。アプリが終了している間のbackground実行はOSの制約により保証せず、導入する場合も補助的なbest effortとする。
- platformの接続状態通知は同期再開の契機として利用できるが、実際にAPIへ到達可能であることの保証には使用しない。online／offlineとretry可否の最終判断はHTTP requestの結果、timeout、server responseに基づく。
- 再送はonlineの即時送信と同じ型付きretry policy、指数backoff、最大試行回数、error分類を使用し、server側のidempotency keyと組み合わせて二重更新を防止する。最大試行回数を超えた操作はfailedとして保持し、手動再送または確認後の破棄を可能にする。
- 楽観的更新の採否と同期状態の表示方法は機能ごとに定義する。送信キューへ保存できたこととserverで更新が確定したことを同一の成功状態として扱わない。
- オフライン中にserver側の対象データが更新された場合は、version／ETag等による不一致をserverで検出し、端末側から自動的なlast-write-winsで上書きしない。競合した操作はfailedとして保持し、最新データを取得した上で利用者が内容を再確認して再実行する。
- 永続的な読み取りcacheを将来導入する場合は、TTL、容量、locale／ユーザー分離、更新検知、schema migration、暗号化、破損時の復旧を別途定義する。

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
- 現在の最低対応バージョンはiOS 15.0とする。採用中のAuth0／Firebase SPM productが要求する最低値を下回らないよう、Xcode project、全Flavorのbuild configuration、Flutter xcconfigを一致させる。
- SPM 非対応の Flutter plugin を採用する場合のみ CocoaPods の利用を個別に検討する。
- 新規 plugin の選定時に、SPM 対応、最低 iOS バージョン、Privacy Manifest、ライセンスを確認する。

## 依存関係管理／Architecture Decision

- DependabotまたはRenovateを用いて、Pub package、GitHub Actions、Bundler、Gradle、SwiftPMの更新を継続的に検出する。利用するbotと更新頻度はCI導入時に一つへ統一する。
- dependencyのmajor updateは自動mergeせず、migration note、最低OS、SPM、Privacy Manifest、権限、ライセンス、native binary／asset、release sizeへの影響を確認する。
- Flutter、Riverpod、go_router、Drift、認証、画像認識、audio、OTA等の基盤dependencyを更新した場合は、関連するarchitecture contract test、Web build、対象native buildを実行する。
- Semgrepは`mise`でversionを固定し、Dart AST／patternで判定できる単純なarchitecture違反をrule test付きで検査する。所有scope、同じ意味のstateの二重保持、UseCase導入要否等の意味判断はSemgrepへ委ねず、architecture testとreviewで補完する。
- Riverpod本体、`flutter_riverpod`、`riverpod_annotation`、`riverpod_generator`、`riverpod_lint`等、互換versionを揃える必要があるpackage群は個別更新せず、一組としてdependency解決とcode generationを検証する。
- dynamic routing、Provider lifecycle、debugでのsecret logging、outbox、SwiftPM only、OTA後付け等、一般的なdefaultから外れる重要判断は小さなArchitecture Decision Record（ADR）へ残す。
- ADRには背景、採用案、却下案、影響、検証方法、再評価条件を記載する。`docs/concept.md`は現在の全体方針、ADRは判断理由と変更履歴を担い、内容が変わった場合は双方を同じ変更で更新する。

## 開発補助プラットフォームとプラットフォーム依存

- Web／macOS／Windowsはモバイル開発の補助環境とし、ネイティブ連携を伴わない範囲の画面確認、状態遷移、スタブによる業務フロー確認を主目的とする。
- macOS／Windowsのdesktop buildは必要な開発確認を可能にする範囲で維持するが、モバイルとの機能同等性、desktop固有UX、配布、native pluginの完全対応および継続的な性能保証は初期要件に含めない。
- プラットフォーム固有機能は共通インターフェースと実装 package に分離する。
- `dart:io` と `dart:js_interop` の実装は conditional import／export で切り替える。
- `kIsWeb` による実行時分岐だけに依存せず、Web のコンパイル対象から `dart:io` を除外する。
- Native SDK の Web 実装には、実処理を模擬するスタブまたは Fake を使用する。
- カメラ、画像認識、音声、Haptic Feedback、secure storage、background処理、永続outbox等は、Webでモバイル相当の実装を作り込まず、no-op、stub、in-memory実装のいずれかでinterfaceと画面フローを確認可能にする。
- Web専用のoffline対応、browser storage、route復元、Deep Link、SEO、PWA、push通知、詳細なbrowser互換性対応は初期要件に含めない。
- browser reload／Back等は基本的なsmoke testに留め、モバイルと同等の画面・scope復元を保証しない。
- Web build を CI で実行し、プラットフォーム固有 import の混入を検出する。

## 音声再生

- 主用途は画像認識の読み取り確定時に鳴らす短い検出音とする。画像認識SDKが低遅延のsound／vibration feedbackを提供する場合はSDK adapterからその機能を優先して使用し、アプリ側プレイヤーとの二重再生を避ける。
- SDK非依存の検出音、スタブ、および低遅延比較検証には`flutter_soloud`を使用する。app scopeで一度初期化し、短い検出音は標準のwaveform APIで事前生成して再利用する。読み取りのたびにengine、player、音源を生成・破棄しない。
- AudioSessionは`audio_session`を介してapp scopeの単一policyとして管理する。画像認識SDKと音声engineの双方が設定を上書きし得るため、全native plugin初期化後に用途、silent mode、他音声とのmix／duck、割り込み復帰方針を適用し、featureから直接再設定しない。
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

## 振動／Haptic Feedback

- 初期実装は外部pluginを追加せず、Flutter SDKの `HapticFeedback` を使用する。selection、light／medium／heavy impact、success、warning、error等の意味ベースで利用し、任意の振動時間や波形をfeatureへ直接指定させない。
- UI層に `HapticFeedbackService` 等の抽象interfaceと意味を表すenumを定義し、Flutter SDKへの依存を実装側へ閉じ込める。ViewModelはplatform APIを直接呼ばず、必要な場合は型付き`UiEffect`として触覚フィードバックの意図をViewへ通知する。
- design systemのButtonや選択UIは共通の触覚token／policyを使用し、画像認識では認識途中のframeごとではなく、重複排除後に読み取りが確定した時点でsuccess／warning／errorを通知する。
- 短時間に同じ通知が連続しないようdebounce／rate limitを設け、音声再生や画面遷移と同時に発火する場合も不要な多重呼び出しを避ける。background中や画面破棄後には実行しない。
- Haptic Feedbackは補助的な表現とし、成功、警告、エラーを振動だけで伝えず、視覚表示および必要に応じて音声と組み合わせる。端末非対応、OS設定、platform差異、呼び出し失敗によって業務処理を失敗させない。
- Webではno-op実装を使用し、Nativeと同じinterfaceを維持する。unit／widget testではfakeを注入して意味と呼び出し回数を検証し、実際の振動有無と体感はiOS／Android実機で確認する。
- 精密なduration、amplitude、反復pattern、platform間で近似した複合patternが要件化した場合に限り、SPM対応、Android権限、最低OS、Web対応、保守状況を確認して `haptic_feedback` または `vibration` の採用を再評価する。
- 画像認識、音声再生、Haptic Feedbackを同時に使用する実機シナリオで、Flutter UI isolateとiOS main threadのframe drop／freezeを計測する。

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
- Flutter SDKの`integration_test`をE2E／integration testの基礎とし、app bootstrapとnative操作を必要としない主要smoke flowはFlutter標準toolingだけでも実行可能にする。
- Patrolは`integration_test`を補完するnative E2E層として使用し、iOS／Androidの権限、認証WebView、通知、background復帰、camera／audio割り込み等のネイティブ連携を検証する。Patrol固有Bindingと起動処理を業務app構築処理から分離する。
- 開発中の AI エージェントによる探索、smoke test、画面操作、スクリーンショット、ログ確認には Marionette／Marionette MCP を使用する。
- Patrol テストの実行、監視、スクリーンショット、native tree の確認を AI エージェントから行うため、Patrol MCP も利用する。
- `marionette_mcp` と `patrol_mcp` はアプリの依存へ含めず、利用する開発者が各自の環境へ global に導入し、使用する AI ツールへ MCP server として登録する。
- Marionette MCP の実行結果だけを品質ゲートとせず、継続的に保証する重要フローは Patrol のテストとしてコード化する。
- MarionetteBinding と Patrol／integration test の Binding は同一プロセスで併用せず、アプリ構築処理を共通化した上で起動経路を分離する。
- 主要画面に加え、動的な表示項目、入力項目、ボタン等のアクション項目の全要素へ、安定した Key と Semantics.identifier を明示的に付与する。lazy listの各row内に同種の項目が反復する場合も省略しない。Key から Semantics.identifier への自動変換は前提としない。
- Semantics.identifier は表示内容や状態によって変化させず、非局在化・非機密の固定値とする。個人情報、認証情報、画像認識結果などの動的な業務データを識別子へ含めない。
- 動的な表示内容は固定の Semantics.identifier と Semantics.label／value を組み合わせて表現する。checked、selected、enabled などの標準プロパティも使用し、画面読み上げと自動テストの双方から状態を確認できるようにする。
- Semantics.liveRegion は、画像認識完了やエラーなど利用者へ通知すべき意味のある状態遷移に限定する。音声の再生位置、タイマー、カメラ解析途中の値など、頻繁に更新される情報へ無条件には適用しない。
- 共有 Widget は必要に応じて automation ID を受け取り、内部で Key と Semantics.identifier の両方へ反映できる構成とする。標準 Widget が持つロール、操作、読み上げ情報を維持し、自動操作を表示文言や座標へ過度に依存させない。
- 装飾目的だけの要素と自動操作・状態観測の対象にならない固定文言には識別子を付与しない。widget testでは、各画面の動的表示、入力、アクションの識別子が網羅され、意図しない重複がないことを検証する。
- 自動テストから検証可能にする範囲は、すべての動的表示、入力、アクションに加え、現在の画面、非同期処理の状態、エラー状態を基本とする。細かなレイアウト、装飾、内部の途中計算値まで Semantics で公開しない。
- 主要画面には画面を一意に識別できる固定の識別子を設け、画面遷移、ダイアログの表示・終了、ローディング表示の終了、要素の非表示・非活性も検証可能にする。
- 非同期処理は固定時間の待機へ依存せず、idle、loading、processing、completed、failed、cancelled などの有限な状態を Semantics.value 等から待機・検証できる構成とする。
- バリデーション、通信失敗、認証期限切れ、権限拒否などのエラーは、ローカライズされた表示文言だけに依存せず、種類を安定して判別可能にする。
- 保存、送信、ログアウト、スキャン確定などの副作用は、画面上の結果に加えて unit test／integration test で Repository や API への要求を検証する。権限ダイアログ、WebView、background 復帰、カメラ、音声割り込みなどのネイティブ連携は Patrol で検証する。
- Semantics の付与漏れはレビューだけに依存せず、共有 Widget の API 制約、Analyzer Plugin、widget test の順で可能な限り機械的に検出する。
- 入力用、アクション用、動的表示用の共有 Widget は automation ID を必須引数とし、コンパイル時に指定漏れを防ぐ。識別子は型付きの共通カタログから選択し、画面ごとの文字列リテラルや業務値を含む動的生成を避ける。反復rowでは各項目instanceへidentifierを付与し、動的な内容はlabel／valueで表現する。
- Dart の公式 Analyzer Plugin をプロジェクト内で管理し、UI 層からの未許可な生の操作 Widget の使用、automation ID の欠落、識別子への文字列補間などを検出対象とする。例外を認める場合は ignore と理由をコード上へ明記する。
- `riverpod_lint`を新しい公式Analyzer Plugin形式で導入し、family parameter、scoped providerのdependencies、providerの誤用を`flutter analyze`とIDEで検出する。Riverpod本体、annotation、generator、lintの互換versionを一組として更新する。
- Analyzer だけでは判断できない識別子の重複、実際の Semantics tree への反映、重要な状態の存在は widget test で検証し、`flutter analyze` とテストを pre-push／CI の品質ゲートに含める。
- `mise run architecture:validate`を依存グラフ、repository構造、生成規約、Semgrep rule test／production Dart scanの統合入口とし、機械判定できる層越境とstate graphの複製入口をpre-push／CI相当の品質ゲートに含める。`architecture:semgrep`は調査用の部分実行入口として維持する。
- Review Skill には、新規画面の画面識別子、主要操作、重要な表示値、非同期状態、エラー状態の網羅と、lint 抑制理由の妥当性を確認するチェックリストを持たせる。Review Skill は機械検査を補完するものとし、唯一の品質ゲートにはしない。
- Web build と主要画面の smoke test
- オフライン、復帰、認証期限切れ、強制更新、OTA patch 適用のシナリオテスト
- Flutter DevTools と実機プロファイルによるフレーム落ち、メモリ、起動時間の継続計測
- 性能検証はiOS／Androidごとに、対象端末区分、build mode、測定条件、合否への利用可否を定義する。Simulator／emulatorおよびdebug modeの結果は診断証拠として扱い、実機profile／releaseの合否基準を代替しない。
- 性能計測の成果物にはplatform、端末区分とID、OS version、build mode、flavor、revision、mock service、schema version、期待／取得sample数を記録する。実行processの成功終了と完全な成果物の検証をともに満たした場合だけ計測成功とし、部分成果物や必要metricが0件のsampleは失敗または判定不能として明示する。
- FrameTiming等のruntime metricは、測定window、callbackのdrain、idle／control条件を含めて妥当性を確認する。harnessの描画負荷やemulator固有負荷が支配的な場合は、HTTP処理等の対象処理へjankやblockを帰属させない。
- HTTP profile計測は独立したworkspace appを常設せず、business appの`measurement_main.dart`を専用composition rootとして必要時だけbuildする。`ENABLE_HTTP_MEASUREMENT`をcompile-time defineで明示し、通常entrypointからmeasurement sourceへ到達させない。通常release buildでは到達不能なDart codeとしてtree shaking対象にする。

## 非目標

- 本番用画像認識 SDK の性能・精度評価
- すべての画面・業務機能の実装
- 計測根拠のない全面的な isolate 化
- Native／asset 変更を含む OTA patch
- Deep Link／Universal Link／App Link による業務画面への直接遷移
- クライアント側で完結する詳細な業務認可モデル
- Datadog SDK／RUM／分散traceの導入
