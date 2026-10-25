# State ownershipと依存グラフ

本書は、[concept.md](concept.md)で定義するStore、Repository、RiverpodによるDIの関係を図示する。方針のsource of truthは`concept.md`とする。

## 全体依存グラフ

```mermaid
flowchart TB
    View["View<br/>描画・イベント通知"]
    Screen["Screen ViewModel / Store<br/>画面固有の表示・入力状態"]
    Contract["共通画面のscreen-facing contract<br/>画面に必要な最小限の型付き操作・状態"]
    Flow["Flow Store<br/>共有業務state・action"]
    Session["Session Store<br/>業務共通のstate・action"]
    App["App Store<br/>認証前を含む共有state・action"]
    Policy["Domain policy<br/>pure function"]
    Repository["Domain Repository interface<br/>stateless data access"]
    Adapter["Infrastructure Repository<br/>stateless adapter"]
    Service["Service / SDK adapter"]
    Storage["Storage / DB<br/>永続stateの正本"]
    Composition["app/composition<br/>stateless依存の結線"]

    View -->|"画面操作"| Screen
    View -->|"専用・画面固有stateやUI効果がない場合"| Flow
    View -->|"共通・画面固有stateやUI効果がない場合"| Contract
    Screen -->|"専用画面は直接依存"| Flow
    Screen -->|"共通画面のみ"| Contract
    Flow -.->|"共通画面向けに提供"| Contract
    Flow -->|"必要なsession context"| Session
    Session -->|"必要なapp context"| App
    Flow --> Policy
    Flow --> Repository
    Session --> Repository
    App --> Repository
    Adapter -.->|"implements"| Repository
    Adapter --> Service
    Adapter --> Storage
    Composition -.->|"生成・注入"| Repository
    Composition -.->|"生成・注入"| Service
```

共有状態の参照依存は、短い寿命から長い寿命へ向ける。画面固有の状態はScreen ViewModel／Store、複数画面にまたがる業務状態とactionはFlow Store、業務共通の状態とactionはSession Store、認証前も必要な状態とactionはApp Storeが所有する。同じ寿命・業務責務のmutable stateを複数のownerへ分散しない。専用画面のScreen ViewModelは自featureのFlow Storeへ直接依存する。ViewModelごと再利用する共通画面だけ、共通画面側が所有する最小限の型付き契約を利用し、各Flowがその実装を提供する。画面固有のmutable stateやUI効果がない場合は転送だけのViewModelを作らず、専用Viewは自featureのFlow、共通Viewは画面向け契約を利用できる。Storeの正本をViewModelへ複製せず、draftとStoreの状態から表示を導出する。詳細は[ADR 0084](adr/0084-screen-flow-dependency-and-reuse.md)に従う。全画面共通の万能interfaceは設けない。認証・sessionのactionは対応するApp／Session Storeが直接Repository契約を利用する。独立したapplication UseCase層は設けない。

Repository実装はService／Storageを隠蔽し、domainのRepository契約へ型を変換する。Riverpodの結線は業務dataの流れではない。Repository／Serviceを生成するDependency providerは`app/composition/<responsibility>`へ置き、mutableなstate owner providerは各寿命の所有者へ近接させる。composition providerが通信依存をRepositoryへ注入し、Storeは結線済みのRepository契約を利用する。StoreがDioやRepository実装を生成したり、Repositoryへprovider／Refを渡したりしない。

## Stateの所有場所

| 寿命・責務 | state owner | provider契約 | 終了条件 |
| --- | --- | --- | --- |
| Screen内だけ | `ui/<feature>/screens/<screen>`のViewModel／Store | `@riverpod`を既定とし、複数instanceが必要なら型付きscreen keyを使う | screen pop後に最後のlistenerが外れる |
| 複数Screenにまたがる業務 | `ui/<feature>/flow`のFlow Store | 同時に1つのFlowを引数なしの生成auto-dispose providerで保持 | flow route hostがtreeから外れる |
| 業務を横断して共有 | `app/<responsibility>`のSession Store | 同時に1つ。App Storeとは別のownerとし、session境界を明示して別userへ引き継がない | logout／認証期限切れでinvalidate |
| 認証前も共有 | `app/<responsibility>`のApp Store | bootstrap・認証と未認証状態を所有し、`keepAlive: true`の理由を明示する | root `ProviderScope`の破棄。logout時は維持して未認証状態へ戻す |
| 再起動後も必要 | `infrastructure/<responsibility>`のStorage | Storage／DBを正本とする | Storage契約による |

メモリ上のstale read dataは、要件を満たす最小寿命のStore／ViewModelだけがsource of truthとして持つ。Repositoryにはcacheしない。画面向けprojection、filter、sort、集計は正本から導出し、独立したmutable copyにしない。未保存入力、楽観更新差分、処理開始時snapshotは、意味または寿命が異なる場合だけ別stateとして保持できる。

logout／認証期限切れではSession Storeと配下のFlow／Screen Storeを破棄し、進行中のsession取得結果を無効化する。App Storeは認証前のownerとして生存し、未認証状態へ戻る。

「共通」は利用箇所の数だけで判断しない。画面だけのUI共通処理は`ui/core`、複数画面の共有業務stateとactionはfeatureのFlow Store、認証前後の共有stateは`app`、pureな業務規則とRepository契約は`domain`、外部接続は`infrastructure`に置く。

## Riverpod providerの分類

```mermaid
flowchart TB
    Provider["Riverpod provider"] --> Dependency["Dependency provider<br/>外部依存の結線・基盤資源の所有"]
    Provider --> Owner["State owner provider<br/>App / Session / Flow / Screen"]
```

Dependency providerはDIと必要な資源寿命を担当し、業務stateのsource of truthではない。RouterやHTTP接続の内部状態は業務stateと区別する。業務dataを返す`FutureProvider`／`StreamProvider`をRepositoryやStoreの代替として増やさない。

一つのscopeに複数のDependency providerが存在してよいが、各providerには独立した責務、実際の共有・差し替え・初期化・解放等の必要性、生成から解放までの契約、既存ownerとの非重複を要求する。内部部品のclassごとのprovider化は行わず、Dio・interceptor・生成clientを一つの接続owner内で構築できる。Session情報への依存と基盤instanceの寿命は一致するとは限らない。詳細は[ADR 0085](adr/0085-infrastructure-provider-ownership.md)を参照する。

## Scan actionのデータフロー

```mermaid
sequenceDiagram
    participant Scanner as Scanner Widget
    participant View as View
    participant Screen as Screen ViewModel
    participant Flow as Flow Store
    participant Repository as Repository interface
    participant Data as Service / Storage
    Flow->>Repository: 初回load()
    Repository->>Data: read / request
    Data-->>Repository: snapshot
    Repository-->>Flow: snapshot
    Note over Flow: flow寿命の唯一のstale snapshotとして保持
    Scanner->>View: normalized scan result
    View->>Screen: onScanned(result)
    Screen->>Flow: 専用画面は直接、共通画面は契約経由でapplyScan(result)
    Note over Flow: 所有snapshotで重複判定・業務処理
    Flow-->>Screen: typed state / result
    Screen-->>View: immutable UI state
```

再取得はFlow Storeの明示的なrefresh actionで行う。Repositoryはsnapshotや処理結果を保持しない。screen固有の入力で完結するactionはScreen ViewModel／Storeで扱い、共有業務stateに影響するactionだけをFlow Storeへ送る。

## 禁止する依存と所有

- ViewからRepository／Service／Storageを直接操作しない。Screen ViewModelからbusiness Repositoryを直接read／watchせず、専用画面は自featureのFlow Store、共通画面は画面向け契約を使う。
- Flow StoreからScreen ViewModelへ、Session／App StoreからFlow／Screen Storeへ依存させない。
- Repositoryはruntime cacheや購読中snapshotを所有せず、Riverpodの`Ref`やproviderを受け取らない。
- Repository／Service interfaceは`domain`、実装や外部SDK adapterは`infrastructure`、結線は`app/composition/<responsibility>`に置く。
- production feature内で`ProviderContainer`を生成して別のstate graphを作らない。

## Flowが所有する子の業務ライフサイクル

Flow配下の短期Storeは、利用画面数によらずFlowが開始・保持・中断・終了を制御する。共有状態の参照依存とは区別し、子から具体的な親Flowへ逆参照しない。子の論理的な終了、listenerの保持・解放、通信・購読の停止を整合させ、Flow終了・logout・認証期限切れで旧状態と遅延結果を解放する。画面ViewModelはこの制御をFlowへ委譲する。詳細は[ADR 0086](adr/0086-flow-owned-short-lived-stores.md)を参照する。
