# ADR 0084: 専用画面はFlow Storeへ直接依存し、共通画面に画面向け契約を設ける

- Status: Accepted
- Date: 2026-10-25
- Supersedes: ADR 0081の各段階への固有画面・screen-facing契約の必須化、および全Screen ViewModelへの画面向け契約の必須化のみ

## 文脈

現実装は業務ごとに専用のView、ViewModel、Flow Storeを持ち、画面向けのデータinterfaceと操作interface、provider、委譲adapterを定義している。例えば入荷の取引先選択は`ReceivingPartnerData`と`ReceivingPartnerFlowContract`を使用するが、View／ViewModel自体は他の業務と共通化されていない。

画面向け契約は利用可能な操作を限定できる一方、専用画面でもinterfaceと委譲adapterを一律に設けると、変更箇所と処理を追う経由点が増える。具体的なFlow Storeへの依存自体は、業務責務やstate所有の分離を損なうものではない。

ユーザーは、取引先選択、事業所選択、商品選択を複数Flowで利用する画面の候補として挙げた。ViewModelごと再利用する共通画面では、具体的なFlowを差し替える画面向け契約に明確な価値がある。専用画面の依存と共通画面の差し替え境界を分けて定義する。

## 決定

### 専用画面

業務専用のScreen ViewModelは、同じfeatureの専用Flow Storeの公開stateとactionへ直接依存することを基本とする。ViewModelはgenerated providerを介して利用し、Flow Storeを自ら生成しない。画面ごとのinterface、adapter、再公開providerを必須とせず、単なる転送のための中間層を作らない。

依存の基本形は`View → ViewModel → 専用Flow Store → Repository`とする。ViewModelから別featureのFlow Store、business Repository、Service／Storageへ直接依存せず、Flow StoreからViewModelへの逆依存も作らない。

### ViewModelごと再利用する共通画面

複数Flowで表示・入力・選択操作の責務が一致する場合、ViewとViewModelを一組の共通画面として再利用できる。この画面のViewModelは具体的なFlow Storeへ依存せず、画面に必要な最小限のデータと操作を型付きinterfaceで要求する。各Flowがその契約を満たす実装を提供する。

契約は共通画面側で所有し、その画面が必要とする範囲だけを定義する。Flow名、Repository、SDK固有型、`WidgetRef`、具体的なFlow Storeを公開APIへ持ち込まず、Flowの違いを画面内の分岐で吸収しない。既存配置規則に従い、同一feature内での共有はfeature内、複数featureの共通画面はアプリ固有UIの共有領域で所有する。業務概念を持つ共通画面を`design_system`へ置かない。

データ契約と操作契約は必要に応じて分けられるが、それぞれを別の可変state ownerにしない。Flow State／Storeが直接interfaceを満たせる場合はそのまま提供し、名前・引数・戻り値等の変換が必要な場合に限ってstatelessなadapterを置く。結線providerだけの不要な再公開や、全画面共通の万能interfaceは作らない。

共通化の候補は取引先・事業所・商品選択である。これらを無条件に共通化する決定ではない。候補の取得条件、選択可否、確定後の業務状態の変更、次の遷移先の決定は各Flowが所有する。画面側は型付きNavigation Intentを発行し、Viewが遷移を実行する。業務データをroute extraやNavigator resultへ移さない。

### 状態所有と共通化の範囲

ViewModelは画面の表示制御、draft、UI効果を所有する。Storeのデータとdraftから表示内容を導出し、Store／Sessionの正本を可変コピーとして保持・同期しない。業務判断、取得データのキャッシュ、更新、更新後の再取得はFlow Storeに残す。画面が共通になっても、draftとUI効果は画面の寿命ごとに分離する。

各業務は独立したFlow State／StoreとRepository契約を持つというADR 0081の境界を維持する。共通画面を理由に万能Flow Store、他業務の操作を公開するStore、業務名ごとの多数の条件分岐を持つ共通画面を作らない。見た目だけが似ている場合はWidgetの共有に留め、ViewModelまで共通化しない。

画面固有のmutable stateやUI効果がない場合に、転送するだけのViewModelを作らない既存方針も維持する。この場合、専用Viewは自featureのFlowの読み取り専用projectionとaction、共通Viewは画面向け契約を利用できる。表示とdraftの組み合わせが必要な画面はViewModelが導出を担当する。

## 却下案

- 全専用画面にも画面向け契約とadapterを必須とする案。具体的な再利用先がなくても委譲コードと同期する変更箇所が増える。
- 共通ViewModelも具体的なFlow Storeへ依存する案。業務別の分岐が画面へ入り込み、ViewModelごとの再利用が成立しない。
- 取引先・事業所・商品という名称や見た目の類似だけで共通化する案。責務が違う選択や入力まで一つに押し込める。
- 共通化に合わせて業務Flow自体を統合する案。各Flowのビジネスロジックと状態所有の独立性を失う。

## 帰結

専用画面では依存経路と変更箇所を減らせる代わりに、ViewModelは専用Flowの公開APIの変更に追従する。共通画面ではinterfaceを維持するコストを受け入れ、View／ViewModelを複数Flowから利用できる境界を確保する。

決定時はADR、`docs/concept.md`、依存図を更新した。実装移行では下記の分類に従い、既存契約の撤去、表示導出の移動、共通画面の抽出、providerの結線、テストと生成出力を変更する。ADR 0083のSession命名変更とは別の決定として扱う。

## 実装対象とIF設計

ユーザーが指定した対応対象はADR 0084・0085・0086であり、対象の洗い出し、IF設計、テスト、実装の順に進める。既存コードの調査対象は8業務・27画面である。

| 分類 | 対象 | 接続 |
| --- | --- | --- |
| 共通取引先選択 | 入荷、出庫、仕分ラベル、仕分、出荷 | 共通View／ViewModelと画面所有のdata／actions契約 |
| 共通商品選択 | 入荷、入庫、出庫、仕分ラベル、仕分 | 共通View／ViewModelと画面所有のdata／actions契約 |
| 専用画面 | 上記以外の17画面 | 自featureのFlow State／Storeへ直接接続 |

専用17画面の内訳は、receivingのwork、putawayのlocation／work、pickingのoffice／work、labelingのprint、sortingのdestination／work、shippingのdestination／inspection、stockのoverview／edit／reservations／counts、importsのscope／settings／uploadである。各featureの既存Screen wrapperとroute登録は維持する。

取引先選択のdata契約はbusy、error、organizations、actions契約はchoose、reload、nextRouteIdとする。商品選択も表示に必要な候補と選択・再取得・次の遷移先に限定する。既存featureのScreenを結線の入口として残し、Flowの読み取り状態と操作を共通Viewへconstructorで渡す。操作名や遷移先が異なる箇所だけstateless adapterを使い、結線用providerやmutable overrideを追加しない。

共通ViewModelのfamily keyは安定した画面種別のみとし、検索draftとNavigation Intentを所有する。最新のdataとdraftから表示行を導出し、業務リストを可変コピーしない。kindに基づく業務処理の分岐や具体的Flowへのimportは置かない。

事業所選択は出庫専用のままとする。取り込みのscope画面は取引先と事業所を組み合わせて編集するため、同じ責務の再利用先とは扱わない。専用画面内の検索、選択ラベル、取込mappingの表示導出はViewModelへ移す。

## 検証

- 専用画面は自featureのFlowだけを利用し、business Repositoryへの直結、逆依存、循環がないことを確認する。
- 共通画面は具体的なFlowへのimportを持たず、異なる二つ以上の接続先で同じView／ViewModelの表示・選択・再取得・失敗処理が成立することを確認する。
- draftとStoreの状態からの表示導出、選択結果のFlowへの反映、Navigation Intent、子画面pop／Flow終了／再進入／logoutでの状態分離と遅延結果の無効化を確認する。
- interfaceを使ったfakeのテストに加え、実際のFlowとの結線とFlowごとの業務判断を検証する。専用画面も直接接続したFlowを含む振る舞いを検証する。
- 実装移行時には`mise run architecture:validate`、生成対象を変更した場合は`mise run generate:dart:check`と関連する解析・テストを実行する。APIのwire契約やroute schemaは共通化だけを理由に変更しない。

## 再評価条件

共通画面にFlow固有の分岐や多くのflagが増える、Flow間で入力・選択・確定の責務が一致しなくなる、または専用画面に実際の別Flowからの再利用要求が生じた場合。
