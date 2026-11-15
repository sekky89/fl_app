# Flutterへの適用規約

この文書はこのリポジトリの採用設定と固有の制約を定める。共通の設計方針は[設計・開発ガイド](../guidelines/README.md)、文書全体の入口は[concept.md](../concept.md)を参照する。

## 多言語化／日時／数値

### 多言語化

- 多言語化は初期要件とし、画面実装の開始時点からFlutter標準の`flutter_localizations`、`intl`、`gen_l10n`を導入する。初期対応言語は日本語`ja`と英語`en`とし、未対応言語に対するfallbackは英語とする。
- Flutter 3.50以降のUI package分割に従い、Material／Cupertino Widgetは`material_ui`／`cupertino_ui`からimportする。Material Widget向けlocalization delegateは`lib/l10n/app_localizations_delegates.dart`で生成app delegateと`GlobalMaterialLocalizations.delegates`を合成し、生成`AppLocalizations.localizationsDelegates`を直接使用しない（[ADR 0096](../adr/0096-adopt-split-flutter-ui-packages.md)）。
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
│   │       ├── stores/                # 独立したロード・継続処理等が必要な場合だけ
│   │       │   └── <responsibility>/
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
- 独立した`usecase`層は設けない。画面の取得・更新・再試行はScreen ViewModel／StoreがRepository契約を利用して実行する。検品データの事前ロード等は具体的な責務のStoreへ切り出せる。Flow全体を所有するStoreは必須にせず、route引数で足りる値の受け渡しにはStoreを作らない。認証前・認証後の共有actionはApp／Session Storeが所有する。詳細はADR 0089に従う。
- `app/config`: flavorから解決した環境設定とアプリ設定の型、およびbuild値を読み込むplatform loaderを配置する。独立したトップレベルの`config`／`bootstrap`層は設けない。
- `routing`: route定義、redirect、ShellRoute、providerをwatchするlifecycle hostと終了処理を配置する。
- `ui`: Flutter公式の構成に合わせ、feature単位でView、ViewModel、UI Stateを近接させる。
- `ui/core`: 同一アプリの複数featureで使用するWidgetとThemeを配置する。別アプリでも再利用する要素は `design_system`へ昇格する。
- `domain`: 業務領域または上位層が利用する技術契約の単位に、業務モデル、pureなpolicy、抽象Repository／Serviceを配置する。Flutter、Riverpod、infrastructure実装、Storeへ依存させない。
- `infrastructure`: data source、外部SDK adapterまたは業務領域単位のディレクトリに、statelessなRepository実装、Service、Storage、API DTOを配置する。Repositoryは上位層とdata accessの境界、Service／adapterは外部システムとの接続、Storageは永続状態の所有を担当する。`repositories`／`services`／`models`だけで全領域を横断する巨大な分類ディレクトリにはしない。
- `packages`: アプリから独立してテスト・再利用できる境界を置く。packageの公開APIは `lib/<package_name>.dart` など明示したexportに限定する。`design_system`は`material_ui`／`cupertino_ui`を通常依存として利用できるが、Widgetbookはdev dependencyに限定する（[ADR 0096](../adr/0096-adopt-split-flutter-ui-packages.md)）。
- `tools`: コード生成、検証、CI補助など、アプリ本体へ含めない開発toolを集約する。汎用checkは`tools/checks`のBun／TypeScript projectで所有し、tsgoで型検査、Biomeでlint／formatする。Flutter／Dart toolchainに密接なlauncherは`tools/dart`、OpenAPI生成設定は`tools/openapi`に置き、rootに`tool`／`tooling`を併設しない。
- repository rootの`pubspec.yaml`はbusiness appとworkspace定義を兼ねる。単一アプリを`apps/`へ一段深く置くためだけのwrapper packageは作らない。
- UIはfeature単位、infrastructure／domainは共有される型・責務単位とするハイブリッド構成を採用する。
- 大規模化して独立した所有・テスト・再利用境界が必要になった業務領域だけをworkspace packageへ昇格する。
- feature間連携は型付きのルーティングパラメータとdomainのRepository契約を基本とし、UI feature同士の相互importと循環依存を禁止する。共有Storeは具体的な共有要件がある場合だけ設ける。共有状態の参照依存は短い寿命から長い寿命への一方向とし、App／Session Storeから責務別Store／Screen ownerへ依存させない。Repository契約は`domain`、実装は`infrastructure`に置き、ViewModel／Storeからinfrastructure実装へ依存させない。
- `lib`内のtop-level layer間importは、architecture validatorが所有する許可依存グラフを正本として検査する。禁止edgeの個別列挙ではなく、同一layerまたは明示的に許可したtargetだけを受け入れ、新しいlayerまたはedgeは責務と失敗形態を確認してgraphとrule testを同時に更新する。
- `utils`、`helpers`、`common`のような所有者不明の大規模ディレクトリを作らず、責務と利用範囲が分かる場所へ配置する。

## アーキテクチャ

共通の責務分担は[アーキテクチャ](../guidelines/architecture.md)、画面の分担は[UI設計](../guidelines/ui-design.md)に従う。このアプリではMVVMを採用し、クライアントに独立したUseCase層を設けない。

- Viewは原則StatelessWidget／ConsumerWidget、画面の状態は生成ViewModelとFreezed Stateで表す。
- Screen ViewModelはdomainのRepository契約を直接利用できる。責務別Storeを利用する場合も最小のInterfaceを境界にする。
- production providerは`@riverpod`／`@Riverpod`から生成し、手書きのProvider／NotifierProvider等は使わない。
- ViewModelは生成された`_$ViewModel`を継承するNotifier／AsyncNotifierを基本とし、公開StateはFreezedで生成する。ViewModel providerやclass-based Stateを手書きする例外は設けない。
- 業務dataを返すFutureProvider／StreamProviderを、RepositoryやViewModelの代替として増やさない。Dependency providerと可変状態のownerを区別する。
- camera・画像認識・audio等の状態を持つnative sessionは、原則statelessなService本体からresource／controllerへ分け、所有scopeと生成・停止・disposeを明示する。
- Repositoryの実装選択は`app/composition/<responsibility>`、外部型の変換はinfrastructureに置く。
- 画面のownerは`ui/<feature>/screens/<screen>`、責務別Storeは`ui/<feature>/stores/<responsibility>`へ置く。既存の`flow`配置は移行対象とする。
- providerはDI用と可変状態のownerを区別する。Repositoryを可変cacheや購読snapshotのownerにしない。
- ViewからRepository／Service／Storageへ直接アクセスしない。App／Sessionから画面・責務別Storeへ参照しない。

画面の独立性と事前ロードの方針はADR 0089、Interface境界はADR 0090、純粋な判断の検証はADR 0091に記録した。採用方針と既存実装の移行状態は[品質・移行状況](quality.md)で区別する。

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

画面の一般原則は[UI設計](../guidelines/ui-design.md)、論理操作と重複送信の分担は[API設計](../guidelines/api-design.md)に従う。送信中のsubmission stateとbuttonの非活性化を維持する。
- 初期の業務画面は入力項目が少ないため、`reactive_forms`、`flutter_form_builder`等の包括的なform libraryを導入せず、Flutter標準の`Form`／`FormField`／入力WidgetとRiverpod ViewModelの型付きForm Stateを使用する。動的な項目追加、深いFormArray、複雑なcross-field依存、非同期validationが多数の画面で反復する段階になった場合に再評価する。
- Form Stateは少なくとも各項目の型付きvalue／error code／dirty、form全体の`isDirty`／`isValid`、submission stateを保持する。`TextEditingController`、`FocusNode`、`ScrollController`等のFlutter objectはScreenローカルで管理し、ViewModelへ保持させない。
- client validationは利用者が入力を開始した後、入力変更のたびに実行して表示へ反映する。初期表示直後から未入力errorを一斉表示せず、編集された項目または送信操作後の項目を対象とする。
- 必須、形式、文字数、値域、項目間整合等の即時計算可能な規則はclientで検証し、同じ制約をserverでも検証する。client validationは操作支援、server validationは最終的な正当性保証とし、clientを通過したことをserverが信頼する前提にしない。
- 入力中にserverへ問い合わせる非同期validationは、業務上必要な重複確認等に限定し、debounce、古いrequestのcancel／結果無視、loading表示を設ける。通常のserver validationは送信時に行う。
- client／serverのvalidation結果は共通の型付きfield IDとerror codeへ正規化し、現在localeの文言へViewで変換する。特定項目へ対応しない業務error／通信errorはform全体のerror領域へ表示し、server message文字列だけで項目を特定しない。
- scanner、選択Dialog、手入力等の入力経路は、同じViewModelのfield更新methodを経由してdirty判定とvalidationを実行する。入力経路ごとに別のform stateを持たない。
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

- 業務を横断して共有する状態とactionの所有境界の正式名称は`Session`とし、`Session scope`／`Session Store`を用いる。実装上も`SessionStore`等へ命名を揃える。認証は開始・終了条件として扱い、責務は業務共通と説明する。旧名からの移行対象と既存API契約の扱いは[ADR 0083](../adr/0083-session-scope-naming.md)に従う。
- アプリ起動時にroot `ProviderScope`を1つ構築し、App scopeとしてアプリ終了まで維持する。
- 画面の業務stateとactionはScreen ViewModel／Storeを基本ownerとする。認証前の共有stateはApp Store、業務共通のcontextとsession snapshotはSession Store、独立したロード・保持や継続操作のstateは責務別Storeが所有する。同じ寿命・業務責務のstateを重複させない。platform localeやWidget／native resourceのlifecycle状態はそれぞれの通知元と寿命に従う。
- `ProviderContainer`を直接作るのは、unit test、Dart-only entrypoint、UIツリーから独立した処理など、状態コンテナを分離する明確な理由がある場合に限定する。
- App、Session、Business flow、Screenというscope名は業務上の論理的な寿命を表し、それぞれにmutable stateを保持するnested `ProviderScope`／`ProviderContainer`を必ず作ることを意味しない。
- SessionとBusiness flowはそれぞれ同時に1つだけ存在する。短命stateは生成auto-dispose providerを基本とし、route subtreeのhostが必要な期間watchする。寿命を表すだけのUUIDやID keyed familyは作らない。同一screenも原則1つとし、共通のScreen ownerを分離する必要がある場合は安定した画面種別をkeyにする。
- nested `ProviderScope`は、現在のcontext ID、flavor／stub／事前初期化済み実装の注入など、明確なsubtree差が必要な場合に限定する。mutableなViewModel／業務state一式をoverrideして寿命管理する用途には使用しない。
- familyのkeyは型付きのimmutable valueとし、安定した`==`／`hashCode`を持たせる。業務model全体や可変collectionをkeyへ使用しない。
- provider定義は巨大な共通ファイルへ集約せず、状態または依存を所有するfeature／packageの近くに置く。
- mutableな業務・画面stateを所有できるproviderは、責務と寿命を明示したViewModelまたはScreen／Session Storeと、責務・寿命を明示した業務Storeに限定する。基盤objectの内部状態や資源は業務stateと区別し、依存注入providerとstate owner providerを命名・配置・reviewで混同しない。
- `app/composition/<responsibility>`には、環境設定、事前初期化済みSDK、Repository実装の結線など、composition rootとして必要なDependency providerだけを責務単位で置く。mutable state owner、Widget、外部SDKの具象adapterを置かず、巨大な単一providerディレクトリへ戻さない。
- Screen state ownerは`ui/<feature>/screens/<screen>`、検品等の独立したロード・保持を担う責務別Storeは`ui/<feature>/stores/<responsibility>`へ配置する。既存の`flow`配置は移行対象とし、新しいStoreのためにFlow全体のownerを追加しない。認証前／認証後の共有Storeは`app/<responsibility>`へ置き、App全体のUI表現だけを`ui/core`へ置ける。Repository実装、外部SDK等の実装選択を行うproviderは`app/composition/<responsibility>`へ置き、独立package自身がruntime instanceを所有する場合だけそのpackageへ配置する。所有寿命を隠す汎用`view_models`ディレクトリへstate ownerを置かない。

### 責務別Storeの保持

事前ロードの開始・引継ぎ・中断は[UI設計](../guidelines/ui-design.md)に従う。Riverpodでは、先行ロード元と対象画面を含む最小のroute host等が必要な期間watchし、auto-disposeの途切れによる破棄・重複取得を防ぐ。App scopeや無期限keepAliveへ昇格させない。

### 基盤providerの分割とDI

- 同じ寿命・同じ業務責務の可変stateは一つのStoreへ集約する。一方、基盤Dependency providerは独立した所有・提供の必要性を持つ単位で定義する。Scopeは保持期間、providerは提供・所有の単位であり、一対一ではない。App／Session／Flowに複数のDependency providerが存在してよい。
- 基盤providerの新設には、(1)責務が一つに定まり業務stateの正本を持たない、(2)実際のinstance共有・環境差し替え・非同期初期化・独立した取消や解放等の必要性がある、(3)生成・保持・再生成・解放条件と所有者を明示できる、(4)既存ownerで満たせない理由があり接続・設定・購読等の所有責任が重複しない、の全条件を要求する。将来の再利用の可能性やclassの数だけを理由に分割しない。
- 独立した契約を持たない補助objectはowner内部で構築する。転送・再公開・単なるプロパティ取り出しだけのproviderを追加しない。画面向けの必要な契約、実際に差し替える依存、観測範囲を限定する導出はそれぞれの必要性で判断する。Dio・interceptor・生成clientが一つの接続単位ならまとめて所有でき、独立した`dioProvider`を必須としない。
- Repositoryはstatelessとし、composition providerがService／API client／接続factory等を注入する。Repositoryへ`Ref`やprovider自体を渡さず、domain契約へDio／生成client型を公開しない。Screen ViewModel／StoreとApp／Session／責務別Storeは結線済みのRepository契約を利用し、DioやRepository実装を自ら生成しない。
- 基盤instanceがSession情報に依存することと、その寿命がSessionと一致することは別とする。設定反映とinstance再生成の条件を分け、接続の解放と各Session／Flowのrequest取消を区別する。App寿命のGoRouterがSessionのsnapshotからrouting configを更新する場合も、Sessionの業務stateの正本を複製しない。詳細と現実装の経路は[ADR 0085](../adr/0085-infrastructure-provider-ownership.md)に従う。

### 寿命

- providerの論理的な寿命を、App scope、Session scope、Business flow（Tree）scope、Screen scopeの4段階に分ける。
- App scopeには、環境設定、Router、認証Repository、HTTP client、DB、監視、SDK基盤など、未ログイン時を含めアプリ全体で共有する依存を置く。
- 画面を離れてもアプリプロセスの終了まで保持したいFilter条件などは、所有者とキーを明示したApp scopeの状態として保持できる。ただし、ユーザー固有の条件はSession scopeを優先し、App scopeへ置く場合もlogout／ユーザー切替時の初期化またはユーザーごとの分離を必須とする。
- Filter条件は一律にApp scopeへ集約せず、Screen内だけならScreen scope、同一業務内ならBusiness flow scope、再ログインまで共有するならSession scope、未ログイン状態を含めアプリ全体で共有する場合だけApp scopeとする。
- App scopeはメモリ上でアプリプロセス中に維持される寿命を表す。App scopeのFilter条件はShared PreferencesやDBへ永続化せず、プロセス終了・アプリ再起動時に初期値へ戻す。
- Session scopeは単一のSession Storeとしてcurrent user、権限、メニュー、ユーザー依存のメモリstate等を保持する。認証前のApp Storeとは別の所有者とし、App Storeの認証状態への依存が変わった時点で前sessionのstateを無効化する。App Storeは維持して未認証へ戻し、終了処理中の再認証を抑止する。旧Storeの非同期結果は破棄後に反映しない。
- Business flow scopeはメニューから業務へ入って業務Shellを離れるまでの論理的な寿命とする。route subtreeの存在だけではFlow Storeを作らず、責務別Storeが画面より長い保持を必要とする場合だけ、その最小のroute hostがauto-dispose providerをwatchし、flow exit・logout／認証期限切れで破棄する。stateのないmarker providerは作らない。route外所有のstateだけは終了確定後に明示的にinvalidateする。
- Screen scopeは画面ごとのauto-dispose providerで、取得snapshot、draft、更新状態、論理リクエストID、検索・選択状態を保持する。型付きroute入力がデータ取得を決める場合はそれをimmutableなfamily引数にできる。寿命専用UUIDは作らない。同じ画面の異なる対象を共有ownerへ混在させず、route入力変更時の再取得・破棄を明示する。screen pop後に最後のlistenerが外れた時にdisposeする。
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
- 責務別Storeの保持が必要な場合だけ、対象画面と事前ロード元を含む最小のroute host等のownerがproviderをwatchする。業務全体を保持するFlow providerは必須にしない。Storeのない業務はScreenのproviderだけで成立させる。別flowを既存flowへpushして同時保持することは許可せず、業務dataをApp stateへ退避して延命しない。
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
- providerの状態遷移は`ProviderObserver`で観測可能にする。debugのローカルTalkerログでは状態値も記録し、release telemetryには状態値を送らない。

### テスト

- unit testごとに独立した`ProviderContainer`を作成し、test終了時にdisposeする。
- Repository、責務別Store、clock、UUID、環境設定、外部SDKはInterface等の契約単位で注入・差し替え可能にする。production実装を起動せず、テストダブルから状態・結果・非同期完了を制御できるようにする。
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

引数、通常のpop、復帰時の再取得は[UI設計](../guidelines/ui-design.md)に従う。引数は型付きpath／query parameterを基本とし、routeの`extra`や任意のMapに業務Model・draftを渡さない。以降はこのアプリのroute構成と制約を定める。

- 業務ルートの path、親子関係、遷移可能な画面構成、メニューからの遷移先は、Login 後にロードするデータに基づいて可変とする。
- アプリが実装済みの画面と builder は screen ID をキーとする静的 registry へ登録し、ロードデータから任意の Dart コードや未知の Widget を生成しない。ロードデータは registry 上の画面を組み合わせて route graph を構築するために使用する。
- 現行セッション契約のschema versionは2とし、workflowは順序付きstepsでstep ID、screen ID、route ID、titleを宣言する。業務ルートは親子関係に沿って組み立てるが、workflowごとのFlow Storeは必須にしない。Hostは共有Storeが必要な場合だけ保持を担当する。商品・伝票等はIDや小さな型付き選択条件をルーティングパラメータで渡し、遷移先がRepositoryから必要な情報を取得する。状態所有と引数の方針はADR 0089に従う。
- route設定データはschema versionを持ち、アプリが対応するversionだけを受け入れる。route ID、screen ID、path、親子関係、表示方法、scope種別などの具体的なschemaは設計工程で定義する。
- 動的なroute graphは`GoRouter.routingConfig`と`RoutingConfig`で固定ルートと同じRouter配下へ反映する。必要なShellRouteを構築し、責務別Storeの保持が必要な場合だけそれをwatchするlifecycle hostを設ける。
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

値変換の配置は[データ設計](../guidelines/data-design.md)に従う。ここではDartの型と生成方法を定める。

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
