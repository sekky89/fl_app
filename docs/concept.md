# 業務アプリ向けアーキテクチャ検証 PoC

## 目的

中〜大規模の Flutter 業務アプリを想定し、保守性、テスト容易性、オフライン動作、パフォーマンス、ネイティブ SDK 連携を検証する。

本アプリは、実案件へ転用可能なアーキテクチャと開発手法の検証を目的とする。本番で利用予定の画像認識 SDK は組み込まず、同一インターフェースを実装するスタブへ置き換える。

## 設計・実装原則

- YAGNIを基本とし、現在の要件、既知の変更可能性、またはPoCで明示的に検証する仮説に必要なものだけを実装する。将来必要になるかもしれないという理由だけで、層、interface、provider、package、設定項目、汎用frameworkを追加しない。
- KISSを優先し、Flutter／Dartの標準機能、採用済みlibraryの標準的な利用方法、単純なcompositionで解決できる場合は、独自framework、過度なwrapper、暗黙的なmagic、複数の実行経路を作らない。
- 自動生成コードを除く手書きのproduction code量を、可読性、正しさ、test容易性を損なわない範囲で最小化する。重複排除は行数だけで判断せず、同じ責務と変更理由が反復した時点で共通化する。生成コードは量の評価から除外するが、依存、build時間、binary size、公開API、保守性は評価対象とする。
- SOLIDは保守可能な責任分離と依存方向を作るために適用し、class、interface、層を増やす目的には使用しない。単一責任は変更理由と所有者、Open／Closedは確認された拡張点、Liskov SubstitutionとInterface Segregationは実際の代替実装と利用者、Dependency Inversionは外部I/Oまたはtestで差し替える必要がある境界を基準に判断する。
- 4原則が競合する場合は、現在の要件を満たす最小で明示的な設計を選ぶ。抽象化は、複数実装、外部I/O境界、独立したlifecycle、再利用、反復する変更軸のいずれかが確認できる場合に導入し、推測だけで先行させない。
- code reviewでは、新しいdependency、層、抽象化、共有化、code generationに対し、解決する現在の問題、より単純な代替案、増える手書きコードと運用経路、削除または再評価条件を確認する。

## 対象プラットフォーム

- iOS／Androidを本番アプリの主対象とし、機能、UI／UX、アクセシビリティ、性能、ネイティブ連携、配布および品質保証は両モバイルプラットフォームを基準に設計・実装・検証する。
- Webは開発補助プラットフォームとする。ネイティブ連携を伴わないUI、状態遷移、Dartロジック、ポータビリティおよびスタブ実装を容易に確認するために利用する。macOS／Windows／Linux向けアプリは対象に含めない。
- 開発補助プラットフォームはモバイルとの完全な機能同等性や専用UXを目標とせず、動作確認に必要な最低限を超える固有実装・性能最適化・配布対応を行わない。
- カメラ、画像認識、音声、Haptic Feedback、secure storage、background処理等のネイティブ固有機能と最終的な品質保証は、iOS／Android実機のintegration testおよびprofile計測で行う。

## 開発ホストOS

- macOSを主要な開発環境とするが、Linuxも正式な開発環境として扱い、Flutter／Dart実装、コード生成、format、analyze、unit／widget test、Web実行、Android開発を支障なく行える状態を維持する。Windowsも将来の開発環境追加を想定し、特定OSへ不要に固定した構成を採用しない。
- iOSのbuild、署名、Simulator／実機test、App StoreへのuploadはXcodeを必要とするためmacOSで実行する。Linux／Windowsの開発者はiOS以外の共通実装とtestをローカルで完結でき、iOS固有部分はmacOSのCIまたは開発環境で検証できる責任分界とする。
- 開発者向け操作はOSにかかわらず`mise` taskを共通の入口とし、同じtask名、引数、flavor指定で実行できるようにする。OS固有処理が必要な場合はtask内部で吸収し、利用者へ異なる手順を要求しない。
- `sh`、`bash`、`open`、`osascript`、`sed`等の特定OS／shell固有コマンドへ共通taskを依存させない。複数OSで必要な非自明な処理はDart製toolingを優先し、OS固有実装が避けられない場合だけ小さなadapterへ分離する。
- source codeと設定ではOS固有の絶対path、path separator、shell展開、command quotingへ依存せず、Dart／Flutterのpath APIとリポジトリ相対pathを使用する。ファイル名の大文字／小文字、改行コード、実行権限の差もCIで問題化しない構成とする。
- Flutter、Dart、Java、Ruby、lefthook、fnox等の必要toolとversionは`mise`を中心に再現可能にする。Gitで履歴と差分を管理する。ホストOSごとに導入方法や未対応toolが異なる場合も、代替手段と制約を開発手順へ明記する。
- format、analyze、unit／widget test、コード生成差分、主要なtooling taskは少なくともmacOSとLinuxで継続的に検証する。Windowsを正式導入する時点で同じquality gateをWindows CIへ追加する。
- native SDKやpluginを選定・更新する際は、対象アプリplatformだけでなく開発ホストOS上でのdependency解決、コード生成、testへの影響も確認し、iOS SDKが利用できないLinux／Windowsではstubによって共通開発を阻害しないようにする。

## Flavor／環境管理

- Flutter の flavor を利用し、最低限 `dev`、`stg`、`prod` を提供する。
- 環境は将来の追加・削除を前提とし、環境名をアプリコードや CI/CD の条件分岐へ散在させない。環境定義と Store 配布先の対応を一元管理する。
- iOS は Scheme／Build Configuration、Android は product flavor を環境定義と対応させる。
- HTTPS の認証callbackを使う iOS ビルドでは、選択した `fnox` profile の `AUTH0_DOMAIN` を Runner の Associated Domains entitlement に反映する。Apple Team と Auth0 側のアプリ設定も一致させる。
- 開発版iOSの署名Team IDは`dev`の`fnox` profileの`APPLE_TEAM_ID`からXcodeへ渡し、ビルド前に検証する。
- 各環境で、bundle identifier／application ID、表示名、アイコン、API endpoint、認証設定、認証callback URL、ログ・監視設定を分離できる構成とする。
- 同一端末へ複数環境をインストールできるよう、少なくとも非本番環境と本番環境の application ID を分ける。
- アプリ識別子はAndroid／iOSともに`com.h4cca.camel`を本番、`.dev`を開発、`.stg`をステージングへ割り当てる。`com.h4cca.camel.local`はローカル開発用として予約し、現段階では`local` flavorを追加しない。表示名は本番を`Camel`、開発を`Camel Dev`、ステージングを`Camel Staging`とする。
- ビルド時に対象 flavor を必須指定し、指定漏れによって誤った環境へ接続しないようにする。
- `prod` の値を暗黙のデフォルトとして扱わず、環境と配布先の組み合わせをビルド前に検証する。

## 環境依存値／シークレット管理

- 開発ツール、Flutter、Rubyなどのバージョンと共通タスクの入口を `mise` で管理する。
- 環境依存値とシークレットは `mise` と `fnox` を組み合わせて管理し、`dev`、`stg`、`prod` に対応する profile／設定を明示する。
- シークレットの実体、平文の `.env`、署名鍵、Store API key、サービスアカウント鍵をリポジトリへコミットしない。
- ローカル開発と GitHub Actions の双方で、同じ名前と解決規則を用いて必要な値を実行時またはビルド時に注入する。
- ネイティブアプリの flavor 名は Flutter の `appFlavor` で取得し、Android product flavor／iOS Scheme はネイティブのビルド構成とアイコンの選択に使う。アプリ識別子、表示名、API／認証設定は、`mise` task が選択した `fnox` profile の環境変数で管理する。ビルド入口は profile と必須値を検証し、Dart 側の設定値を `envied` でコード生成して難読化する。生成値の再利用による profile 混在を防ぎ、生成ソースをリポジトリへコミットしない。設定取得だけの MethodChannel や中間 `.env` ファイルを設けない。
- 値の必須チェックをビルド開始前に行い、不足、空文字、対象環境との不一致がある場合はfail-fastする。
- debug実行ではAPI通信やSDK挙動の確認を優先し、Talkerのconsole／in-memory historyへ認証header、token、request／response payload等のシークレットが出ることを許容する。debug logは機密な開発データとして扱い、共有、export、問い合わせ添付、外部サービスへの送信を行わない。
- CIのdebug testはstub／fixtureと非機密のtest dataを使用し、実際のtokenや機密payloadをTalkerへ流すcredential付きシナリオを通常のCIで実行しない。CI出力、test成果物、profile／release log、Crashlytics等の外部telemetry、ビルド成果物へシークレットを出力しない。必要な一時ファイルはジョブ終了時に破棄する。
- `envied` の難読化は配布物からの単純な文字列抽出を妨げるが、復元用の情報もアプリに含まれる。モバイルアプリへ埋め込まれた値は利用者が解析できるため、クライアントシークレットとして扱わない。秘匿が必要な資格情報や認可判断はバックエンド側へ保持する。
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
- API通信で日時をUTC、offset付き日時、timezone ID付き日時のどれとして送受信するかはAPI仕様と併せて別途決定する。変換とserializationはAPI client／infrastructure層へ閉じ込め、ViewModelやViewへwire formatを公開しない。
- API仕様確定まではtimezone情報を失う変換を避け、fixtureとcontract testに日跨ぎ、月末、年末年始、UTC offsetの正負、夏時間の切替、実行中の端末timezone変更を含める。
- 現在時刻は`DateTime.now()`を各所から直接呼ばず、差し替え可能なclockをApp scopeから供給し、期限、retry、表示のtestを決定的にする。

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
│   ├── app/
│   │   ├── app.dart
│   │   ├── bootstrap.dart
│   │   ├── config/
│   │   │   ├── app_config.dart
│   │   │   └── platform_app_config_loader.dart
│   │   ├── composition/
│   │   │   └── <responsibility>/
│   │   └── locale/
│   ├── routing/
│   ├── ui/
│   │   ├── core/
│   │   │   ├── screen/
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
│   │       │   └── sample_flow_store.dart
│   │       ├── screens/
│   │       │   └── sample/
│   │       │       ├── sample_screen.dart
│   │       │       ├── sample_screen_controller.dart
│   │       │       └── widgets/
│   │       └── widgets/
│   ├── domain/
│   │   └── <business_or_contract_domain>/
│   │       ├── models.dart
│   │       └── repository.dart
│   └── infrastructure/
│       └── <external_adapter_or_domain>/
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
├── backend/                  # Cloudflare Worker／D1
├── tools/
│   ├── checks/
│   ├── dart/
│   └── openapi/
├── pubspec.yaml
├── mise.toml
└── fnox.toml
```

- `app`: アプリ全体のRouter、Theme、認証前・認証後の共有Store、root provider overrideなどcomposition rootを配置する。`app/bootstrap.dart`はFlutter binding、SDK初期化、root `ProviderScope`の構築を担当し、`main.dart`はこれを呼ぶ薄い入口とする。`app/composition/<responsibility>`にはRepository実装、SDK等のstatelessな結線providerだけを責務単位で置き、featureのmutable stateや外部SDKの具象adapterは置かない。業務機能は置かない。
- 独立した`usecase`層は設けない。認証前・認証後の共有actionはそれぞれを所有するApp／Session Store、複数画面にまたがる業務actionはFlow Storeが実行する。画面固有の表示・入力状態と操作はScreen ViewModel／Storeが所有する。専用画面のViewModelは自featureのFlow Storeへ直接依存でき、ViewModelごと再利用する共通画面は画面向けの型付き契約を介してFlow Storeを利用する。詳細はADR 0084に従う。
- `app/config`: flavorから解決した環境設定とアプリ設定の型、およびbuild値を読み込むplatform loaderを配置する。独立したトップレベルの`config`／`bootstrap`層は設けない。
- `routing`: route定義、redirect、ShellRoute、providerをwatchするlifecycle hostと終了処理を配置する。
- `ui`: Flutter公式の構成に合わせ、feature単位でView、ViewModel、UI Stateを近接させる。
- `ui/core`: 同一アプリの複数featureで使用するWidgetとThemeを配置する。別アプリでも再利用する要素は `design_system`へ昇格する。
- `domain`: 業務領域または上位層が利用する技術契約の単位に、業務モデル、pureなpolicy、抽象Repository／Serviceを配置する。Flutter、Riverpod、infrastructure実装、Storeへ依存させない。
- `infrastructure`: data source、外部SDK adapterまたは業務領域単位のディレクトリに、statelessなRepository実装、Service、Storage、API DTOを配置する。Repositoryは上位層とdata accessの境界、Service／adapterは外部システムとの接続、Storageは永続状態の所有を担当する。`repositories`／`services`／`models`だけで全領域を横断する巨大な分類ディレクトリにはしない。
- `packages`: アプリから独立してテスト・再利用できる境界を置く。packageの公開APIは `lib/<package_name>.dart` など明示したexportに限定する。
- `tools`: コード生成、検証、CI補助など、アプリ本体へ含めない開発toolを集約する。汎用checkは`tools/checks`のBun／TypeScript projectで所有し、tsgoで型検査、Biomeでlint／formatする。Flutter／Dart toolchainに密接なlauncherは`tools/dart`、OpenAPI生成設定は`tools/openapi`に置き、rootに`tool`／`tooling`を併設しない。
- repository rootの`pubspec.yaml`はbusiness appとworkspace定義を兼ねる。単一アプリを`apps/`へ一段深く置くためだけのwrapper packageは作らない。
- UIはfeature単位、infrastructure／domainは共有される型・責務単位とするハイブリッド構成を採用する。
- 大規模化して独立した所有・テスト・再利用境界が必要になった業務領域だけをworkspace packageへ昇格する。
- feature間連携は共有するStore、Repository契約またはapp層のオーケストレーションを介し、UI feature同士の相互importと循環依存を禁止する。共有状態の参照依存は短い寿命の所有者から長い寿命の所有者への一方向とし、App／Session StoreからFlow／Screen Storeへ依存させない。Repository契約は`domain`、実装は`infrastructure`に置き、Storeからinfrastructure実装へ依存させない。
- `lib`内のtop-level layer間importは、architecture validatorが所有する許可依存グラフを正本として検査する。禁止edgeの個別列挙ではなく、同一layerまたは明示的に許可したtargetだけを受け入れ、新しいlayerまたはedgeは責務と失敗形態を確認してgraphとrule testを同時に更新する。
- `utils`、`helpers`、`common`のような所有者不明の大規模ディレクトリを作らず、責務と利用範囲が分かる場所へ配置する。

## アーキテクチャ

依存方向、state所有、Riverpod providerの分類、scan actionの具体的な流れは
[`state_ownership_dependency_graph.md`](state_ownership_dependency_graph.md)にも図示する。

- MVVM を採用する。
  - View: UI の描画とユーザーイベントの通知
- ViewModel: 画面固有のUI State、表示・入力操作、非同期処理の状態管理
- Store: 所有する寿命に応じた共有stateとactionの管理。認証前／認証後は`app`、業務flowは`ui/<feature>/flow`に置く
- Repository: Store と data access の stateless な境界
  - Service: API、ネイティブ SDK など外部システムとの接続
  - Storage: DB等の永続状態とtransactionの所有
- 独立したUseCase層は置かない。Flow Storeがその業務のactionとRepository呼び出しを所有し、認証・sessionのactionは対応するApp／Session Storeが所有する
- 画面固有のmutable stateや一度限りの効果があるScreenには、それらをまとめて所有するprimary ViewModelを一つ置く。Flow Storeの状態と操作をそのまま転送するだけのViewModelは作らない。再利用する局所componentにも一律にViewModelを作らない。
- Repositoryは上位層へabstract interfaceを公開し、実装class、Storage、API client、SDK固有型を隠蔽する。Repository自体はruntime state、cache、購読中snapshotを持たず、各操作をService／Storageへ委譲して値またはstreamを返すstatelessな境界とする。View／ViewModel／StoreからService／Storageを直接更新しない。
- infrastructure層のRepository実装は、生成API client／DTOやStorage rowをdomainのRepository契約modelへ変換するadapterとする。生成型をRepository interface、Store、ViewModelへ公開せず、domainからinfrastructure実装または生成packageへ依存させない。
- メモリ上の業務状態とstale read dataは、要件を満たす最小寿命のScreen／Business flow／Session ViewModelまたは明示的なStoreを唯一のsource of truthとする。永続状態のsource of truthはStorage／DBとし、Repositoryへ所有させない。
- 同じ業務上の事実を表すmutableなsource of truthを複数箇所へ複製しない。表示用のfilter、sort、集計等は正本から導出し、独立したmutable fieldとして同期しない。未保存入力、楽観更新差分、処理開始時snapshot等は、正本とは意味と寿命が異なることを型と所有scopeで明示する。性能目的でprojectionをmemoizeする場合も、正本のrevisionに追従して無効化できる派生cacheとする。
- 同じ寿命・業務責務のmutable stateは一つのStore／ViewModelへ集める。画面固有のNavigation IntentやDialog効果だけを別の画面状態ownerへ分散しない。Flow Storeの読み取り専用projectionは`ref.watch`で導出し、Screen ViewModelのmutable stateへコピーして同期しない。
- Screen ViewModel／Storeは画面固有の表示制御、draft、UI効果を担当し、業務stateのactionはFlow Storeへ委譲する。業務専用のViewModelは自featureのFlow Storeの公開stateとactionへ直接依存することを基本とし、画面ごとのinterfaceや委譲adapterを必須としない。複数FlowでView／ViewModelを一組として再利用する共通画面では、共通画面側が所有する最小限の型付きscreen-facing契約へ依存し、各Flowが実装を提供する。直接interfaceを満たせる場合は不要なadapterを置かず、変換が必要な箇所だけstatelessなadapterを設ける。全画面共通の万能interfaceや不要な再公開providerは作らない。ViewModelはStoreの正本を複製せず、Storeの状態とdraftから表示を導出する。画面固有のmutable stateやUI効果がない場合は転送だけのViewModelを作らず、専用Viewは自featureのFlowのprojectionとaction、共通Viewは画面向け契約を利用できる。Screen ViewModelからbusiness Repositoryを直接read／watchしない。Flow StoreはdomainのRepository契約を利用し、読み取りsnapshot、更新中状態、再試行を所有する。詳細は[ADR 0084](adr/0084-screen-flow-dependency-and-reuse.md)に従う。
- 入荷・入庫・出庫・仕分ラベル作成・仕分・出荷・在庫管理・伝票取り込みは、それぞれ独立したfeatureのFlow State／StoreとRepository契約を持つ。各段階を明示的な画面として構成し、業務専用のView／ViewModelを基本とするが、表示・入力・操作の責務が一致する取引先・事業所・商品選択等はViewModelごとの共通画面として再利用できる。共通画面はアプリ側のUI共有領域で所有し、design_systemへ業務概念を持ち込まない。見た目の類似だけで万能Hub／Work画面や共通Flow Storeへまとめない。Design System primitive、通信基盤、同じ責務のstateless DTO変換・取得処理は下層で共有できる。各Storeは自分の業務契約だけに依存し、別flowの状態や操作を公開しない。業務の独立性はADR 0081、専用画面の直接依存と共通画面の契約はADR 0084に従う。
- App／Session Storeはそれぞれの寿命で必要な認証・session actionを所有する。Storeから利用するRepository実装の選択と結線だけをcomposition providerが担当する。Storeを置くためだけに不要な中間層や委譲classを作らない。
- Serviceは原則として外部data sourceを包むstatelessな接続境界とする。camera、画像認識、audio等で状態を持つnative sessionが不可避な場合は、session IDと所有scopeを持つresource／controllerとしてService本体から分離し、生成、停止、disposeの所有者を明示する。
- データ更新は、専用画面では `View → Screen ViewModel／Store → 専用Flow Store → Repository → Service／Storage`、共通画面ではViewModelとFlow Storeの間に画面向けの型付き契約を置く。画面固有のmutable stateやUI効果がない場合は転送だけのViewModelを省略できる。認証・session actionは対応するApp／Session StoreからRepositoryを利用する。結果は各所有者のstateへ反映し、Viewは表示用の導出状態を観測する。共有状態の参照依存は短い寿命から長い寿命への一方向とし、App／Session StoreからFlow／Screen Storeへ依存させない。ViewからRepository／Service／Storageへの直接アクセス、ServiceからStore／ViewModel／UIへの直接通知を行わない。
- Riverpod と `riverpod_generator` を利用する。production codeのprovider宣言はすべて`@riverpod`／`@Riverpod`から生成し、`Provider(...)`、`NotifierProvider(...)`等を手書きしない。
- Riverpodの利用を、外部依存・基盤objectを組み立てるDependency providerと、mutableな業務・画面stateを所有するViewModel／明示的なStore providerに区別する。Dependency providerはDIと必要な資源寿命を担当し、業務stateのsource of truthとみなさない。RouterやHTTP接続の内部状態は業務stateと区別する。業務dataを返す`FutureProvider`／`StreamProvider`をRepositoryやViewModelの代替として増やさない。基盤providerの分割はADR 0085に従う。
- ViewModel はgeneratorが生成する`_$ViewModel`を継承した`Notifier`／`AsyncNotifier`を基本とし、画面の状態を`freezed`で生成した不変なStateとして公開する。ViewModel／Controllerのproviderや公開Stateを手書きする例外は設けない。
- Flutter公式Architecture GuideのCommand patternは別のCommand classを必須とせず、ViewModelの型付きmethod、実行中／成功／失敗を表すimmutable state、必要に応じた`UiEffect`の組み合わせで実現する。Viewはmethodを呼ぶだけとし、非同期処理や重複実行制御をViewへ持たせない。
- 永続化すべき状態や業務状態を Widget 内へ保持しない。
- ディレクトリ構成はFlutter公式の例を基礎とし、`ui`をfeature単位、`infrastructure`／`domain`を責務・型単位で整理するハイブリッド構成とする。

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
- Form Stateは少なくとも各項目の型付きvalue／error code／dirty、form全体の`isDirty`／`isValid`、submission stateを保持する。`TextEditingController`、`FocusNode`、`ScrollController`等のFlutter objectはScreenローカルで管理し、ViewModelへ保持させない。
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
- 入力途中データはScreen／Business flow scopeの既存方針どおり永続化せず、破棄を選択した場合またはscope終了時に消去する。アプリ終了やOSによるprocess終了後の復元は行わない。
- unit testではfield単位、cross-field、dirty、submissionの状態遷移を検証し、widget testでは入力中error、二重送信抑止、最初のerrorへのscroll／focus、dirty離脱Dialogを検証する。

## 共有Widgetの扱い

Widgetは最初から共通化せず、最も狭い利用範囲で所有する。配置先は次の順序で判断する。

1. 1画面だけで使用する場合はScreenと同じfeatureの `ui/<feature>/widgets` に置く。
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
- `design_system` は任意個数のアクションを持つ `AppDialog` と、その上に構成する `ConfirmDialog`／`NotificationDialog`、`LoadingIndicator`、`BlockingOverlay`、`showBottomSheet`、`showSnackbar` 等の見た目と基本操作を提供し、Riverpod、Repository、通信エラー分類、画面遷移へ依存しない。
- アプリで使用する確認・通知Dialogは対象platformによらずCupertino alertの視覚・操作様式へ統一し、`design_system`の`showConfirmDialog`／`showNotificationDialog`を共通入口とする。各アクションの文言・文字スタイル・操作は `AppDialogAction` で指定する。Material component catalogに置く標準Widgetの参照見本は、プロダクト用Dialogの実装方針には含めない。
- `ui/core` はdesign systemのprimitiveを組み合わせ、AppBar、SafeArea、キーボードdismiss、Screen loading、Semantics等の画面共通動作を担う `AppScreenFrame` を提供する。Screen loadingは本文を先にbuildしてマウントしたまま、その上に操作を遮るoverlayを表示し、データ到着後に同じ本文を更新する。Frameは`child`、任意のLoading表示と`onRefresh` callbackを受け取り、取得・送信失敗を解釈して本文を差し替えない。`onRefresh`指定時だけ本文の主となる縦ScrollViewでPull-to-refreshを有効にし、返されたFutureの完了まで局所indicatorを表示する。Screenは空表示も含めて縦ScrollViewを構成し、Frameは短い本文でも操作できる既定physicsを提供する。明示的なphysics指定はScreen側を優先する。再取得の業務処理・状態はViewModel／Store、失敗表示と再試行のcompositionはScreenが所有する。
- feature固有のDialog／BottomSheet／Snackbarは、ViewModelが文言や `BuildContext` ではなく表示の意味を表す型付きの `UiEffect` を一度限りの副作用として公開し、Screen scopeのViewが`ref.listen`または既存のUiEffect listenerで受け取って文言を解決し表示する。選択結果はViewModelへ返す。ViewModelやRepositoryから`showDialog`等を直接呼び出さない。
- Loadingはcomponent、screen、global blockingに分ける。すべてのHTTP通信をglobal loadingへ自動連動させず、ボタンや一覧の局所処理、画面全体の処理、起動／Session loading／強制更新等のアプリ全体処理をそれぞれ適切な階層で表示する。
- アプリ横断通知は実際の通知発行元と操作要件が成立したときに導入する。現時点の起動失敗、認証期限切れ、業務エラーはそれぞれの所有画面とStoreで扱う。
- 通信層とRepositoryは例外を共通のエラー型へ変換して上位層へ返し、UIを直接操作しない。画面の取得／送信失敗、validation、業務エラーは原則としてfeature側で扱い、認証期限切れやサービス全体停止等だけをglobal通知へ昇格する。
- 共通FrameとOverlayには安定したSemantics.identifierを付与し、表示、操作、重複抑止、優先度、route遷移中／background復帰時の挙動をwidget testおよびPatrolで検証する。

## Providerのスコープ設計

### 基本方針

- 業務を横断して共有する状態とactionの所有境界の正式名称は`Session`とし、`Session scope`／`Session Store`を用いる。実装上も`SessionStore`等へ命名を揃える。認証は開始・終了条件として扱い、責務は業務共通と説明する。旧名からの移行対象と既存API契約の扱いは[ADR 0083](adr/0083-session-scope-naming.md)に従う。
- アプリ起動時にroot `ProviderScope`を1つ構築し、App scopeとしてアプリ終了まで維持する。
- 共有業務stateのownerは認証前のApp Store、業務共通の状態・actionとsession snapshotを扱うSession Store、各Business flowのFlow Storeを基本単位とする。同じ単位の業務状態を別Storeへ分割しない。platform localeやWidget／native resourceのlifecycle状態は業務stateと混同せず、それぞれの通知元と寿命に従う。
- `ProviderContainer`を直接作るのは、unit test、Dart-only entrypoint、UIツリーから独立した処理など、状態コンテナを分離する明確な理由がある場合に限定する。
- App、Session、Business flow、Screenというscope名は業務上の論理的な寿命を表し、それぞれにmutable stateを保持するnested `ProviderScope`／`ProviderContainer`を必ず作ることを意味しない。
- SessionとBusiness flowはそれぞれ同時に1つだけ存在する。短命stateは生成auto-dispose providerを基本とし、route subtreeのhostが必要な期間watchする。寿命を表すだけのUUIDやID keyed familyは作らない。同一screenも原則1つとし、共通のScreen ownerを分離する必要がある場合は安定した画面種別をkeyにする。
- nested `ProviderScope`は、現在のcontext ID、flavor／stub／事前初期化済み実装の注入など、明確なsubtree差が必要な場合に限定する。mutableなViewModel／業務state一式をoverrideして寿命管理する用途には使用しない。
- familyのkeyは型付きのimmutable valueとし、安定した`==`／`hashCode`を持たせる。業務model全体や可変collectionをkeyへ使用しない。
- provider定義は巨大な共通ファイルへ集約せず、状態または依存を所有するfeature／packageの近くに置く。
- mutableな業務・画面stateを所有できるproviderは、責務と寿命を明示したViewModelまたはScreen／Business flow／Session Storeと、Flowが所有する独立した短期Storeに限定する。基盤objectの内部状態や資源は業務stateと区別し、依存注入providerとstate owner providerを命名・配置・reviewで混同しない。
- `app/composition/<responsibility>`には、環境設定、事前初期化済みSDK、Repository実装の結線など、composition rootとして必要なDependency providerだけを責務単位で置く。mutable state owner、Widget、外部SDKの具象adapterを置かず、巨大な単一providerディレクトリへ戻さない。
- Screen state ownerは`ui/<feature>/screens/<screen>`、複数画面をまたぐFlow Storeは`ui/<feature>/flow`へ配置する。認証前／認証後の共有Storeは`app/<responsibility>`へ置き、App全体のUI表現だけを`ui/core`へ置ける。Repository実装、外部SDK等の実装選択を行うproviderは`app/composition/<responsibility>`へ置き、独立package自身がruntime instanceを所有する場合だけそのpackageへ配置する。所有寿命を隠す汎用`view_models`ディレクトリへstate ownerを置かない。

### Flow配下の短期Store

- Flowより短い独立した業務上の寿命を持つ状態は、`ui/<feature>/flow`配下の別Store／生成providerへ分離できる。同じ寿命・同じ業務責務のstateは一つに集約する。利用画面数によらずFlow Storeが子の開始・保持・中断・終了を制御し、ViewModelはFlowのactionへ委譲する。
- 共有状態の参照依存と、子のライフサイクルの所有・制御を区別する。Flowは子を操作できるが、子から具体的な親Flowへ参照し返さず、必要な入力と結果で連携する。FlowからScreen ViewModelへの依存は禁止したままとする。
- 子の論理的な開始・終了条件、listenerを保持する所有者、通信・購読・資源の解放を明示する。画面を残して処理だけを終了でき、Flow終了・logout・認証期限切れでも子を終了する。旧結果の反映やinvalidateによる意図しない再生成を防ぐ。詳細は[ADR 0086](adr/0086-flow-owned-short-lived-stores.md)に従う。

### 基盤providerの分割とDI

- 同じ寿命・同じ業務責務の可変stateは一つのStoreへ集約する。一方、基盤Dependency providerは独立した所有・提供の必要性を持つ単位で定義する。Scopeは保持期間、providerは提供・所有の単位であり、一対一ではない。App／Session／Flowに複数のDependency providerが存在してよい。
- 基盤providerの新設には、(1)責務が一つに定まり業務stateの正本を持たない、(2)実際のinstance共有・環境差し替え・非同期初期化・独立した取消や解放等の必要性がある、(3)生成・保持・再生成・解放条件と所有者を明示できる、(4)既存ownerで満たせない理由があり接続・設定・購読等の所有責任が重複しない、の全条件を要求する。将来の再利用の可能性やclassの数だけを理由に分割しない。
- 独立した契約を持たない補助objectはowner内部で構築する。転送・再公開・単なるプロパティ取り出しだけのproviderを追加しない。画面向けの必要な契約、実際に差し替える依存、観測範囲を限定する導出はそれぞれの必要性で判断する。Dio・interceptor・生成clientが一つの接続単位ならまとめて所有でき、独立した`dioProvider`を必須としない。
- Repositoryはstatelessとし、composition providerがService／API client／接続factory等を注入する。Repositoryへ`Ref`やprovider自体を渡さず、domain契約へDio／生成client型を公開しない。Session／Flow Storeは結線済みのRepository契約を利用し、DioやRepository実装を自ら生成しない。
- 基盤instanceがSession情報に依存することと、その寿命がSessionと一致することは別とする。設定反映とinstance再生成の条件を分け、接続の解放と各Session／Flowのrequest取消を区別する。App寿命のGoRouterがSessionのsnapshotからrouting configを更新する場合も、Sessionの業務stateの正本を複製しない。詳細と現実装の経路は[ADR 0085](adr/0085-infrastructure-provider-ownership.md)に従う。

### 寿命

- providerの論理的な寿命を、App scope、Session scope、Business flow（Tree）scope、Screen scopeの4段階に分ける。
- App scopeには、環境設定、Router、認証Repository、HTTP client、DB、監視、SDK基盤など、未ログイン時を含めアプリ全体で共有する依存を置く。
- 画面を離れてもアプリプロセスの終了まで保持したいFilter条件などは、所有者とキーを明示したApp scopeの状態として保持できる。ただし、ユーザー固有の条件はSession scopeを優先し、App scopeへ置く場合もlogout／ユーザー切替時の初期化またはユーザーごとの分離を必須とする。
- Filter条件は一律にApp scopeへ集約せず、Screen内だけならScreen scope、同一業務内ならBusiness flow scope、再ログインまで共有するならSession scope、未ログイン状態を含めアプリ全体で共有する場合だけApp scopeとする。
- App scopeはメモリ上でアプリプロセス中に維持される寿命を表す。App scopeのFilter条件はShared PreferencesやDBへ永続化せず、プロセス終了・アプリ再起動時に初期値へ戻す。
- Session scopeは単一のSession Storeとしてcurrent user、権限、メニュー、ユーザー依存のメモリstate等を保持する。認証前のApp Storeとは別の所有者とし、App Storeの認証状態への依存が変わった時点で前sessionのstateを無効化する。App Storeは維持して未認証へ戻し、終了処理中の再認証を抑止する。旧Storeの非同期結果は破棄後に反映しない。
- Business flow scopeはメニューから業務へ入って業務Shellを離れるまでの単一の寿命とし、配下の小画面間に共有する入力途中データ、選択、スキャン結果、処理状態がある場合だけauto-dispose providerを作る。stateのない寿命を表すmarker providerは作らない。flow hostがstateをwatchし、通常のflow exit、logout／認証期限切れでhostを外して破棄する。route外所有のstateだけは終了確定後に明示的にinvalidateする。
- Screen scopeは画面ごとのauto-dispose providerで、フォーム表示状態、ページ内検索条件、スクロール位置、選択状態等を保持する。同じScreen ownerを複数の画面種別で共有する場合だけ安定した型付き画面種別のfamilyを使用する。screenをpopして最後のlistenerが外れた時にdisposeする。再進入にUUIDは必要なく、前回のownerの破棄で状態を分離する。
- Business flowのTree scopeとScreen scopeは対応するroute subtree／screenの寿命に結び付けるが、Navigatorがproviderを自動生成・破棄するとはみなさない。route hostのwatchとauto-dispose、必要な明示的終了処理によって関係を示す。
- 子画面をpushしている間は親のScreen scopeとBusiness flowのTree scopeを維持する。子画面をpopした場合は子のScreen scopeだけを破棄し、最初のMenuへ戻った場合は業務配下のすべてのScreen scopeとTree scopeを破棄する。
- `@riverpod`／code generationのauto-disposeをBusiness flow／Screenの短命な状態の既定とする。Business flow host等、必要な期間だけwatchを維持する所有者を明示し、偶発的なWidgetのwatch状態だけに業務stateの寿命を依存させない。
- 引数を受け取るproviderは、引数の組み合わせごとに状態が生成されるため、原則auto-disposeとする。引数には安定した `==`／`hashCode` を持つimmutableな値を使用する。
- `@Riverpod(keepAlive: true)` はApp scope等、listener不在でも維持する根拠と明示的な破棄条件がある状態に限定する。Business flow／Screen stateを安易にkeepAliveにしない。
- APIレスポンスをメモリ上でstale dataとして保持する場合は、所有するViewModel／Storeのscope、再取得契機、有効期限、破棄条件を明示する。Repository内部にはcacheしない。
- Stream、Timer、Controller、subscription、cancel tokenなどは `ref.onDispose` で確実に解放・cancelする。
- logout／認証期限切れ時はSession、Business flow、Screenのroute hostをtreeから外してauto-dispose providerを破棄し、別ユーザーへ前セッションの状態、cache、認可情報を引き継がない。Session StoreはApp Storeの認証状態をwatchし、認証終了時に前sessionのsnapshotと進行中の取得結果を無効化する。認証期限切れ時はtokenを認証Storage／SDKから明示的に消去する。
- Business flowの終了時はhostと配下のScreen hostをroute treeから外すことを通常の破棄経路とする。listenerが残る状態で先にinvalidateするとstateを再生成し得るため、route所有providerには二重の破棄責任を持たせない。route外に所有されるfeature stateだけをflow終了後に明示的にinvalidateする。

### Scopeとoverride

- flavor、テスト、スタブ、Fake、事前初期化済み依存の差し替えにはroot `ProviderScope.overrides`を使用する。
- Session、Business flow、Screenのmutable stateは各ownerのproviderで表現し、route側はhostでのwatchとhost除去によるauto-disposeを担当する。Session Storeの明示終了は認証ownerが担当する。
- Business flow hostは引数なしのFlow providerをwatchし、子routeへ遷移しても親Shellが存在する間は同じstateを維持する。別flowを既存flowへpushして同時保持することは許可しない。業務dataをApp stateへ退避して延命しない。
- Screen scopeはscreen内でwatchするauto-dispose providerで表現する。同一screenを複数積む例外要件が実際に生じた場合だけ、instance keyによる分離を設計する。
- 動的routingでは、ロードデータにBusiness flowの境界とroute groupを定義し、routing層が業務用`ShellRoute`とhostへ変換する。具体的なprovider名、override実装、mutable state、寿命管理用UUIDをロードデータへ含めない。
- 最初のMenuはBusiness flowの`ShellRoute`外に配置し、業務Shellがroute treeから削除されたことをTree scopeの終了条件とする。Flow／Screen providerがhostのlistener終了によってauto-disposeされ、次回進入時に初期状態になることをlifecycle testで保証する。
- entity IDや検索条件を渡す用途では引数付きproviderを使用し、値を渡すためだけのnested scopeを作らない。
- context ID等のscoped providerを例外的に導入する場合は`dependencies`を明示し、`riverpod_lint`で不足を検出する。Dialog／Overlay／Router shellをまたぐ利用では意図したoverrideが継承されることをwidget testで確認する。
- Business flowへの進入、子画面のpush／pop、最初のMenuへの復帰、logout、認証期限切れ、再ログインについて、対応providerが意図した時点でdispose／invalidateされ、`ref.onDispose`による通信、Stream、Timer等のcancelと遅延結果の無効化が行われることを検証する。
- provider overrideをサービスロケータのように各画面へ多用せず、環境差、テスト差、明確なsubtree差に用途を限定する。
- Riverpod 3では非表示Widgetのlistenerが`TickerMode`に基づいてpauseされる。pause／resumeは処理負荷の制御として利用し、業務データを保持する保証は明示したscope寿命で与える。

### Viewからの利用

- 描画に必要な状態は `ref.watch`、イベントハンドラからの命令は `ref.read(provider.notifier)`、SnackBarや画面遷移など一度限りのUI副作用は `ref.listen` を基本とする。
- `build`中にAPI呼び出し、provider更新、画面遷移を直接実行しない。
- 画面全体で大きなStateをwatchせず、`select`、局所的なConsumer、Widget分割によって更新範囲を限定する。
- Screen ViewModel同士を相互参照させない。業務stateとactionはFlow Storeへ集約する。専用画面のViewModelは自featureのFlow Storeへ直接依存でき、ViewModelごと再利用する共通画面だけ画面向け契約で具体的なFlowを隠蔽する。Flow StoreからScreen ViewModelへ依存させない。詳細はADR 0084に従う。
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
    ├── Bootstrap／Session loading
    ├── Startup failure recovery
    ├── Universal Login retry
    └── Session scope
        └── Menu
            └── Business flow scope
                ├── Business root screen scope
                └── Child screen scope
```

認証前と認証後は二つのstate ownerに分ける。App Storeは起動時の環境設定、認証復元／Universal Login、必須SDK初期化と未認証状態を所有し、Session Storeは認証成功後のsession設定取得、不変snapshot化、route契約の検証、current userとメニューを所有する。Session StoreはApp Storeの認証状態を入力として非同期に構築し、App StoreからSession Storeのload／invalidateを直接呼ばない。Routerは両者の状態から導出し、同じ意味のstatusを別の長寿命controllerへ複製しない。認証キャンセルはLoginへ、認証失敗は再試行可能なLoginへ、環境設定・SDKの起動失敗は起動失敗画面へ、取得不能と不正なsession設定はそれぞれ区別してエラー画面へ遷移する。明示的なlogoutはSDKのlogout成功後に未認証へ遷移し、失敗時はsessionを維持して利用者へ通知する。認証期限切れ時はSDK内の認証情報を消去してLoginへ進む。進行中のsession取得結果で旧sessionを復活させない。

- `flutter_native_splash`を使用し、Flutter Engineの初期化中に表示するiOS／Android／WebのNative Launch Screenを生成する。
- `flutter_native_splash`は生成ツールとしてdev dependencyに置き、通常は最初のFlutter frameでNative Launch Screenを終了する。`preserve()`／`remove()`への実行時依存は使用しない。
- Native Launch Screen終了後は既存のSession loading画面でbootstrap、認証セッション復元、最低限必要なSDKの初期化を非同期で行う。専用のFlutter Splash画面と表示時間のための待機は設けない。
- OSによるプロセス終了後は、業務Navigator stack、Navigation Intent／UiEffect、App scopeのFilter条件、Screen scope、Business flowのTree scope、入力途中状態を復元しない。Flutterのstate restorationを業務画面の復元には使用せず、再起動時はSession loadingからbootstrapをやり直す。
- Auth0 Credentials Managerに有効な認証セッションが残っている場合も、Session loadingでユーザー情報、メニュー定義、route graphを再取得し、以前の業務画面ではなく最初のMenuを表示する。
- `dev`、`stg`、`prod`ごとに `flutter_native_splash-<flavor>.yaml` を用意し、`dart run flutter_native_splash:create --all-flavors`で生成する。ロゴ、背景色、Android 12以降の設定を各flavorで明示する。
- 起動時にAuth0 Credentials Managerの有効な認証セッションを復元できれば、Session loadingでsession設定を取得する。復元できなければAuth0 Universal Loginを直ちに開き、成功後にSession loadingへ進む。
- Universal Loginを利用者がキャンセルした場合または認証に失敗した場合は、固定のLogin画面を再試行導線として表示する。アプリ内にID／password入力フォームは持たない。
- Universal Login成功後はSession loadingでユーザー情報、権限、メニュー定義などを取得し、Session scopeを構築してからMenuを表示する。
- Login、Session loadingから次画面への遷移はreplace／redirectとして扱い、システムbackで過去の起動画面へ戻らないようにする。
- 認証期限切れまたはlogout時はBusiness flowとSession scopeを破棄し、Loginへredirectする。
- 認証期限切れ時は動的route graphを固定ルートだけの状態へ戻し、業務Navigator stack、未処理のNavigation Intent、Screen scope、Business flow scope、Session scopeを破棄してLoginへ遷移する。App scopeは維持する。
- 再ログイン後はSession loadingでメニューとroute graphを再取得し、期限切れ前の業務画面やroute parameterへ自動復帰しない。
- Menuから業務画面へ入るroute subtreeは `ShellRoute`を基本とし、親にBusiness flow scopeを配置する。小画面へのpush中も親Shellを保持する。
- BottomNavigationBarなど複数branchのNavigator stackを保持する要件がある場合のみ `StatefulShellRoute`を使用する。
- 初期化失敗時はSession loadingから再試行可能な起動失敗画面へ切り替え、必要な認証解除と致命的エラーの表示を用意する。

### 動的な業務ルーティング

- 業務ルートの path、親子関係、遷移可能な画面構成、メニューからの遷移先は、Login 後にロードするデータに基づいて可変とする。
- アプリが実装済みの画面と builder は screen ID をキーとする静的 registry へ登録し、ロードデータから任意の Dart コードや未知の Widget を生成しない。ロードデータは registry 上の画面を組み合わせて route graph を構築するために使用する。
- 現行セッション契約のschema versionは2とし、workflowは順序付きstepsで各段階のstep ID、screen ID、route ID、titleを宣言する。2画面固定のstep1／step2契約は廃止する。業務ルートは親子関係に沿って組み立て、workflowごとの専用HostがそのFlow Storeを保持する。商品・伝票等の選択値はルート引数にせず、そのFlowに保持する。詳細はADR 0081に従う。
- route設定データはschema versionを持ち、アプリが対応するversionだけを受け入れる。route ID、screen ID、path、親子関係、表示方法、scope種別などの具体的なschemaは設計工程で定義する。
- 動的な route graph は `GoRouter.routingConfig` と `RoutingConfig` を用いて反映し、固定ルートと同じ Router 配下で管理する。動的ルートにも必要なShellRoute、Business flow providerをwatchするlifecycle hostを構築する。
- route graph は Login 後の Session loading でメニュー定義とともに一度だけ取得・検証し、Session scope にimmutableな設定 snapshot と version を保持する。取得または検証に失敗した場合は Menu を表示せず、再試行可能な設定エラーとして扱う。
- Session中はroute graphとメニュー定義を再取得・更新せず、同じin-memory snapshotを使用する。次回の取得はlogout後の再ログイン、認証期限切れ後の再認証、またはSession全体を明示的に再初期化する場合に限定する。
- `GoRouter.routingConfig` は固定の起動／認証ルートへ、Session loadingで構築した業務route graphを一度反映するために使用し、操作中のhot update機構としては使用しない。logout／認証期限切れ時は業務route graphを破棄して固定ルートだけへ戻す。
- route graph のロード時に、未知の screen ID、重複する route name／path、存在しない親、循環、到達不能な画面、不正な初期画面を検証する。開発・テストでは fail-fast し、fixture を用いた自動テストで設定不備をバグとして検出する。
- 未知のroute ID、必須parameter不足、型変換失敗は通常の業務エラーとして扱わず、開発・設定上の不具合としてassert、route validator、fixture test、CIで事前に検出する。本番専用の詳細な復旧UIは作り込まない。
- release buildでは想定外のNavigation Intent／route parameter不整合によってアプリ全体をcrashさせない最小限のguardを設け、遷移を実行せず現在画面を維持して診断情報だけを記録する。
- Session loadingで取得したメニュー／route graphのvalidationに失敗した場合は利用者が遭遇し得る起動エラーとして扱い、Menuへ進めず、設定の再取得とlogoutを選択できる汎用エラー画面を表示する。前回の設定snapshotは永続化しないため、未検証または古いgraphへfallbackしない。
- 利用者向けには設定の内部構造やscreen IDを表示せず、再試行案内と問い合わせ用の非機密なerror IDを提示する。開発／stgではvalidationの詳細を出力し、本番ではconfig version、error ID、検証項目を監視ログへ記録する。
- 画面遷移はロード・検証済みの menu／route model を起点とし、任意の文字列 path を UI 層へ散在させない。未知の route へ利用者が直接遷移する利用形態は初期要件に含めない。
- 動的routeのlocation生成は登録済みroute nameと`GoRouter.namedLocation`の`pathParameters`／`queryParameters`へ一本化し、path templateの文字列置換や事前encodeを独自実装しない。
- route経由で受け渡す値はpath parameterとquery parameterに限定する。必須の識別子はpath、任意の表示条件やfilterはqueryを基本とし、Router境界で型変換とvalidationを行う。
- 親画面から子画面へ引き継ぐ具体的な業務データや入力状態は、routeの`extra`や任意のMapへ格納せず、Business flow scopeまたはScreen scopeのproviderを介して共有する。route parameterには共有状態を特定するために必要な安定したIDだけを含める。
- 子画面で選択・編集した具体的な業務データはTree／Screen scopeのproviderを更新し、戻り先の画面が同じproviderを監視して反映する。Navigatorの戻り値へ業務modelや任意のMapを格納しない。
- `push<T>`の戻り値を使用する場合は、確定、キャンセル、削除等の画面制御に必要な小さなsealed class／enumに限定する。戻る操作自体は通常の`pop`とし、業務データのsource of truthはscope内のproviderに維持する。
- 画面遷移の要求はsealed class等で表現した型付きのNavigation Intentとし、route ID、型付きpath parameter、型付きquery parameterを保持する。任意の文字列pathや`Map<String, dynamic>`をViewModelから直接渡さない。
- ViewModelはNavigation Intentを一度限りのUI副作用として公開し、View側の`ref.listen`が動的route graph上のpathへ解決して`GoRouter`を実行する。ViewModelへ`BuildContext`、`GoRouter`、Navigator keyを渡さない。
- `build`中に画面遷移を実行せず、各Navigation Intentに一意なeffect IDを持たせるなど、rebuildやlistener再登録によって同じ遷移を複数回実行しない仕組みを設ける。
- 同一Navigator stackへ同じscreen IDを複数積む構成は原則として採用しない。現在のstack上に存在するscreenへの重複pushを検出し、同一intentの無視、既存画面への復帰、設定エラーのいずれかとしてrouteの用途に応じて処理する。
- 同一screenを異なる対象について複数積む必要が生じた機能だけを例外とし、screen instance ID、Screen key、provider family／scopeの分離、back時の破棄を個別に設計する。初期構成では汎用的な複数instance対応を前提にしない。
- Back操作は原則としてNavigator stackをpopし、固定のMenu routeへ直接遷移せず遷移元の画面へ戻る。Androidのsystem back、iOSのback gesture、AppBarの戻る操作で同じstackと離脱規則を使用する。
- Business flowのrootから戻った結果として最初のMenuが再表示された場合に、業務用ShellRouteとTree scopeを破棄する。「Menuへ戻る」専用操作は基本フローに含めず、必要な業務だけ例外として明示する。
- 離脱確認、処理中のBack抑止、カメラ／音声等の停止は各画面またはBusiness flowの要件として定義し、動的route設定から任意の処理を実行させない。
- 動的route graphは通常のScreenと必要なfullscreen dialogを対象とする。一般的なDialog／BottomSheet／Snackbar／Loadingはrouteとして動的定義せず、design systemと各画面の`AppScreenFrame`／`UiEffect`で管理する。
- 初期実装のクライアント側制御は、ロードデータに基づくメニューおよび route の表示・非表示までとし、詳細なクライアント認可モデルは設けない。
- メニュー／routeの非表示はUX上の制御でありsecurity boundaryとはしない。APIの認証・認可はバックエンドで常に検証し、非表示routeへ到達できないことだけを権限保証として扱わない。
- Deep Link／Universal Link／App Link から業務ルートへ直接遷移する機能は初期検討対象外とする。

## データモデルとコード生成

- アプリおよびWorkerが新規発行するUUIDはv7へ統一し、既存ライブラリを使用する。同一更新の再試行では発行済みのoperation ID／idempotency keyを再利用する。受信済みIDや固定fixtureを生成し直さず、一般の外部IDをUUIDの形式だけでv7へ限定しない。ただしWorker更新APIの`Idempotency-Key`は発行時刻で1時間の再送期限を判定するため、正規化された小文字のUUIDv7を要求する。Session／Flow／Screenの寿命を表すためのUUIDは発行しない。

- `freezed` と `freezed_annotation` を利用する。
- JSON シリアライズには `json_serializable` を利用する。
- ルーティングには `go_router` を利用する。`go_router_builder` による型安全な生成は Splash、Login、Session loading、Menu、エラー画面などの固定ルートに使用し、業務ルートはロードデータから実行時に構築する。
- generator packageを依存へ置くだけでは導入済みとみなさない。生成annotation、`part`、生成物、生成コマンド、生成差分検査を一組として維持し、構造検査で手書きProvider／ViewModel provider／ViewModel Stateと固定ルートの生成漏れを拒否する。
- recordはprivate／localな一時結果と分解代入に限定する。公開API、ViewModel State、domain value、永続化／serialization、field追加が見込まれる契約には命名済みimmutable型を使用する。
- 異なるvariantが異なるdataまたはbehaviorを持つ有限状態にはsealed型とexhaustive switch、dataを伴わない単純な閉じた選択肢にはenumを使用する。
- immutableな値を保持・受け渡すobjectは、層やfield数によらずFreezedを標準とする。DTO、Application／Query Model、ViewModel State、Repository契約のrequest／result／snapshot／item、UI effectや識別子も対象とし、型の小ささだけを例外理由にしない。導出getter、入力正規化、defensive copy、constructorの検証はprivate constructorやfactoryと併用して維持する。Freezed化で明らかな不利益がある型だけを例外とし、理由を型の所有境界で説明する。例外にはmutable lifecycleや外部resourceを所有する型、callbackの実行責務を持つ型、exception／error境界、公開`copyWith`が不変条件や発行権限を迂回する型、巨大collectionの不要な深い等価比較が含まれる。OpenAPI生成model等、別generatorがsource of truthを所有する型は置換しない。生成API DTO／Storage rowからの変換はdata adapterで明示する。
- Freezedのcollection viewだけをdefensive copyとみなさない。Repository snapshot等が呼び出し元のmutable collectionから独立する必要がある場合は、public factoryまたは境界処理で`List.unmodifiable`／`Map.unmodifiable`へコピーしてから生成constructorへ渡し、その不変性をtestする。
- constは不変Widget、token、fixtureの再生成抑制、code generationはState、provider、route、serializationの構造契約とboilerplate削減を担う。行数削減をruntime性能改善とみなさず、性能判断は計測する。
- API クライアントは OpenAPI 定義から生成し、HTTP クライアントに Dio を利用する。
- Flutter appは`swagger_parser`がFreezed／Retrofit向けに生成する`api_client`を利用する。比較で劣勢かつruntime未使用だったOpenAPI Generator版は、二重生成・依存・品質gateの保守費を避けるため削除し、rollback候補として保持しない。
- API契約のsource of truthはOpenAPI 3.1.0とし、nullableは`type: [T, "null"]`または`anyOf`で表現する。契約を消費するFlutter client／Worker generatorは3.1対応版へ固定し、同じ契約からの生成差分をCIで検証する。
- 生成ツールのバージョンを固定する。
- CI でコード生成を実行し、生成差分が残らないことを検証する。

## バックエンドとDB契約

- CSVのR2アップロード・Queue処理・受付所有tokenの復旧・全ファイルatomic保存はADR 0077に従う。UTF-8／Shift_JIS、2MiB、200レコードの上限を明示する。物流画面・列割当・印刷の外部連携はADR 0079、業務別の画面・Store・データアクセス分離と段階別遷移はADR 0081に従う。業務入力を各flowの単一Flow Store、画面固有状態を各段階のScreen ViewModelへ置く。

- 物流実行では伝票明細単位の作業指示と順序付き工程、部分実績、在庫引当、在庫キー単位の棚卸を独立した記録として保存する。在庫残高には非負の整数数量と引当数量を持ち、引当数量は残高を超えない。実績・異動・条件付き在庫加減算・確定応答を一つのatomic保存境界で確定し、0行更新を成功扱いしない。棚卸の未計数と明示的ゼロを区別し、承認と差分計上を一括保存する。重量換算・新たなCASCADEは導入しない。詳細はADR 0078に従う。
- 新しい業務テーブルはすべて`id`をINTEGER PRIMARY KEY AUTOINCREMENTの主キーとして持つ。IDはDB登録時に採番し、削除済み番号を再利用しない。外部キーもINTEGERとし、ドメインと新APIのIDはJavaScriptの安全整数範囲のnumberで扱う。新規記録のドメイン案はIDを持たず、repositoryで保存後に採番結果を取得する。IDの一意性はテナントのDB内に限定され、操作ID・冪等性キーのUUIDv7とは分ける。関連テーブルも同じ方針とし、属性は個別要件に応じて後から定義する。合意済みの初期モデルは`m_orgs`、`m_org_offices`、`m_users`、`m_user_org_relations`、`m_code_types`、`m_codes`、`m_quantity_units`、`m_items`、`m_item_packages`、`m_item_variants`、`m_item_categories`、`m_locations`、`m_location_groups`、`m_stock_statuses`、`m_logistics_stock_types`、`t_lots`、`t_transactions`、`t_vouchers`、`t_voucher_details`、`t_stock_movements`、`t_stock_movement_details`、`t_stock_balances`とする。商品は`m_items` → `m_item_packages` → `m_item_variants`の階層とし、バリエーションは必須の`item_package_id`で荷姿へ所属する。variantにはコードを設けず、産地origin・規格specificationをNULL可の文字列で直接保持する。産地・規格の専用マスタへは正規化せず、商品マスタの詳細設計はいったん区切る。新モデルの在庫・伝票明細の商品識別はvariant単位とする方針だが、参照列の追加は関連属性の設計時に行う。荷姿変換では変換元・先のvariantの対応を定義する。ロットは`t_lots`に定義し、現段階ではid、NULL可のname、必須のcreated_at・updated_atを持つ。商品のどの階層に属するか、ロット番号・期限等の属性、在庫や伝票との参照は後続設計で決める。物理的なゾーンは`m_locations`の親子階層で表現する。旧テーブル群は最終的にすべて削除し、必要な役割を新モデル側で再定義する。新APIの実装を待たず、旧業務APIと旧テーブルをまとめて廃止する。認証・セッション設定・操作記録の基盤は保持し、廃止時の空メニューをADR 0079の6業務・在庫・取り込みの8メニューと登録済み物流ルートで置き換えた。詳細はADR 0070に従う。詳細はADR 0068に従う。
- 物理削除時のCASCADEはm_items → m_item_packages → m_item_variantsと、t_transactions → t_vouchers → t_voucher_detailsの親子関係に限定する。マスタのdeleted_at更新による論理削除はCASCADEを発動しない。在庫・伝票明細などからvariantへの参照はNO ACTIONを維持し、参照が残る商品の物理削除は拒否する。詳細はADR 0071に従う。
- 伝票CSVの登録はPOST /v1/voucher-imports/{voucherType}/jobs、照会はGET /v1/voucher-import-jobs/{jobId}。CSV設定IDを選び、伝票種類はファイル全体のパス・ジョブ属性として持つ。CSV列に種類を持たせず、列の値で種類を判定しない。R2キーはテナント・設定の組織／事業所・種類を含むサーバー発行パスとし、処理時にジョブの期待キーと照合する。設定はs_csv_import_settings（組織必須・事業所任意）、s_csv_import_mappings（設定ごとの伝票種類）、s_csv_import_mapping_columns（1始まりの列番号と許可項目）の3段階。設定を受付時にsnapshot保存し、後の設定編集で待機中のファイルの解釈が変わらない。組織共通／事業所専用は明示的に設定IDを選び、優先順位・自動継承はまだ設けない。詳細はADR 0075に従う。
- CSV設定の登録・一覧・詳細・全置換は/v1/csv-import-settingsで公開する。編集はexpectedVersion一致を要求し、設定本体・種類マッピング・列・確定応答を同じD1 batchで保存する。所属は編集せず、版競合は409。更新操作の所有キーと有効な受付記録で子更新を制限する。障害時は自分の未確定受付だけを解放し、確定済み応答は保持して同じキーの再送で返す。組織共通と指定事業所の一覧は候補として返し、自動継承は行わない。詳細はADR 0076に従う。
- 設定はs_orgs（org_id）、s_org_offices（org_office_id）、s_users（user_id）に分け、対応するマスタへの必須FK、auto-incrementのid、必須TEXTのcode・value、created_at・updated_atを持つ。日時はm_・t_と同じDB自動設定を使う。valueは現段階の保持型を文字列とし、設定コードの一意性、型付け、継承・優先順位、API操作は後続設計で決める。詳細はADR 0070に従う。
- 組織m_orgs・事業所m_org_offices・コード区分m_code_types・コードm_codesに必須のcodeとnameを持たせる。コード区分はNULL可のparent_code_type_idで同テーブルの親を参照し、ルートはNULLとする。コードの一意性範囲、空文字・桁数、階層の循環防止や削除波及は後続設計で決める。詳細はADR 0068に従う。
- 新伝票t_vouchersは取引FK・伝票種別を必須、出荷予定日・入荷予定日・作業予定日・納品元／納品先／最終納品先の事業所FK・備考をNULL可で持つ。伝票番号は取引t_transactionsの必須TEXT列voucher_numberで保持し、伝票には持たせない。採番方法・一意性範囲・形式は後続設計で決める。状態は必要になった時点で追加し、現段階では定義しない。予定日は時刻・タイムゾーンのないYYYY-MM-DDの日付文字列とし、日時のDateとは区別する。名称・住所の振り下ろしは行わない。伝票種別の値と種別ごとの必須条件は後続設計で決める。詳細はADR 0068に従う。
- 物流在庫区分は在庫状態とは独立した専用マスタm_logistics_stock_typesで管理する。id・必須かつ一意のcode・必須name・共通マスタ日時を持ち、TC1・TC2・DCを表す。伝票明細は伝票FK・商品variant FK・荷姿数量・バラ数量・入数・取引行番号・物流在庫区分FKを必須、単位重量をNULL可のNUMERICで持つ。数量は整数で荷姿数量・バラ数量は0以上、入数・取引行番号は1以上とする。単位重量の単位・精度は後続設計で決め、重量換算は行わない。詳細はADR 0068に従う。
- 新モデルの在庫キーは荷主（m_orgs）、商品variant、ロケーション、ロット、在庫状態（専用m_stock_statuses）の5項目とする。t_stock_balancesの各参照はNOT NULLで、5項目の組み合わせを一意にする。ロケーションとロットのnameはNULL可だが、名前がない場合もレコードと必須参照を持つ。無名レコードの作成・共有範囲やロットの所属、状態の具体値は後続設計で決める。数量と異動明細への残高参照はADR 0078に従う。詳細はADR 0068に従う。
- バックエンドのドメイン日時はJavaScript標準のDateで扱い、日時操作はdate-fnsを使う。ライブラリ固有の日時型をモデルへ持ち込まず、DBの整数ミリ秒とはrepository境界で変換する。Dateのmutableな性質に対しては受渡し時のコピーと非破壊的な操作で対応する。詳細はADR 0069に従う。
- `m_`系の全テーブルにはcreated_at・updated_atをNOT NULL、deleted_atをNULL可で持たせる。保存形式はINTEGERのUTC Unix epochミリ秒とし、deleted_atがNULLなら未削除、値があれば論理削除済みを表す。作成時にはDBのDEFAULTでcreated_at・updated_atを自動設定し、更新時にはtriggerでupdated_atだけを自動設定する。created_atは更新しない。参照履歴を残し、削除済みマスタの新規利用・復元・親子への削除波及は操作ごとに後続設計で決める。API・ドメインへの日時属性の公開は別途定義する。詳細はADR 0068に従う。
- 商品m_itemsには必須のcodeとitem_category_idを持たせ、item_category_idはm_item_categories.idを参照する。商品コードはテナントDB内で一意とし、論理削除後も再利用しない。variantにはコードを設けない。詳細はADR 0068に従う。
- 数量単位は専用マスタm_quantity_units（id、code、name、共通日時）で管理し、codeはテナントDB内で論理削除後も一意とする。荷姿はpackage_unit_id（荷姿単位）、package_quantity（1荷姿の内容数量、整数のみ）、content_unit_id（内容数量単位）を必須で持つ。2つの単位は同じ単位マスタを参照する。定貫・不定貫はm_items.weight_typeのfixed／variableで区別する。不定貫品の重量はマスタへ保存せず、規定重量は規格で表す。重量換算を行わず、荷姿数量を使った重量の自動算出も行わない。数量の正負・ゼロの許可は後続設計で決める。規格はvariantのspecificationへ文字列で保持する。詳細はADR 0068に従う。
- 荷姿の識別コードはm_item_packagesへjan_code・itf_code・gtinの3列で直接保持する。すべてNULL可のTEXTで、先頭ゼロを保持する。各列の自動導出・同期は行わず、桁数・チェックデジット・列間整合性・一意性・スキャン解決の規則は後続設計で決める。詳細はADR 0068に従う。
- 商品ドメインはItem・ItemPackage・ItemVariantの3集約とする。商品を単独登録し、既存商品へ荷姿、既存荷姿へvariantを追加する。属性更新は集約ごとに行い、荷姿・variantの所属変更は原則禁止する。使用済みvariantの産地・規格・荷姿等の意味変更は新規variantで表し、既存variantは利用停止とする。名称の誤字修正は同じIDで更新する。複数集約にまたがる業務判断はドメインサービス、取得・保存・一括確定はapplication／repositoryが担当する。利用停止と論理削除の同一視、例外条件、具体的な属性・サービス入出力・APIは後続設計で決める。詳細はADR 0069に従う。
- `t_`系の全テーブルには`created_at`・`updated_at`をNOT NULLで持たせる。保存形式はINTEGERのUTC Unix epochミリ秒とし、DBのDEFAULTで作成時に両方を自動設定し、更新triggerはupdated_atだけを更新する。APIへの公開は操作ごとに別途定義する。詳細はADR 0068に従う。
- バックエンドはHonoをHTTP経路・middlewareに使うTypeScript製のCloudflare Workerとし、構造化データをD1、オブジェクトをR2へ保存する。既存のFlutterアプリはOpenAPIで定義したHTTP契約を介して接続する。OpenAPIからWorkerの経路一覧と契約型、Flutterのclientを生成し、生成差分を品質ゲートで拒否する。
- 開発・契約検証にも同じCloudflare Workerを使用し、Go製mock APIは維持しない。`mise run backend:dev`でローカルD1と接続し、`mise run backend:check`で生成同期、入力・応答契約、認証・組織分離、D1統合とWorkerビルドを検証する。Flutter adapterのunit testは引き続きadapter境界の振る舞いを確認する。
- WorkerのHTTP handlerは認証済み要求の構文検証と応答変換を担当し、複数の業務記録を一括確定する範囲はapplication use caseが決める。domain model／serviceはHTTPやDBへ依存しない規則を持ち、repositoryはDrizzle由来の型を使うKysely照会とD1の原子的な永続化を担当する。Flutterアプリ側のUseCase層を置かない方針とは境界を分ける。詳細はADR 0059に従う。
- 新業務モデルのdomainにはreadonlyの具体的な業務モデルと型付きID、物流工程計画・伝票条件・CSV変換の純粋な規則を置く。現行のモデル・処理と一致しない未使用の初期サービスinterfaceは保持しない。業務操作のapplicationとrepositoryの保存境界を区別する。詳細はADR 0080と`docs/business_domain_contracts.md`に従う。
- 旧在庫・伝票・作業APIとその商品系列・赤黒勘定モデルは履歴資料（ADR 0057・0058）として扱い、現行API・DBへ混在させない。現行在庫はvariantを含む5項目のキーと符号付き異動明細、再構築可能な残高で扱う。実績と異動・引当・冪等性応答は現行repositoryの同じD1 batchで確定する。旧モデルの勘定区分・荷姿変換・伝票発行状態を暗黙に引き継がない。詳細はADR 0078・0080に従う。
- 更新APIはモバイルが発行したUUIDv7のIdempotency-Keyを使い、同じ論理操作の再試行ではキーを維持する。発行時刻から1時間を期限とし、APIで即時失効判定、5分ごとのWorkerで期限切れ応答を削除する。期限切れキーは記録削除後も再実行せず410を返す。受付時にテナントDBのUNIQUE制約で処理権を獲得してから業務処理へ進む。同じキー・同じ内容は処理中なら重複実行を抑止し、完了済みなら同じ結果を返す。同じキー・異なる内容は409とする。指紋には認証主体・HTTP操作・対象・意味上の入力を含める。KVのTTL・eventual consistencyを排他の根拠にしない。在庫異動などの業務事実と監査用操作IDは保持期限とは独立して残す。詳細はADR 0072に従う。
- 更新系はatomicを原則とし、業務上ひとまとまりの更新と冪等性の確定結果を同じDBの原子的な処理で保存する。HTTP・R2・印刷をDBトランザクションへ含めず、外部処理はジョブ等で調整する。受付記録の獲得は業務確定に先行する別の原子的な操作であり、実績確定とは区別する。
- 排他制御は必要な箇所だけ楽観ロックを使う。加算可能な在庫差分はquantity = quantity + deltaでDB側の値を更新し、二重適用は冪等性と業務対象の一意性で抑止する。版の一致を全在庫更新に要求しない。非負在庫・引当可能残数・作業上限等の条件はDB内の条件付き更新・制約で同じ原子的処理に含め、0行更新を成功として確定しない。差分の加算が可換でも、過不足等の条件付き受理まで順序非依存とはみなさない。読み取った状態に依存する所属・設定・状態遷移等では必要に応じてversionによる楽観ロックを行う。詳細はADR 0072に従う。
- `openapi/openapi.yaml`をHTTP request／responseのsource of truthとし、Worker側の契約型も同じ定義から生成する。APIは業務操作と利用目的に適した形を独立して定義し、DB行型・ドメインモデル・ドメインサービスの入出力をそのまま公開しない。applicationがAPI入力と取得した正本からドメインサービスの入力を組み立て、判断後の一括確定結果をHTTP境界でAPI応答へ明示的に変換する。型生成に加え、実行時の入力検証と契約testを行う。
- 設計中のmigration履歴は0000_initial_schema.sqlの1本に統合する。既存DBへの基準切替はバックアップ・データ保持を伴う別作業とし、リモートDBへそのまま追加適用しない。D1はCOMMENT ONをサポートしないため、テーブル説明はDrizzleとSQLのコメントに記載する。詳細はADR 0070に従う。
- D1のスキーマはDrizzleのTypeScript定義をsource of truthとする。Drizzle KitでSQL migrationを生成し、内容をレビューしたうえでWranglerのD1 migration履歴を使って適用する。運用環境へスキーマを直接pushしない。
- Workerの通常クエリはKyselyで記述する。Kyselyのtable／column型はDrizzle定義から`Kyselify`で導出し、同じ列定義を手書きで重複させない。table名とDrizzleの実テーブル名の一致もTypeScriptの型制約で検査する。D1 bindingへ接続するdialectは実装時に互換性と保守状態を検証して選び、transaction、batch、SQLite値変換の差異をrepository境界に閉じ込める。
- テナントごとにD1 databaseを分離する。単一WorkerへテナントごとのD1 bindingを宣言し、WorkerはAuth0のAPI向けaccess tokenを検証して、Auth0 Organizationsの`org_id`をサーバー管理の登録情報へ照合して接続先bindingを選ぶ。claimにCloudflareのdatabase IDやbinding名を指定させず、未登録／無効なテナントは接続しない。組織を指定したログインから発行されたaccess tokenを使い、`org_id`がないtokenは拒否する。新規テナント追加時はD1作成、migration、binding登録、Worker再デプロイを行う。
- Auth0の設定は検証段階ではFreeプランと公式Auth0 Deploy CLIを使う。検証用Auth0テナントを共有し、このFlutterアプリには別のAuth0 Native Applicationと新しいバックエンド用APIを用意する。設定値はこのリポジトリと選択した`fnox` profileへ複製して独立管理し、他リポジトリの設定ファイルやsecretを参照しない。既存アプリのclient ID、API audience、Post Login Action／trigger設定は流用・上書きしない。リポジトリで管理する静的な設定の範囲を先に決め、適用前にdry-runの差分を確認する。Deploy CLIの資格情報は`fnox`で注入し、削除を許可しない。検証用の固定組織と接続設定をYAMLで管理し、利用者の所属は別途管理する。Freeプランの組織数などの上限内で検証し、`dev`／`stg`／`prod`を分離したAuth0環境の運用可否は本番化前に再評価する。
- 検証用Auth0テナント内で新規作成するこのアプリのNative Application名は`fl-camel`とする。
- 検証用Worker APIのAuth0 audienceは`urn:com:h4cca:camel:api:dev`とし、Native Applicationとは別のresource serverとして管理する。
- Drizzle、Drizzle Kit、Kysely、D1 dialectの互換versionを固定する。生成差分、Kysely型検査、local D1へのmigration再生、実際のD1 bindingを使う代表クエリを品質ゲートで検証する。開発者向け操作は`mise` taskを入口とし、CloudflareのWorker開発・ビルドには`cf` CLIを使用する。環境依存値は選択した`fnox` profileから解決する。現行の`cf` betaでローカルD1操作が正常終了しない環境では、migrationとseedに限りWranglerを使用して適用結果を検証する。
- devアプリはCloudflareのdev Workerを接続先とする。`backend:plan:dev`／`backend:deploy:dev`は`dev,cloudflare-dev`のfnox profileから認証とリソース識別子を解決し、実D1のmigrationとWorker公開を行う。ローカルWorkerは`dev,backend-local`で起動し、公開dev環境とは分離する。R2とQueueのbinding、Queue consumer、定期処理を同じWorker設定で管理する。詳細はADR 0082に従う。

## 通信とパース処理

- HTTP 通信は非同期 I/O として実行し、通信処理自体を一律に background isolate へ移さない。
- Dio の `FusedTransformer` を利用し、大規模 JSON の UTF-8／JSON デコードを background isolate へ移す。
- isolate へ切り替えるレスポンスサイズの閾値は設定可能にし、初期値は Dio 標準の 50 KiB とする。
- isolate閾値を変更する場合は、機能要件と実機検証計画を別途定義し、恒常的なアプリ内計測器は追加しない。
- タイムアウト、キャンセル、リトライ、認証更新、transport error正規化の責務を`lib/infrastructure/api/runtime`へ集約する。HTTP status／response bodyを業務errorへ変換する責務はinfrastructure adapterへ残し、OpenAPI再生成対象の`api_client`へ手書き処理を置かない。独立した再利用先が生じるまでは、アプリ専用通信基盤をpackageへ分割しない。
- バックエンドの401は共通API clientで検出する。Auth0 SDKからAPI用access tokenを取得する際はSDKの期限前更新を利用し、それでも401になった場合はSDKに強制更新を1回要求する。バックエンドのauthorizerは業務handlerより前に401を返す契約のため、更新に成功した要求だけ同じ認証世代で1回再送できる。再送後も401、または更新不能と確定した場合だけAppの認証ownerへ通知して現在のSessionを終了する。更新時の一時的な通信失敗ではsessionを維持する。旧認証世代の遅延401は新しいsessionへ作用させない。403はsessionを終了せず、各adapterが権限不足として扱う。API clientの結線は共通composition providerに集め、各Repository／業務Serviceへ認証終了処理を重複実装しない。
- モバイルの更新系APIでは業務エラーを各呼び出し側が扱う。UUIDv7のIdempotency-Keyを持つPOST／PUT／PATCH／DELETEの通信エラーは通信層で100msから倍増する指数バックオフを最大5回行う（初回を含め最大6送信）。同じキー・対象・本文を維持する。接続エラーと接続／送信／受信タイムアウトだけを対象にし、HTTP応答・業務エラー、キャンセル、証明書・デコードエラーは再送しない。キャンセル・Sessionの認証世代変更で待機後の再送を中止する。読取APIへこの更新用の自動再送を適用しない。ViewやViewModelからDio固有設定を渡さない。詳細はADR 0073に従う。
- retry policy は少なくともリトライなし、一時的な通信／サーバー障害、受付済み処理中、楽観ロック競合などを区別し、対象となるエラー種別、最大試行回数、backoff、timeout、キャンセル条件を定義できるものとする。更新APIの通信再送は100・200・400・800・1600msを使い、今回jitterは追加しない。楽観ロック競合は最新状態を確認して再評価し、古い更新を無条件に自動再送しない。
- 楽観ロックの競合など業務上再試行が必要な処理は専用 policy を選択し、最新状態を確認して操作を再評価する。更新処理そのものを再送する場合は、operation ID／idempotency key とサーバー側の保証によって二重更新を防止できることを前提とする。
- online の即時送信と offline queue からの再送で同じ retry policy とエラー分類を利用し、経路によって再試行判断が変わらないようにする。

## エラー処理と観測性

- App scope／Session scopeの構築に必要な環境設定、認証状態、ユーザー情報、メニュー／route graph、必須SDK、必須DB等を確定できない場合は先へ進めず、Splash／Session loading上で再試行可能なエラー画面を表示する。
- 通常の取得・送信失敗はRepository契約の型付きエラーとしてScreen／ViewModel／Flow Storeで扱い、画面に失敗と明示的な再試行を提示する。未知の例外をcatch-allで通常の通信失敗へ変換しない。予期せぬ例外は上位のエラー報告と継続不能時のfallback境界へ渡す。Flutterのbuild error表示は非同期通信失敗を捕捉しないため、Future／callbackのエラー経路を別に維持する。
- Analytics、Crash Reportingの送信、Haptic Feedback、推奨更新情報、補助的な監視設定等の縮退可能な依存は、初期化に失敗しても該当機能を無効化してアプリ起動を継続する。
- Native releaseのクラッシュ／非fatal例外／ANRの一次解析基盤としてFirebase Crashlyticsを採用する。AndroidはGoogle Play ConsoleのAndroid Vitals、iOSはApp Store Connect／Xcodeのクラッシュ・ハング情報を併用し、SDK初期化前やplatform固有の問題を補完する。
- `FlutterError.onError` と `PlatformDispatcher.instance.onError` をbootstrapで設定し、Flutter framework内の未処理例外と非同期の未処理例外を自動収集する。開発中の例外表示を失わず、debugではconsole、releaseではCrashlyticsへ適切に転送する。
- アプリ固有のlogger／telemetry interfaceを定義し、debug consoleとCrashlyticsの実装を差し替え可能にする。ViewModel、Repository、routingから特定ベンダーのSDKを直接呼び出さない。
- 開発中の診断ログ基盤にはTalkerを採用し、`kDebugMode`のときだけ初期化する。追加の診断flagは設けず、profile／releaseではTalker連携をtree shakingの対象とする。`lib`から参照するpackageはlintと依存解決の整合性のため通常の`dependencies`に置くが、native pluginを持たないpure Dartのcore packageだけを使用し、releaseへ不要なnative codeやassetを混入させない。debugではconsoleと上限付きin-memory historyを有効にする。
- Talker導入後に一度だけrelease buildのsize analysisと成果物を確認し、Talkerの到達可能codeやnative pluginが含まれないことを検証する。仕組みを確認した後はpackage構成や初期化条件を変更しない限り、毎回のCI gateにはしない。
- Store／Repositoryが契約どおり動作することはunit test／contract testで担保し、debug logをその代替にしない。全methodの引数と戻り値を一律にtraceするproxyや独自AOP generatorは設けない。実行時にしか得られない外部I/Oの成否、timeout、retry、cancel、非同期状態遷移は、Dio diagnosticsと型付き境界eventで要約して記録する。詳細payloadの診断が必要な場合も対象境界へ一時的かつ明示的に追加し、機密情報と巨大値を既定で出力しない。
- RiverpodはTalkerの`ProviderObserver`連携によりproviderの生成、更新、破棄、失敗とstate／errorの実値をdebugで自動記録する。既定では全providerを対象とし、実測でログ量または性能上の問題が確認された高頻度providerだけを例外的にfilterする。
- Routerは`NavigatorObserver`でpush／popを自動記録する。ログ対象は固定のroute ID／screen IDに限定し、route arguments、location、path parameter、query parameterを記録しない。
- debugのDioには`talker_dio_logger`を接続し、request／response／error、method、実URL、path、query、headers、body、redirect、status、所要時間を自動記録する。認証headerを含めマスクせず、ローカルでAPI挙動を再現・確認できる情報を優先する。
- 更新の送信開始／成功／失敗、認証遷移、動的route設定のvalidation等、業務上意味のある境界イベントだけはアプリ側で明示的に記録する。個々のViewに`print`やlogger呼び出しを散在させない。
- `print`／`debugPrint`の直接利用とlogging層以外からのTalker直接参照を禁止し、既存lintで検出できない規則はcustom lintまたはreview skillで補完する。
- 明示ログのevent名は`領域.対象.結果`を基本とする固定の技術識別子とし、operation IDと安定したworkflow IDを相関付ける。同時に1つのFlowを識別するためのinstance IDは、ログcontextやrelease telemetryにも設けない。文字列を各Viewへ散在させず、logging層の型または共通catalogで管理する。
- アプリが生成するbackground isolateは共通runner経由で起動し、operation名を付けて例外を親isolateのloggerへ転送してからrethrowする。SDKやpackageが内部生成するisolateはFuture／callbackへ返るerrorを各adapter境界で記録し、長寿命isolateを直接生成する場合はerror portも接続する。
- debugでは利用SDKが提供するnative loggingを有効にし、iOSはXcode Console／Console.app、AndroidはLogcatで確認可能にする。SDKがlog callbackを提供する場合はTalkerへ中継し、アプリ独自のSwift／Kotlin処理は共通MethodChannel／EventChannel adapterからlevel、category、messageを送る。OSや第三者SDKのnative log全体を無理に横取りせず、callbackを提供しないものはplatform consoleを一次情報とする。
- crash reportには、flavor、アプリversion／build number、Flutter version、OTA release／patch、route ID、screen ID、route config version、workflow ID、operation ID、error分類等の非機密contextをcustom key／breadcrumbとして付与する。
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
- Auth0 への依存は `infrastructure/auth` の adapter に閉じ込め、ViewModel は `AuthenticationService` を利用する。認証操作と API 用のトークン取得を重複した契約へ分割しない。
- 認証情報の保存・必要時の更新は Auth0 SDK に任せる。アプリの state にトークンを保持せず、API リクエストごとに SDK から取得する。
- Native と Web の認証フローおよびストレージ差異を View へ漏らさない。

## ローカルデータ管理

- 業務画面の入力途中データは原則としてメモリ上のScreen／Business flow scopeにだけ保持し、画面またはflow終了時に破棄する。明示的な一時保存要件が追加された機能だけを例外とする。
- 画像認識結果は検出時点で業務処理へ渡し、結果そのものやraw image／camera frameは永続化しない。
- APIから取得した読み取りデータは、必要な最小scopeのViewModel／Storeだけに保持し、Repositoryへcacheせず、端末へ永続化しない。
- アプリ終了後の復元やオフライン表示が必要になった場合は、保存対象、TTL、容量、ユーザー分離、更新検知、整合性、削除条件、migrationを要件として定義してからStorageを導入する。

## オフライン対応

- 読み取りデータはメモリキャッシュに限定し、アプリ再起動後のオフライン表示は初期要件に含めない。
- 更新操作はオンライン実行だけを提供し、通信失敗時に端末へ自動保存または自動再送しない。ViewModelはDraftを保持したまま型付きエラーを表示し、利用者の明示操作で再試行する。
- 同一操作を再試行する場合は同じoperation ID／idempotency keyを再利用し、二重更新をserver側でも防止する。
- server側の対象データが更新された場合はversion／ETag等で競合を検出し、自動的なlast-write-winsで上書きしない。最新データを取得した上で利用者が内容を再確認して再実行する。
- 永続的な読み取りcacheまたはオフライン更新が要件化された場合は、別のArchitecture Decisionとして再検討する。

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

- Dependabotを依存更新botとし、毎週月曜日に既存のPub workspace、独立したAnalyzer Plugin、Bun project、Android Gradleの更新を検出する（ADR 0087）。設定は`.github/dependabot.yml`で管理し、更新PRはrepositoryのdefault branchへ向ける。
- GitHub Actions、Bundler、SwiftPMは、botが更新できる管理対象manifestの導入時に検出対象へ追加する。`mise`管理のtoolchainとXcode／Flutter生成物だけで管理されるSwiftPM依存は現状のDependabot設定の対象外とし、`mise`経由の更新とplatform検証を継続する。設定のdefault branch反映、GitHub側の実行結果とsecurity updates設定の確認をもって稼働確認とする。
- dependencyのmajor updateは自動mergeせず、migration note、最低OS、SPM、Privacy Manifest、権限、ライセンス、native binary／asset、release sizeへの影響を確認する。
- Flutter、Riverpod、go_router、Drift、認証、画像認識、audio、OTA等の基盤dependencyを更新した場合は、関連するarchitecture contract test、Web build、対象native buildを実行する。
- Semgrepは`mise`でversionを固定し、Dart AST／patternで判定できる単純なarchitecture違反をrule test付きで検査する。所有scope、同じ意味のstateの二重保持、Storeへのaction配置の妥当性等の意味判断はSemgrepへ委ねず、architecture testとreviewで補完する。
- Riverpod本体、`flutter_riverpod`、`riverpod_annotation`、`riverpod_generator`、`riverpod_lint`等、互換versionを揃える必要があるpackage群は個別更新せず、一組としてdependency解決とcode generationを検証する。
- dynamic routing、Provider lifecycle、debugでのsecret logging、SwiftPM only、OTA後付け等、一般的なdefaultから外れる重要判断は小さなArchitecture Decision Record（ADR）へ残す。
- ADRには背景、採用案、却下案、影響、検証方法、再評価条件を記載する。`docs/concept.md`は現在の全体方針、ADRは判断理由と変更履歴を担い、内容が変わった場合は双方を同じ変更で更新する。

## 開発補助プラットフォームとプラットフォーム依存

- Webはモバイル開発の補助環境とし、ネイティブ連携を伴わない範囲の画面確認、状態遷移、スタブによる業務フロー確認を主目的とする。desktop向けアプリのbuildや固有実装は維持しない。
- プラットフォーム固有機能は共通インターフェースと実装 package に分離する。
- `dart:io` と `dart:js_interop` の実装は conditional import／export で切り替える。
- `kIsWeb` による実行時分岐だけに依存せず、Web のコンパイル対象から `dart:io` を除外する。
- Native SDK の Web 実装には、実処理を模擬するスタブまたは Fake を使用する。
- カメラ、画像認識、音声、Haptic Feedback、secure storageやbackground処理等は、Webでモバイル相当の実装を作り込まず、no-op、stub、in-memory実装のいずれかでinterfaceと画面フローを確認可能にする。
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
- 認識結果はアプリ共通のモデルへ正規化してから所有するFlow Store／Screen ViewModelへ通知する。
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

- Widgetbookの代表Goldenは開発ホストOSごとに基準画像を分け、macOSとLinuxの双方で同じtest matrixを画素単位で比較する。基準画像がないOSでは明示的に失敗させる。更新taskは実行中のOSの画像だけを再生成し、Flutter更新時は各OSで差分を確認する。OS差を吸収するための一律の許容差やGoldenの黙示的なskipは設けない。
- Store、ViewModel、Repository の unit test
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
- `mise run architecture:validate`を依存グラフ、repository構造、生成規約、公式Analyzer Pluginのrule test／workspace解析の統合入口とし、機械判定できる層越境とstate graphの複製入口をpre-push／CI相当の品質ゲートに含める。Dartの規約は`tools/architecture_lints`で解決済みASTと型・参照情報を使って検査し、IDEと`mise run analyze`にも同じ診断を表示する。`architecture:lints`はrule testと解析、`architecture:lints:test`はrule testだけの部分実行入口とする。repository全体の構造・依存グラフは既存validatorが所有し、scopeやstateの意味の妥当性はsemantic reviewと動作テストで確認する。
- Review Skill には、新規画面の画面識別子、主要操作、重要な表示値、非同期状態、エラー状態の網羅と、lint 抑制理由の妥当性を確認するチェックリストを持たせる。Review Skill は機械検査を補完するものとし、唯一の品質ゲートにはしない。
- Web build と主要画面の smoke test
- オフライン、復帰、認証期限切れ、強制更新、OTA patch 適用のシナリオテスト
- Flutter DevTools と実機プロファイルによるフレーム落ち、メモリ、起動時間の継続計測
- 性能検証はiOS／Androidごとに、対象端末区分、build mode、測定条件、合否への利用可否を定義する。Simulator／emulatorおよびdebug modeの結果は診断証拠として扱い、実機profile／releaseの合否基準を代替しない。
- 性能計測の成果物にはplatform、端末区分とID、OS version、build mode、flavor、revision、mock service、schema version、期待／取得sample数を記録する。実行processの成功終了と完全な成果物の検証をともに満たした場合だけ計測成功とし、部分成果物や必要metricが0件のsampleは失敗または判定不能として明示する。
- FrameTiming等のruntime metricは、測定window、callbackのdrain、idle／control条件を含めて妥当性を確認する。harnessの描画負荷やemulator固有負荷が支配的な場合は、HTTP処理等の対象処理へjankやblockを帰属させない。

## 非目標

- 本番用画像認識 SDK の性能・精度評価
- すべての画面・業務機能の実装
- 計測根拠のない全面的な isolate 化
- Native／asset 変更を含む OTA patch
- Deep Link／Universal Link／App Link による業務画面への直接遷移
- クライアント側で完結する詳細な業務認可モデル
- Datadog SDK／RUM／分散traceの導入
