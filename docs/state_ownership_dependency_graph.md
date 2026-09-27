# State ownershipと依存グラフ

本書は、`docs/concept.md`で定義するMVVM、stateless UseCase／Repository、RiverpodによるDIと限定的な
state lifecycle管理の関係を図示する。方針のsource of truthは`docs/concept.md`とし、本書は依存方向と
state所有を確認するための補助資料とする。

## 全体依存グラフ

```mermaid
flowchart TB
    Scanner["Scanner Widget<br/>Scandit / Mock"]
    View["View<br/>ConsumerWidget"]
    VM["ViewModel / Flow Store<br/><b>mutable stateの限定所有者</b><br/>stale data・入力・処理状態"]
    UseCase["UseCase<br/>plain Dart / stateless<br/>業務判定・処理調整"]
    Policy["Domain Policy<br/>pure function / stateless"]
    RepositoryInterface["Repository interface<br/>statelessなdata access境界"]
    RepositoryImplementation["Repository implementation<br/>stateless / 差し替え可能"]
    Service["Service / API Adapter<br/>stateless"]
    Storage["Storage / DB<br/><b>永続stateの正本</b>"]
    Remote["Remote API"]
    NativeSdk["Native SDK"]
    Projection["表示Projection<br/>filter・sort・集計<br/>正本から導出"]
    Riverpod["app/composition/&lt;responsibility&gt;<br/>Dependency DI + lifecycle hook"]

    Scanner -->|"正規化したscan値"| View
    View -->|"ViewModel action"| VM
    VM -->|"入力値 + owned stale snapshot"| UseCase
    UseCase --> Policy
    UseCase --> RepositoryInterface
    RepositoryImplementation -.->|"implements"| RepositoryInterface
    RepositoryImplementation --> Service
    RepositoryImplementation --> Storage
    Service --> Remote
    Service --> NativeSdk

    RepositoryInterface -->|"取得結果 / 更新結果"| UseCase
    UseCase -->|"typed result"| VM
    Storage -->|"query / stream"| RepositoryImplementation

    VM --> Projection
    Projection -->|"immutable UI state"| View

    Riverpod -.->|"生成・注入"| VM
    Riverpod -.->|"生成・注入"| UseCase
    Riverpod -.->|"interfaceへ実装を結線"| RepositoryImplementation
    Riverpod -.->|"生成・注入"| Service
    Riverpod -.->|"生成・注入"| Storage
```

実行時の呼び出し方向は`View → ViewModel／Store → UseCase → Repository interface`とする。
Repository implementationはinterfaceを実装し、Service／Storageを隠蔽する。Riverpodの点線は
business data flowではなく、責務別composition rootによる生成、注入、lifecycle hookを表す。mutable stateの
providerはcompositionへ集約せず、Pageなら`ui/<feature>/pages/<page>`、Business flowなら
`ui/<feature>/flow`、Login session／Appなら`app/<responsibility>`へ近接させる。

物理配置は`ui → usecase/<domain>/use_cases → domain/<domain>`を上位側の依存方向とし、
`infrastructure/<domain> → domain/<domain>`がRepository interfaceを実装する。usecaseはinfrastructure実装をimportしない。

## Stateの所有場所

```mermaid
flowchart LR
    Page["1画面で完結"] --> PageVm["Page ViewModel"]
    Flow["複数画面の業務"] --> FlowStore["flowInstanceId単位<br/>Flow ViewModel / Store"]
    Session["ログイン中に共有"] --> SessionStore["sessionId単位<br/>Session Store"]
    Durable["再起動後も必要"] --> Storage["Storage / DB"]

    PageVm --> Memory["メモリ上のstale data"]
    FlowStore --> Memory
    SessionStore --> Memory
```

- メモリ上のstale dataは、要件を満たす最小scopeのViewModel／Storeが唯一のsource of truthとして持つ。
- 永続状態はStorage／DBがsource of truthとなる。
- 表示用のfilter、sort、集計は正本から導出し、別のmutable copyとして保持しない。
- 未保存入力、楽観更新差分、処理開始時snapshotは、正本と意味または寿命が異なる場合だけ別stateとする。

### 実装ポイントの判定

| 寿命／責務 | state ownerの実装場所 | provider契約 | 終了条件 |
| --- | --- | --- | --- |
| Pageだけ | `ui/<feature>/pages/<page>` | `@riverpod`を既定とし、同一画面を複数instance積む場合やroute hostが所有する場合は`PageInstanceId`を受け取る | page pop後に最後のlistenerが外れる |
| 複数PageにまたがるBusiness flow | `ui/<feature>/flow`のFlow ViewModel／Store | `FlowInstanceId`を必須keyにした`@riverpod` family | flow route hostがtreeから外れる |
| Login session中に共有 | `app/<responsibility>`のSession Store | `LoginSessionId`等のtyped session keyを持ち、別userへ引き継がない | logout／認証期限切れ |
| process中ずっと共有 | `app/<responsibility>`、またはApp全体のUI責務なら`ui/core` | `keepAlive: true`の理由と初期化／reset条件を明記する | root `ProviderScope`の破棄、または明示reset |
| 再起動後も必要 | `infrastructure/<responsibility>`のStorage | providerではなくStorage／DBを正本とする | retention／削除契約による |

配置だけで寿命を推測させず、短命stateはtyped instance IDとprovider family、App stateは`keepAlive`の理由、
永続stateはStorage契約によって判別可能にする。引数のないauto-dispose providerは、その画面がroute tree上で
同時に一つしか存在せず、ViewのlistenerがPage寿命を一意に表す場合に限る。

「共通」は利用箇所の数ではなく、所有者と変更理由で判定する。UIだけの共通処理は`ui/core`、複数state ownerから
使うpureな業務規則は`domain`、data accessまたは複数Repositoryを調整する共有action／queryは`usecase`、外部接続は
`infrastructure`、それらの実装選択と結線だけを`app/composition/<responsibility>`へ置く。同じfeature内の複数Pageで使うだけの
ロジックは、独立した業務責務にならない限りfeature内に留める。

## Riverpod providerの分類

```mermaid
flowchart TB
    Provider["Riverpod provider"] --> Dependency["Dependency provider"]
    Provider --> StateOwner["State owner provider"]

    Dependency --> Stateless["Repository / UseCase / Service等の<br/>stateless objectを生成・差し替え"]
    StateOwner --> Limited["ViewModel / 明示的Storeだけ<br/>scopeと破棄条件が必須"]
```

Dependency providerはDIであり、業務stateのsource of truthではない。mutable stateを所有できるproviderは、
Page、Business flow、Login session等の寿命を明示したViewModel／Storeに限定する。業務dataを返す
`FutureProvider`／`StreamProvider`をRepositoryやViewModelの代替として増やさない。

## Scan actionのデータフロー

```mermaid
sequenceDiagram
    participant Scanner as Scanner Widget
    participant View as View
    participant VM as ViewModel / Flow Store
    participant Load as Load UseCase
    participant Process as Process UseCase / Policy
    participant Repository as Repository interface
    participant Data as Service / Storage

    VM->>Load: stale snapshotを初回取得
    Load->>Repository: load()
    Repository->>Data: read / request
    Data-->>Repository: snapshot
    Repository-->>Load: snapshot
    Load-->>VM: snapshot
    Note over VM: scope内の唯一のstale storeとして保持

    Scanner->>View: normalized serial
    View->>VM: onSerialScanned(serial)
    VM->>Process: serial + owned stale snapshot
    Process-->>VM: typed decision / result
    VM-->>View: immutable UI state
```

UseCaseとRepositoryはsnapshotや処理結果を保持しない。複数のscan actionは同じViewModel／Flow Storeが
所有するsnapshotを引数として使用する。再取得はViewModel／Storeが定義する明示的なrefresh actionで行う。

## 禁止する依存と所有

```mermaid
flowchart LR
    View["View"] -. "禁止" .-> Repository["Repository"]
    ViewModel["ViewModel"] -. "business accessを直接行わない" .-> Repository
    UseCase["UseCase"] -. "禁止: Ref / provider" .-> Riverpod["Riverpod"]
    Repository -. "禁止: cache / runtime state" .-> RuntimeState["Runtime State"]
    Repository -. "禁止: Ref / provider" .-> Riverpod
```

- ViewはViewModel actionとViewModel／Store stateだけを利用する。
- ViewModelからbusiness dataへアクセスする場合はstateless UseCaseを介する。
- UseCase／Repository本体はplain Dartとし、`Ref`やproviderを受け取らない。
- Repository／Service interfaceは上位側のdomain、差し替え可能なimplementationや外部SDK adapterはinfrastructure側、結線は`app/composition/<responsibility>`に置く。
- `ProviderContainer`をproduction feature内で生成して別のstate graphを作らない。
