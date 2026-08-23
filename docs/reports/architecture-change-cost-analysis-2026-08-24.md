# アーキテクチャ変更コスト分析（2026-08-24）

## 結論

このPoCの現在の境界は、機能追加を局所化し、契約変更をコンパイラまたは生成差分へ変換する方向では有効である。一方、静的import graphから得る「下流file数」は安全側に広く、実際の修正箇所や必要test数をそのまま表す値ではない。特にdesign tokenとOpenAPIは、Dart import graphだけでは変更コストを正確に選別できない。

変更コストを下げるために新しい共通runnerや独自DSLを追加する必要はない。既存の`mise` taskを公開入口とし、architecture validator、analyzer、生成差分check、契約に対応するfocused test、補助的なchange-impact reportを組み合わせればよい。change-impactは「変更を保証する仕組み」ではなく、確認漏れを減らす保守的な候補提示として扱う。

独自実装のうち、Repository／UseCase全methodの入出力を記録する`DevelopmentTrace`と、runtime未使用のOpenAPI Generator比較clientは、得られる保証より生成・依存・変更面積が大きかったため撤去した。前者の契約保証はunit／contract testへ、後者のAPI契約保証はOpenAPI、`swagger_parser`生成差分、adapter contractへ戻した。

なお、offline／outboxはユーザー判断により今回の**追加検証対象外**である。既存実装や既存回帰testの妥当性を否定するものではなく、この分析の追加実験と優先順位から外したという意味である。

## 位置づけと情報の区別

`/Users/sekky/Downloads/ARCHITECTURE_REFACTORING_PLAN.md`は別アプリの分析結果であり、今回のリポジトリへの指示またはsource of truthではない。本レポートでは、同計画が重視する変更footprint、依存境界、Golden、Semantics、影響範囲可視化、AI開発基盤を**比較観点**としてのみ使用した。採否はこのリポジトリの`docs/concept.md`、実装、実測結果から判断した。

本レポートでは次を区別する。

- **事実**: repository diff、tool出力、test結果、host上の計測値から確認したもの
- **推論**: 事実から導いた設計・運用上の解釈。将来の変更時間を直接予測する値ではない
- **制約**: isolated workspaceやmacOS host上のPoCであり、チームのreview待ち、CI queue、実機QA、外部service統合の時間を含まない

## 現在のリポジトリ規模

`main`のrevision `7fab292f`を対象に、`lib`、`test`、`integration_test`、`apps`、`packages`、`tools/dart`以下のDart sourceを物理行数で測定した。空行とcommentを含むため、設計複雑度や実装時間そのものを表す値ではない。生成物はgenerated marker、`.g.dart`／`.freezed.dart`、API client生成directoryで分類した。

| 区分 | Dart files | 物理行数 | 全Dart行に対する比率 |
| --- | ---: | ---: | ---: |
| handwritten production | 197 | 20,631 | 30.6% |
| test／test support | 112 | 11,928 | 17.7% |
| repository tooling | 9 | 1,626 | 2.4% |
| generated | 157 | 33,312 | 49.4% |
| **合計** | **475** | **67,497** | **100%** |

生成物を除く人手保守対象は318 files／34,185行である。testは388個の静的な`test`／`testWidgets`宣言を107 filesに持ち、test行数はhandwritten productionの57.8%に相当する。parameterized testやgroup内展開があるため、実行時case数とは一致しない。

| 所有領域 | handwritten | generated | test |
| --- | ---: | ---: | ---: |
| root business app | 150 files／16,001行 | 61 files／23,076行 | 96 files／10,225行 |
| `apps/widgetbook` | 4／112 | 1／57 | 3／621 |
| `packages/design_system` | 29／3,819 | 1／317 | 8／395 |
| `packages/api_client` | 1／1 | 94／9,862 | 1／217 |
| `packages/api_runtime` | 6／415 | 0／0 | 3／304 |
| `packages/image_recognition` | 7／283 | 0／0 | 1／166 |

規模判断では67,497行をそのまま保守量とみなさない。特にAPI clientは94 files／9,862行が生成物であり、変更コストは生成行数よりOpenAPI、adapter、fixture、contract testの手書き差分で評価する。現在のpackage数はrootを含め6で、追加package分割やMelos導入を規模だけから正当化する状態ではない。

## 評価方法

変更パターンを一種類の行数で評価せず、次の観点を組み合わせた。

1. handwritten／generatedの実diffと変更file数
2. Dart import graph上のtransitive downstream、module、package、test候補
3. analyzerが変更漏れをfail-closedで示すか
4. code generationが必要な範囲と生成差分の収束性
5. 最小のfocused testで契約を確認できるか
6. 中央fileやschema等、import graph外の波及規則が必要か

`downstream per changed Dart`は比較用の増幅指標であり、すべてのfileを修正またはtestすべきという意味ではない。barrel、composition root、共通tokenでは過大評価し、OpenAPIのような非Dart sourceでは過小評価し得る。

## 変更パターン別の実測

| パターン | 事実 | 検出・検証の結果 | 推論 | 制約 |
| --- | --- | --- | --- | --- |
| 新機能追加: Validation Lab | 16 files、`+401/-3`行 | feature、provider／composition、route、Semantics、testを縦に追加 | 新機能の変更は中央巨大fileへ集約されず、feature境界に概ね局所化できる | 小規模なdev限定機能であり、本番業務flowの平均を示さない |
| ViewModel Stateへfield追加 | 変更前の推定はdownstream 73 files、16 modules、26 tests、増幅73.0 | raw cold生成は77秒・575 outputs・39-file diff。既存の正規化を通すと2-file diffへ収束し、focused ViewModel test 13件が成功 | 実修正は局所的だが、生成後formatとの不一致が差分を人工的に拡大していた。後段formatを廃止しgenerator出力を正本にする判断を支持する | isolated workspaceのcold実行。analyze約45秒、focused test約22秒は高負荷host上の参考値 |
| domain enumへcase追加 | downstream 85 files、20 modules、31 tests、増幅85.0 | analyzerが未対応のexhaustive switch 1箇所を失敗として検出 | 閉じた状態をenum／sealed型で表すと、広い影響候補を人手で読む前に必要修正を1箇所へ絞れる | caseに新しいdata／behaviorが伴う変更では、test fixtureやUI契約の追加が別途必要 |
| design token rename | downstream 118 files、20 modules、3 packages、40 tests。実際のhandwritten consumerは27 paths、analyzerは174 diagnostics | compile errorでrename漏れは検出できた | 中央token変更は広域変更であり、graphは注意喚起にはなるが、174 diagnosticsはcascadeを含み概念的修正数を過大表示する | 視覚的妥当性はanalyzerでは証明できず、選択的Goldenまたは目視reviewが必要 |
| OpenAPI optional field追加 | 初期change-impactはdownstream 0、test候補0 | `api:validate`は成功したが、Dart graphだけではschema→generator→adapterの依存を追えなかった。既存change-impactへOpenAPI path専用のtask mappingを追加 | schema変更はimport graphではなく、構造検証、生成差分、client／mock／adapter contractの一組で選ぶ必要がある | optional field一例のみ。意味的な200／202差、idempotency、error分類はfixture／contract testが必要 |
| 画面追加 | 15 files、`+676/-2`。手書き9 files／`+224/-2`、生成6 files／`+452`。既存変更7、新規8 | typed fixed route、Page scope ViewModel、l10n、全動的表示／actionのSemantics、route／widget testを追加。focused test、analyze、architecture、l10nは成功 | 画面単体でもroute、l10n、生成、Semanticsを含むためfile数は増えるが、業務Repository／UseCaseを伴わないUI追加の手書き量は224行に収まった | downstream 91 files、21 modules、35 testsはl10n生成物と中央routerを起点にした保守的な上限で、91 filesの修正を意味しない。cold生成は二重起動競合のため除外 |
| UseCase追加 | 3 files、`+570`。手書き2 files／265行、Freezed生成1 file／305行 | 既存RepositoryとGatewayを協調し、成功、stale reject、Repository failureのplain unit test 3件、analyze、architectureが成功。downstream 0、impacted test 1 | shared／multi-Repository orchestrationはfeature内に局所化できる。一方、UseCaseごとに独自draft／outcome／failure型を増やすと、追加時点で契約記述量が実処理を上回り得る | 実験用に型を完全に閉じた結果であり、既存domain request／resultを再利用できる実案件では小さくなる。競合したcold生成555.93秒は代表値から除外 |
| Repository追加 | 7 files、`+720`。手書き5 files／120行、Freezed／Riverpod生成2 files／600行 | domain carrier、stateless contract、deterministic fixture、composition provider、immutability／provider test 2件を追加。downstream 0、impacted test 2、analyze、architectureが成功 | Repository境界の手書き契約は小さく局所化できるが、Freezedとprovider生成物は行数ベースで5倍になる。generated行数をreview量や設計複雑度と同一視しない | service／実I/Oを持たないfixture Repository。production adapter、wire mapping、error分類を加える変更コストは別に必要 |
| `DevelopmentTrace`撤去 | 対応revision全体で51 files、`+166/-1265`行。専用annotation、runtime、renderer、generator package、生成proxy、DI分岐を削除 | Repository／UseCase契約は既存unit／contract test、外部I/O診断はDio等の境界観測へ分離 | runtime logは契約保証にならず、全method自動traceは新規Repository／UseCaseごとの変更面積を増やしていた | revision統計にはSemantics PoCと文書更新も含むため、全削減行をtrace固有効果とはみなさない |
| OpenAPI Generator比較client撤去 | 対応revision全体で181 files、`+1945/-11001`行。未使用client、Java wrapper、Bun依存、manifest checker、専用test／gateを削除 | `swagger_parser` client、OpenAPI validation、mock、adapter contractへ一本化。isolated workspaceでは同名placeholder packageを実行し得るfail-open経路も発見 | rollback候補の常時保守は二重生成・二重testの費用に見合わず、revision historyからの復元で足りる | revision統計にはgenerator出力の一回限りの正規化と文書更新も含む。`swagger_parser`の200／202 model制約は残る |

### 読み取り

新機能追加の16 filesは直ちに「多すぎる」とは判断しない。View、ViewModel State、provider、route、Semantics、testを別責務として持つためであり、同じ中央fileへの変更集中とは性質が異なる。見るべき指標はfile数単体ではなく、別featureへのhandwritten変更、中央file変更、無関係な生成差分、focused testで閉じられるかである。

一方、state field、enum、tokenで73〜118のdownstream候補が出たことは、change-impact reportを自動test実行器へ昇格させるべき根拠にはならない。enum追加ではanalyzerが実修正を1箇所へ絞り、token renameではcascade diagnosticsが件数を膨らませた。候補一覧はreview範囲の上限として使い、analyzerと契約testによって狭めるのが妥当である。

### 追加コストと将来の変更コスト

画面、UseCase、Repositoryの初回追加file数だけでは、採用後の変更容易性を評価できない。今回の実測から変更パターンごとに次を区別する。

| 変更パターン | 主な既存file変更 | 変更漏れの検出 | コスト判断 |
| --- | --- | --- | --- |
| 同じ画面へ表示／actionを追加 | View、ViewModel State／method、l10n、Semantics catalog、focused test | analyzer、生成差分、Semantics/widget test | Page内に閉じる限り局所的。新しいl10n keyは中央ARBを触るが、全下流testの実行は不要 |
| 新画面を固定routeへ追加 | 上記に加えroute宣言／生成router | go_router_builder、architecture validator、route test | fixed route registryは中央変更点になる。動的業務画面ならsession snapshotとscreen registry側の契約を使い、route mapを画面ごとに増殖させない |
| UseCaseの入力field／failure variant追加 | UseCase source、Freezed生成物、呼び出し側switch、test fixture | analyzerのexhaustive switch、生成差分、unit test | sealed／Freezedにより漏れはfail-closedになるが、UseCase固有DTOを無条件に作ると型の増殖コストが高い。既存domain契約を優先する |
| Repository method／result追加 | contract、production／fixture implementation、provider override、contract test | interface compile error、Freezed／Riverpod生成差分、adapter test | interface変更は全implementationへ意図的に波及する。fixtureを同じcontract testへ通し、method単位のruntime traceは追加しない |
| API schema変更 | OpenAPI、生成client、mock、adapter fixture | schema validation、client／mock generation check、wire／adapter contract | Dart import graphだけでは選別できないため専用task mappingを維持する。二つ目のgeneratorは持たない |
| token／共有Widget変更 | design system sourceと代表Golden／widget test | analyzer、選択的Golden、catalog test | import下流は広いが、全画面手修正とは限らない。視覚契約だけは型検査で閉じないため代表caseを選ぶ |

追加実験では、中央fileへの接触数とgenerated比率が単純な総file数より説明力を持った。生成物はreview時にhandwritten diffと分け、変更コスト指標には「既存handwritten fileを何件直したか」「別featureへ修正が漏れたか」「focused testで閉じたか」を優先する。

## Code generationの変更コスト

### AOT／JIT実測

| 条件 | 実測 | 判定 |
| --- | ---: | --- |
| API client生成check、AOT entrypoint再構築時の異常に遅い実行 | 約126秒（builder AOT約119秒、generator約1.07秒、後段format約4.75秒） | 当時の高いsystem load／memory pressureを含む外れ値。通常の生成量だけでは説明できない |
| AOT、generated後段format廃止後のno-change check | 約7.3秒 | 日常checkとして利用可能 |
| JIT、同等のno-change check | 約13.5秒 | この条件ではAOTより遅い |
| root package warm AOT | 約1.61秒 | 反復実行では最速 |
| root package warm JIT | 約4.30秒 | 短命な新規workspaceでは選択肢だが通常反復では不利 |
| AOT cold | 約25.3秒 | 許容可能だが頻発させない。builder entrypoint cacheがない状態で、pub package downloadの全削除までは行っていない |
| package／workspace名変更後のAPI client cold AOT | 144秒 | package identityとbuilder cacheを一度に失効したrename固有値。生成器本体は0.369秒 |
| 同API clientの直後の生成check | 7.92秒 | no-changeの日常経路へ復帰 |
| package rename直後のroot／Design System／Widgetbook全生成check | 34.09秒 | root 2秒、Design System 1秒に対して、package identityを変更したWidgetbook generatorが19秒を占めた |
| Use Case近接配置後の完全no-change全生成check | 5.65秒 | root、Design System、Widgetbookの全入力をskipし、0 outputs。日常のincremental経路として利用可能 |

`build_runner`自体はincrementalである。AOTのcoldは、アプリrelease buildのAOTではなく、Freezed、JSON serialization、Retrofit、source_gen等のbuilder実行programを再コンパイルする状態を指す。通常のsource変更ではasset graphとbuilder entrypointを再利用できる。

この実測から、通常開発の既定をAOTのまま維持する判断は妥当である。規模が大きいから無条件にAOTが優れるのではなく、同じbuilder programを反復利用できるとAOT準備費を償却できるためである。SDK／generator依存更新、新しいworkspace、`.dart_tool/build`削除ではcold費用が再発するが、通常運用で全cache削除を前提にする必要はない。

### generated formatの判断

state field実験で、生成器は575 outputsを処理し、後段formatterとの表現差によって39-fileの見かけ上の差分を作ったが、意味のあるdiffは2 filesへ収束した。この循環はincremental範囲の問題ではなく、generatorと後段formatterが同じgenerated fileの表現を異なる正本として扱った問題である。

そのためgenerated資材への後段formatを無効化し、generator出力をそのまま正本とする。一回限りの大量差分は受け入れるが、その後のno-change generation checkが差分なしで収束することを品質条件とする。format廃止はAOT cold compileを消さないが、warm buildで無関係な再書き込みと差分checkを減らす。AOTへ戻してよい理由はformat廃止だけではなく、廃止後のwarm／no-change実測でJITよりAOTが速かったためである。

## SemanticsとGoldenの追加検証

### Semantics scaling

10,000 rowの`ListView.builder`、`cacheExtent: 0`のhost widget testでは、初期にbuildされたrowは11件だった。各rowの動的表示2項目、入力1項目、action 1項目すべてへidentifierを付けた場合、Semanticsは72 nodes、44 identifiersで、scroll後も72／44だった。identifierなしの対照群は28 nodes、viewport契約だけの方式は30 nodes／2 identifiersだった。

**推論**: lazy constructionを維持する限り、全row内の必要項目へSemantics identifierを付けても常駐node数は10,000件総数ではなくviewportとcache範囲に支配される。この結果は、動的表示、入力、actionの全要素をautomation contractにする`docs/concept.md`の方針を支持する。

**制約**: debug host testであり、iOS／Android release実機のframe、memory、battery、VoiceOver／TalkBack性能は未検証である。host elapsed timeのsample範囲も重なっており、方式間の速度優劣には使わない。

### Widgetbook Golden stability

390×844、DPR 1に固定し、theme、locale、text scale、interaction stateを独立に選んだ4 baselinesを、別々の`flutter test` processで2回比較した。同一macOS hostでは4件すべてがexact pixel matchした。

**推論**: catalog全件をsnapshot化せず、異なるuser-visible contractを代表する少数caseだけを持つ方式なら、変更時の視覚確認を低コストで補完できる。baseline更新は通常testから分離し、PNG diffのreviewを必須にする。

**制約**: macOSとLinux CI間のportable性は未確認である。Flutter test fontでは日本語glyphがplaceholderになるため、日本語caseが証明するのはlocale選択、layout、overflowでありproduction typographyではない。native view、animation、camera／audioも対象外である。

## 人間／AIエージェント共通の最小チェック

同等成果物を得るための共通化は、別のorchestrator、設定DSL、万能test selectorを作らず、既存入口と判断規則を明示する範囲に留める。

| 変更の性質 | 既存の入口 | 証明するもの |
| --- | --- | --- |
| Dart実装の局所変更 | analyzer + 対象のfocused test | 型、exhaustiveness、対象契約・状態遷移 |
| layer、provider、package、route境界 | `mise run architecture:validate` | 機械判定可能な依存・生成・配置規則 |
| generated sourceに関わる変更 | `mise run generate:dart:check` | 生成物がgenerator sourceと一致し、no-changeで収束すること |
| OpenAPI変更 | `mise run api:validate`、swagger client／mock生成差分check、client／mock／adapter contract test | schema構造、生成同期、wire contractとadapter semantics |
| 視覚契約を変えるdesign token／Widget | 選択的Golden + widget test | 代表layout／stateのpixel差とobservable behavior |
| native lifecycle／release性能 | 既存のplatform別integration／measurement entry | host testでは証明できない実機契約 |

`mise run change:impact`は上表の入口を選ぶ補助情報を出す。中央file、OpenAPI、generated pathには保守的なtask mappingを持たせるが、推定結果だけで成功判定をしない。また、常に全testを回す規則にも、import graphが返した全testを自動実行する仕組みにもしない。変更中は最低費用のfocused checkを使い、handoff前に変更のriskに対応する既存quality gateを実行する。

成果物の同等性は「同じagent prompt」ではなく、次の観測可能な完了条件で揃える。

- handwritten diffとgenerated diffが区別されている
- 変更した契約と、それを証明するtestが対応づけられている
- architecture／generation／OpenAPI等の該当gateが成功している
- host診断、Simulator／emulator、release実機の証拠が混同されていない
- 未実施のexternal service、real-device、cross-host検証が明記されている
- unrelatedな既存working-copy変更を成果に含めていない

## 車輪の再開発に対する判定

| 対象 | 判定 | 対応 |
| --- | --- | --- |
| Repository／UseCase全methodのgenerated trace | 過剰な独自実装 | 撤去。unit／contract testと既存Dio／境界telemetryへ責務を分離 |
| OpenAPI Generator比較clientの常時維持 | 採用済みgeneratorと重複する保守 | 撤去。`swagger_parser`、OpenAPI、mock、adapter contractへ一本化 |
| change-impact report | 限定的な独自補助toolとして妥当 | import解決と既存task推薦だけに留め、自動runnerや正解判定器へ拡張しない |
| architecture validator／Semgrep／official analyzer plugin | 標準toolだけでは表せないrepository固有policyの機械化 | 既存checkを維持。意味判断まで独自lintへ詰め込まない |
| Golden／Semantics PoC | Flutter標準test APIによるrepository固有contract | 少数の代表caseを維持し、全catalog snapshotや独自画像基盤へ拡張しない |

## 別アプリのリファクタ計画との対応

`ARCHITECTURE_REFACTORING_PLAN.md`のA-01〜A-16は別アプリ向けの提案であり、このPoCへの指示ではない。共通する検証観点について、現時点の状態を次のように整理する。

| 施策 | このPoCの状態 | 判定／残り |
| --- | --- | --- |
| A-01 境界と静的強制 | `app`、`bootstrap`、`data`、`domain`、`routing`、`ui`とworkspace packageをarchitecture validator／Semgrepで検査 | 検証済み。featureごとのpackage分割や独自analyzer pluginは不要。module内directory境界で十分 |
| A-02 Riverpod codegen | Riverpod 3、生成Provider、Freezed State、typed owner ID／auto-dispose familyを採用 | 検証済み。scope lifecycleはchild pop、flow exit、logout、auth expiryを別testで保持 |
| A-03 Freezed／sealed result | DTO、ViewModel State、Repository carrierにFreezed、有限variantにsealed／enumを使用 | 検証済み。追加実験ではgenerated比率が高いため、強い不変条件やUseCase固有DTOへの機械採用は避ける |
| A-04 Repository | abstract contract、stateless service、fixture／API adapter、typed errorを実装 | 検証済み。新規Repository追加もdownstream 0で局所化。実外部service未接続分は別 |
| A-05 Dio／OpenAPI | Dio、`swagger_parser`、OpenAPI 3.1、strict mock、adapter contractを実装 | 検証済み。比較で劣勢だったOpenAPI Generatorは削除。異なる200／202 success model制約はadapter testで保持 |
| A-06 MVVM | View→ViewModel→Repository→Service、Navigation Intent、UiEffectを代表featureで実装 | 検証済み。UseCaseは共有またはmulti-Repository orchestrationだけに限定 |
| A-07 Design System／Widgetbook | `packages/design_system`と単一`apps/widgetbook`、代表Goldenを実装。Use CaseはWidget、Foundation、function-based surface、Material specimenの各所有sourceへ同居し、生成fragmentだけをdev-only entrypointから公開 | 検証済み。production plugin graphにWidgetbook／`url_launcher`を登録せず、catalog app側だけへ隔離できることを確認 |
| A-08 Semantics／E2E | typed `SemanticId`を動的表示、入力、action、全row内項目へ適用。10,000 rowでviewport-boundを確認 | host PoCは検証済み。iOS／Android release実機のaccessibility／性能は未検証 |
| A-09 test／CI gate | unit、widget、contract、architecture、generation、Golden、integration入口と`verify:poc`を実装 | host gateは検証済み。GitHub Actions、cross-host Golden、coverage差分gateはDeferred |
| A-10 typed routing | fixed routeはgo_router_builder、業務routeはimmutable login-session snapshotから動的合成 | 検証済み。別アプリ固有のScandit transitionはこのPoC対象外 |
| A-11 impact可視化 | lightweightなimport逆依存と既存mise task推薦を実装 | 補助用途として検証済み。PR comment bot、dashboard、自動test selectorへは拡張しない |
| A-12 YAGNI／dead code | `DevelopmentTrace`、劣勢generator、独立HTTP harness等を撤去 | 継続方針。coverage 0だけによる自動削除は行わない |
| A-13 Shorebird | OTA境界と後付け方針のみ | 未検証／Deferred。基本機能、Store配布、実hotfix分類より先に導入しない |
| A-14 AI開発基盤 | `docs/concept.md`、ADR、AGENTS、repository skill、mise入口、architecture／generation checkを整備 | 検証済み。新しいorchestrator／DSL／万能scaffoldは追加しない |
| A-15 HAL抽象 | image recognition、audio、hapticにinterface、fixture、lifecycle契約を実装 | 境界は検証済み。本番SDK／実端末adapterとRFID／printer固有要件は未検証 |
| A-16 Talker | typed event、Router／Dio／provider等のadapterを実装 | 基本境界は検証済み。全UseCase／Repository traceは撤去。debug payload表示、native SDK log、実Crashlyticsは未接続 |

### concept適合レビュー

- **適合**: layer方向、生成Provider／State／fixed route、scope lifecycle、immutable route snapshot、Repository error境界、Dio／OpenAPI、typed Semantics、Design Systemのproduction境界は静的検査と代表testを持つ。
- **是正済み**: Design System部品、Foundation、function-based surface、Material specimenのUse Caseをdev-only依存のまま各所有sourceへ同居させ、追加漏れを招く中央ファイル所有を解消した。production APIとplugin graphの隔離はarchitecture validatorとplugin metadataで維持する。
- **意図的Deferred**: CI／release pipeline、cross-host Golden、coverage gate、OTA、production image SDK、実機performance／accessibility。必要性が未確定なfeature package分割とMelosも導入しない。
- **外部接続待ち**: Auth0 tenant、Firebase／Crashlytics、signing／Store。本番adapter未接続をarchitecture不適合とは扱わない。
- **今回の対象外**: offline／outboxの追加scenario。既存実装と回帰testだけを維持する。

## 未検証と次の判断

- Auth0等、まだ接続していない外部serviceのproduction integration
- iOS／Android release実機でのSemantics、native lifecycle、performance
- Widgetbook GoldenのLinux CI／macOS間portable性とproduction typography
- OpenAPIの異なる200／202 success modelを`swagger_parser`が直接表現できない制約
- 実チームでのlead time、review時間、conflict率、手動QA時間。今回のfile数や秒数から直接換算しない
- offline／outboxの追加scenario。今回の優先範囲外であり、関連実装を変更する場合だけ既存契約に応じたfocused regressionを行う

次の優先事項は新しい基盤の追加ではなく、実変更ごとにこの最小チェックを運用し、変更pattern別に「handwritten files、generated files、最初に失敗したgate、focused test時間、手動確認」を継続記録することである。数件の実業務変更を蓄積した後に、change-impactの過大／過小推薦だけを修正する。予測精度のための複雑な依存graphや自動実行基盤は、実際の漏れが反復してから再評価する。
