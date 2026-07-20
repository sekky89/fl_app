# Flutter推奨アーキテクチャとのFit & Gap分析

## 目的

`docs/concept.md`の方針を、2026年7月時点の以下の基準と比較する。

1. Flutter／Dart公式のArchitecture Guide、推奨事項、testing、performance、accessibility、Pub workspace、SwiftPM
2. 採用ライブラリ自身の公式方針、特にRiverpodとgo_router
3. Flutterの中〜大規模開発で一般的なde facto practice

本書は採用ライブラリの人気ランキングではなく、設計原則、責任境界、保守性、テスト容易性の適合度を評価する。

## 総評

`docs/concept.md`はFlutter公式の推奨アーキテクチャと高い水準で整合している。特にMVVM、UI／data分離、Repository／Service、必要時だけのUseCase、`ui/core`、immutable state、go_router、Freezed、unit／widget／integration testの組み合わせは公式推奨に近い。

初回分析では、実装前に修正した方がよい以下のgapを検出した。必須修正と推奨追記はすべて`docs/concept.md`へ反映済みであり、以降の各節は検出理由と採用した解決策を記録する。

1. nested `ProviderScope`を状態の寿命管理へ広く使う方針は、Riverpodの現在の推奨よりscope依存が強い。
2. 単方向データフロー、ViewとViewModelの対応、Repositoryがsource of truthであることは記載済みだが、更新経路の禁止規則が明示されていない。
3. Patrolを採用する一方、Flutter標準`integration_test`を基礎層として使うことが明記されていない。
4. accessibilityの詳細を保留しているため、Flutter公式がrelease前提とする最低限の基準まで先送りされている。
5. 動的route graph、永続outbox、MCP自動操作は有用な拡張だが、公式標準から外れる独自基盤であり、通常機能以上のcontract testと運用責任が必要である。

最大の設計修正点だったProvider scopeは`family + autoDispose + 明示invalidate`中心へ変更した。それ以外は方針の撤回ではなく責任境界の明文化で解消している。

## 評価記号

- **Fit**: 公式推奨または有力なde facto practiceと整合する
- **Partial**: 基本方針は整合するが、明文化または実装制約が不足する
- **Gap**: 推奨と異なる、または保守上のリスクが高く修正を推奨する
- **Extension**: 標準を超える案件固有要件。非適合ではないが独自の検証責任を持つ

## Flutter公式Architecture Guideとの比較

| 領域 | 評価 | Fit & Gap |
| --- | --- | --- |
| UI／data分離 | **Fit** | `ui`、`data`、必要時だけの`domain`は公式の二層＋optional domainと一致する。 |
| MVVM | **Fit** | View、ViewModel、Repository、Serviceの責任はFlutter公式の定義とほぼ一致する。 |
| Viewの責任 | **Fit** | Viewを描画とevent通知へ限定し、業務状態をViewModelへ置く方針は公式の「widgetへlogicを置かない」と整合する。 |
| StatefulWidget | **Fit** | 一律禁止せずController、Focus、Animation、lifecycleへ限定する方針が妥当。Stateless化自体を性能目標にしていない点もよい。 |
| ViewとViewModelの対応 | **Fit** | Page／意味のあるViewとprimary ViewModelを基本1対1とし、局所componentや大画面の分割条件も明文化した。 |
| Repository | **Fit** | source of truth、cache、error、retry、local／remote統合をRepository責務とする点が一致する。 |
| abstract Repository | **Fit** | 上位層はabstract interfaceへ依存し、Repositoryをsource of truthと状態変更の唯一の入口にした。 |
| Service | **Fit** | Serviceを原則statelessとし、camera／audio等のstateful sessionは所有scopeとdisposeを持つresource／controllerへ分離した。 |
| UseCase | **Fit** | 複数Repository、複雑、再利用される処理だけに導入し、単純UseCaseを量産しない方針は公式推奨と一致する。 |
| immutable model | **Fit** | Freezed、immutable UI State、API DTOとdomain境界は公式推奨と一致する。 |
| 単方向データフロー | **Fit** | View → ViewModel → Repository → Serviceの更新経路と、Service → Repository → ViewModel → Viewの状態経路、層の飛び越し禁止を明文化した。 |
| Commands | **Fit** | Riverpod Notifier method、immutable submission state、UiEffectをFlutter公式Command patternの実装相当として明記した。 |
| dependency injection | **Fit** | Flutter公式例は`provider` packageを挙げるが、選択は固定ではない。Riverpod providerとoverrideによるDIは原則上適合する。 |
| navigation | **Fit** | go_router採用、固定routeのtyped generation、redirect、ShellRouteは公式推奨と整合する。 |
| directory naming | **Fit** | `ui`、`ui/core`、feature配下のview_models／widgets、dataのrepositories／servicesは公式case studyに非常に近い。 |
| feature-first | **Fit** | UIはfeature-first、data／domainは責務単位のhybridであり、Flutter公式構造に近い。純粋なfeature-firstだけが標準というわけではない。 |
| shared Widget | **Fit** | `ui/core`と独立`design_system`の区別、presentational component、狭い所有範囲から昇格する方針は中〜大規模で妥当。 |
| testing | **Fit** | ViewModel／Repository／Serviceのunit、Viewのwidget、重要flowのintegration、fake／stubというtest pyramidは公式推奨と一致する。 |
| performance | **Fit** | const、Widget分割、局所watch、lazy list／sliver、DevTools計測は公式performance guidanceと一致する。 |
| localization | **Fit** | `flutter_localizations`、`intl`、`gen_l10n`、ARB、型付き参照は公式標準に沿う。 |
| offline | **Fit / Extension** | Repositoryをsource of truthとしてlocal／remoteを隠蔽する点は公式offline-first guidanceと一致する。outboxの詳細は案件固有の高度な拡張。 |

## 採用技術との比較

### Riverpod

#### Fit

- rootに一つの`ProviderScope`を置く。
- testごとに`ProviderContainer`を作成してdisposeする。
- flavor、fake、事前初期化済みdependencyをoverrideする。
- `Notifier`／`AsyncNotifier`とcode generationを使う。
- parameter付きproviderを原則auto-disposeにする。
- `ref.onDispose`でStream、Timer、Controller、cancel tokenを解放する。
- `select`と局所Consumerでrebuild範囲を絞る。

#### 検出したGap: nested ProviderScopeを寿命管理へ使いすぎる（対応済み）

Riverpod公式はscopingを高度で複雑な機能とし、将来再設計される可能性を明記している。また「画面を離れたらstateを破棄する」「画面ごとにinstanceを持つ」用途では、`family + autoDispose`を基本としている。

初回分析時のconceptにあった以下の方式は実現可能だが、Riverpodの推奨よりscopeへ強く依存していた。

- Login session、Business flow、Pageごとにnested `ProviderScope`を作る。
- scopeの破棄そのものを関連stateのdispose保証とする。
- scope overrideから依存providerを連鎖的に複製する。

この方式には次の負担がある。

- scoped providerと、それへ依存するproviderの`dependencies`宣言が必要になる。
- Dialog、Overlay、root navigator等が期待したsubtree scopeを継承しない場合がある。
- 同じ値を別subtreeでoverrideしても別instanceになり、意図しないstate分裂が起こり得る。
- route構造とDI container構造が密結合し、動的routingの複雑さと掛け算になる。

#### 推奨する修正

scopeの論理区分は維持し、Riverpodでの実装方法だけを変更する。

```text
root ProviderScope
├── App dependencies / repositories
├── sessionProvider(sessionId)             family + 明示invalidate
├── businessFlowProvider(flowInstanceId)   autoDispose family
└── pageProvider(pageInstanceId)            autoDispose family
```

- App scopeはroot provider／Repository instanceで表現する。
- Login session stateは`sessionId`付きfamilyまたは認証Repositoryのsession streamから導出し、logout時に明示invalidateする。
- Business flow stateは`flowInstanceId`付きauto-dispose familyとし、ShellRoute hostがflow中だけwatchする。Shellが外れると最後のlistenerが消えてdisposeされる。
- Page stateはroute pageがpage ID付きauto-dispose familyをwatchし、popでdisposeする。
- childへ具体的な業務dataを渡す方針は維持するが、provider familyのkeyを共有し、`extra`へmodelを入れない。
- nested `ProviderScope`を使う場合も、現在の`sessionId`／`flowInstanceId`等のcontext IDや実装差し替えの注入へ限定し、mutable state一式をoverrideしない。
- logout、flow終了時にはauto-dispose任せだけでなく、対応keyを明示invalidateして安全側に倒す。
- scoped providerを残す場合は`riverpod_lint`を導入し、dependency宣言漏れを検出する。

この修正により、利用者が求めるApp／Session／Tree／Pageという論理寿命は変えずに、Riverpodの得意なfamilyとauto-disposeへ寄せられる。

### go_router

| 項目 | 評価 | コメント |
| --- | --- | --- |
| 固定route | **Fit** | typed routeとgo_routerは公式推奨。 |
| ShellRoute | **Fit** | Business flowの親を維持する用途に適する。複数branchが必要な場合だけStatefulShellRouteを使う判断も妥当。 |
| 動的routing table | **Extension** | go_routerはrouting tableの動的更新をサポートするが、一般的なアプリより複雑で、Flutter公式Architecture Guideの標準patternではない。 |
| server駆動graph | **Extension** | static screen registry、schema version、validator、session中immutable snapshotという制約は適切。 |
| route parameter | **Fit** | path／queryはIDと表示条件、業務dataはstate層という分離は妥当。 |
| unknown route | **Partial** | 開発時fail-fast、releaseで現在画面維持は合理的。`onException`等の最終guardとtelemetry contractを具体化する必要がある。 |

動的graphは採用可能だが、go_router更新時の回帰riskが通常構成より高い。go_routerのversion更新時には、graph再構築、ShellRoute、back、redirect、logout破棄を重点contract testの対象にする。

### Pub workspace／package分割

Pub workspaceはDart公式のmonorepo機能であり、単一dependency resolutionとanalyzer context削減の利点がある。conceptの採用は適合する。

一方、`app_core`、`api_client`、`auth`、`design_system`、`image_recognition`を初日からすべて独立packageにすると、公開API、code generation、CI、dependency graphの管理costが先行する。conceptが「独立した責務、test境界、再利用性がある単位だけ」と制限しているため、方針上は問題ない。

推奨は次の順序である。

1. appと`design_system`／native SDK adapter等、明確な境界だけから開始する。
2. API生成や認証を独立test／差し替えする必要が生じた時点でpackage化する。
3. `app_core`を何でも置くcommon packageにしない。
4. mise taskで十分ならMelosを追加しない。Pub workspace自体がdependency resolutionを担うため、task runner重複を避ける。

### Swift Package Manager

Flutter 3.44ではSwiftPMがiOS／macOS native dependency管理の標準となり、デフォルトで有効であるため、conceptのSwiftPM優先は公式方針と一致する。

ただしFlutterはSwiftPM非対応pluginがあるとCocoaPodsへfallbackできる。iOS `Podfile`を持たない方針を維持するなら、次を採用条件にする必要がある。

- すべてのiOS pluginがSwiftPM対応していることをdependency更新ごとにCIで確認する。
- flavorごとのSchemeにFlutter framework prepare pre-actionが入っていることを確認する。
- SwiftPM非対応pluginが必要になった場合は、plugin変更またはCocoaPods再導入を明示的なarchitecture decisionとする。

## De facto practiceとの比較

### Fitしている点

- Riverpod＋code generation、Freezed、json_serializableによる型付きstate／model。
- go_router、Dio、Driftをadapter／Repository境界へ閉じ込める。
- UIをfeature単位、共有基盤をlayer／package単位にするhybrid structure。
- design token、primitive、app composite、feature Widgetというdesign system階層。
- dev／stg／prod flavor、GitHub Actions、Fastlane、Crashlytics。
- unit／widget中心、重要native flowだけintegration／Patrolとするtest pyramid。
- custom lintとarchitecture testによるimport boundary、automation ID、直接API利用の制約。
- large listのlazy build、局所rebuild、実機profileを判断根拠にする。
- 本番SDKをinterfaceで隔離し、Web／testではstubを使う。

### 意図的に異なる点

| 項目 | de factoとの違い | 判断 |
| --- | --- | --- |
| state management | Flutter公式例はProvider／ChangeNotifier、VGVはBlocをよく使う | Riverpodは十分一般的で、変更不要。原則への適合を優先する。 |
| directory | VGV等は純粋なfolder-by-featureを採る例が多い | Flutter公式寄りのhybridは妥当。data／domainが巨大化した領域だけpackage／feature境界を再検討する。 |
| toolchain | Git、FVM、Melosが一般的で、jj／mise／fnoxは少数派 | 技術的問題ではないがonboarding risk。README、CI、IDE連携、障害時fallbackを整備する。 |
| debug secret logging | 一般にはdebugでもtoken／headerをmaskする | 明示的な案件判断だが高risk。外部転送禁止、CI fixture限定、release artifact検査を機械化する。 |
| dynamic route graph | static route＋feature flagが一般的 | 業務要件上必要なら妥当。独自基盤としてschema／validator／contract testを必須にする。 |
| outbox | 単純アプリはonline前提または既成offline frameworkを使う | 更新要求だけをDriftへ保存する設計は要件へ合う。Redux全体永続化より責任範囲が明確。 |
| OTA | Store releaseのみが標準、ShorebirdはFlutter固有の選択肢 | 後付け方針とadapter境界は妥当。初期architectureをOTA都合で複雑化しない。 |
| MCP automation | 通常のCI品質ゲートではまだ一般的でない | 探索補助に限定し、再現すべきflowをPatrolへ移す方針なら問題ない。 |

## 品質・運用面のGap

### 1. Flutter標準integration_testを基礎として明記する（対応済み）

Patrolはnative操作を補完するが、Flutter公式の標準runnerは`integration_test`である。Patrolだけにtest起動とapp bootstrapを依存させず、次の層を維持する。

- pure Dart unit test
- Flutter widget test
- Flutter `integration_test`互換のapp bootstrap／基本smoke test
- native操作が必要なscenarioをPatrolで拡張
- Marionette／MCPは探索、診断、test候補発見

これによりPatrolやMCPを変更しても、Flutter標準toolingで主要flowを実行できる。

### 2. Accessibilityの最低基準は保留しない（対応済み）

デザイン詳細をデザイナー検討とすること自体は妥当だが、Flutter公式はrelease checklistとしてscreen reader、contrast、48x48 tap target、大きなtext scale、error guidance等を推奨している。

少なくとも以下は初期のtechnical baselineにする。

- Material標準componentのSemanticsを壊さない。
- 主要操作をVoiceOver／TalkBackから識別・実行できる。
- tap targetは原則48x48以上。
- text／display scaleを上げても主要操作を失わない。
- 色だけで状態を伝えない。
- Form errorに修正可能な案内を表示する。

最終的なcontrast値、読み上げ順、keyboard操作、motion低減等はデザイン工程で上書き・拡張できる。

### 3. Test coverage方針

Flutter公式はunit／widgetを多く、重要flowをintegration testで覆うことを推奨する。VGVは100% coverageを強く掲げるが、これはFlutter公式必須条件ではない。

本プロジェクトでは一律100%より、次をgateにする方が適する。

- ViewModel、Repository、Service、UseCase、validator、retry、outboxは原則branchを含めtestする。
- generated code、単純DTO、platform boilerplateはcoverage分母から除外可能にする。
- coverage低下をCIで可視化し、重要境界の未testをReview Skillで確認する。
- 数値目標を置く場合は、初期実測後にpackage／layer別で設定する。

### 4. Responsive／adaptive UI（対応済み）

mobile中心でもiPhone／iPad、Android phone／tablet、分割画面、回転、text scaleの差は残る。Web専用UXを作らない方針とは別に、mobileの画面幅と入力方式への最低対応を定義する必要がある。

- 固定pixel幅を前提にしない。
- safe area、keyboard、rotation、split viewを主要Formとscanner画面で確認する。
- compact／medium等のlayout breakpointをdesign system側へ集約する。
- Webは同じresponsive primitiveがcompile／smoke動作する範囲に留める。

### 5. Dependency governance（対応済み）

plugin選定条件はあるが、継続更新の仕組みが不足している。

- DependabotまたはRenovateでpub、GitHub Actions、Bundler、Gradle、SwiftPMを監視する。
- native plugin更新時は最低OS、SPM、Privacy Manifest、権限、license、binary sizeを確認する。
- Riverpod、go_router、Flutter、Shorebird、Driftの更新はarchitecture contract testを実行する。
- major updateは自動mergeせず、migration noteとrelease buildを確認する。

### 6. Architecture Decision Record（対応済み）

dynamic routing、Riverpod scope、debug secret logging、outbox、SwiftPM only、OTA後付けは一般的なdefaultから外れる判断を含む。`docs/concept.md`だけでなく、小さなADRへ「背景、選択、却下案、影響、再評価条件」を残すと、将来の変更理由を追跡しやすい。

## `docs/concept.md`への反映結果

以下は2026年7月19日に`docs/concept.md`へ反映済みである。

### 必須修正

1. [x] Provider scope節を`family + autoDispose`中心へ修正し、nested scopeはcontext ID／実装注入へ限定する。
2. [x] logout／flow終了時は対応familyを明示invalidateする。
3. [x] 単方向データフローの更新経路と、層を飛び越す更新の禁止を明記する。
4. [x] Patrolの基礎にFlutter標準`integration_test`を置く。

### 推奨追記

5. [x] Riverpod Notifier method＋stateをFlutter公式Command patternの実装相当として位置付ける。
6. [x] ViewとViewModelの基本対応単位をPage／View単位で定義する。
7. [x] Repositoryはabstract interfaceを公開し、source of truthとして状態変更の唯一の入口になることを明記する。
8. [x] Serviceは原則statelessとし、camera／audio等のstateful sessionはscope付きresource／controllerとして所有者とdisposeを明示する。
9. [x] accessibilityの最低technical baselineを初期要件へ戻す。
10. [x] mobileのresponsive／adaptive最低基準を追加する。
11. [x] `riverpod_lint`とdependency governanceを品質ゲートへ追加する。
12. [x] 独自性の高い判断をADRへ残す方針を追加する。

## 最終判断

全面的なarchitecture変更は不要である。Flutter公式の推奨へかなり近く、feature-firstかlayer-firstかを理由に構成を作り直す必要もない。

実装前に修正すべき中心はRiverpodのlifecycle表現である。論理的なApp／Session／Business flow／Page scopeは維持しつつ、mutable stateをnested containerへ閉じ込める設計から、typed IDをkeyにした`family + autoDispose + 明示invalidate`へ寄せるのが最もfitがよい。

その上で、単方向データフロー、Command相当、abstract Repository、標準integration_test、最低accessibilityを明文化すれば、公式推奨と案件固有要件を無理なく両立できる。

## 参考資料

### Flutter／Dart公式

- [Flutter: Guide to app architecture](https://docs.flutter.dev/app-architecture/guide)
- [Flutter: Architecture recommendations and resources](https://docs.flutter.dev/app-architecture/recommendations)
- [Flutter: Offline-first support](https://docs.flutter.dev/app-architecture/design-patterns/offline-first)
- [Flutter: Testing overview](https://docs.flutter.dev/testing/overview)
- [Flutter: Integration tests](https://docs.flutter.dev/testing/integration-tests)
- [Flutter: Performance best practices](https://docs.flutter.dev/perf/best-practices)
- [Flutter: Accessibility](https://docs.flutter.dev/ui/accessibility)
- [Flutter: Swift Package Manager for app developers](https://docs.flutter.dev/packages-and-plugins/swift-package-manager/for-app-developers)
- [Dart: Pub workspaces](https://dart.dev/tools/pub/workspaces)

### 採用技術／de facto practice

- [Riverpod: Scoping providers](https://riverpod.dev/docs/concepts2/scoping)
- [Riverpod: Provider vs Riverpod](https://riverpod.dev/docs/from_provider/provider_vs_riverpod)
- [Riverpod: About code generation](https://riverpod.dev/docs/concepts/about_code_generation)
- [go_router package](https://pub.dev/packages/go_router)
- [Very Good CLI: Core project structure](https://cli.vgv.dev/docs/templates/core)
- [Very Good Ventures: Scalable Flutter applications](https://www.verygood.ventures/blog/scalable-best-practices)
