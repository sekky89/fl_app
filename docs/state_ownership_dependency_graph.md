# State ownershipと依存グラフ

本書は、[concept.md](concept.md)で定義するStore、Repository、RiverpodによるDIの関係を図示する。方針のsource of truthは`concept.md`とする。

## 全体依存グラフ

```mermaid
flowchart TB
    View["View<br/>描画・イベント通知"]
    Screen["Screen ViewModel / Store<br/>画面固有の表示・入力状態"]
    Contract["screen-facing contract<br/>画面に必要な最小限の型付き操作・状態"]
    Flow["Flow Store<br/>共有業務state・action"]
    Session["Login session Store<br/>認証後の共有state・action"]
    App["App Store<br/>認証前を含む共有state・action"]
    Policy["Domain policy<br/>pure function"]
    Repository["Domain Repository interface<br/>stateless data access"]
    Adapter["Infrastructure Repository<br/>stateless adapter"]
    Service["Service / SDK adapter"]
    Storage["Storage / DB<br/>永続stateの正本"]
    Composition["app/composition<br/>stateless依存の結線"]

    View -->|"画面操作"| Screen
    View -->|"画面固有stateがない場合"| Contract
    Screen -->|"共有業務操作・state"| Contract
    Flow -.->|"画面ごとに提供"| Contract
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

state owner同士の依存は、短い寿命から長い寿命へ向ける。画面固有の状態はScreen ViewModel／Store、複数画面にまたがる業務状態とactionはFlow Store、認証後に共有する状態とactionはLogin session Store、認証前も必要な状態とactionはApp Storeが所有する。同じ寿命・業務責務のmutable stateを複数のownerへ分散しない。Screen ViewModelは共有業務dataをRepositoryから直接取得せず、画面に必要な最小限の型付き契約を利用する。画面固有stateがない場合はViewがその契約を直接利用する。Flow scopeがその契約を満たすため、同じView／ViewModelを異なるFlow Storeで利用できる。全画面共通の万能interfaceは設けない。認証・sessionのactionは対応するApp／Login session Storeが直接Repository契約を利用する。独立したapplication UseCase層は設けない。

Repository実装はService／Storageを隠蔽し、domainのRepository契約へ型を変換する。Riverpodの結線は業務dataの流れではない。Repository／Serviceを生成するDependency providerは`app/composition/<responsibility>`へ置き、mutableなstate owner providerは各寿命の所有者へ近接させる。

## Stateの所有場所

| 寿命・責務 | state owner | provider契約 | 終了条件 |
| --- | --- | --- | --- |
| Screen内だけ | `ui/<feature>/screens/<screen>`のViewModel／Store | `@riverpod`を既定とし、複数instanceが必要なら型付きscreen keyを使う | screen pop後に最後のlistenerが外れる |
| 複数Screenにまたがる業務 | `ui/<feature>/flow`のFlow Store | 同時に1つのFlowを引数なしの生成auto-dispose providerで保持 | flow route hostがtreeから外れる |
| 認証後に共有 | `app/<responsibility>`のLogin session Store | 同時に1つ。App Storeとは別のownerとし、session境界を明示して別userへ引き継がない | logout／認証期限切れでinvalidate |
| 認証前も共有 | `app/<responsibility>`のApp Store | bootstrap・認証と未認証状態を所有し、`keepAlive: true`の理由を明示する | root `ProviderScope`の破棄。logout時は維持して未認証状態へ戻す |
| 再起動後も必要 | `infrastructure/<responsibility>`のStorage | Storage／DBを正本とする | Storage契約による |

メモリ上のstale read dataは、要件を満たす最小寿命のStore／ViewModelだけがsource of truthとして持つ。Repositoryにはcacheしない。画面向けprojection、filter、sort、集計は正本から導出し、独立したmutable copyにしない。未保存入力、楽観更新差分、処理開始時snapshotは、意味または寿命が異なる場合だけ別stateとして保持できる。

logout／認証期限切れではLogin session Storeと配下のFlow／Screen Storeを破棄し、進行中のsession取得結果を無効化する。App Storeは認証前のownerとして生存し、未認証状態へ戻る。

「共通」は利用箇所の数だけで判断しない。画面だけのUI共通処理は`ui/core`、複数画面の共有業務stateとactionはfeatureのFlow Store、認証前後の共有stateは`app`、pureな業務規則とRepository契約は`domain`、外部接続は`infrastructure`に置く。

## Riverpod providerの分類

```mermaid
flowchart TB
    Provider["Riverpod provider"] --> Dependency["Dependency provider<br/>Repository・Service等のstatelessな結線"]
    Provider --> Owner["State owner provider<br/>App / Login session / Flow / Screen"]
```

Dependency providerはDIであり、業務stateのsource of truthではない。業務dataを返す`FutureProvider`／`StreamProvider`をRepositoryやStoreの代替として増やさない。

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
    Screen->>Flow: screen-facing contractでapplyScan(result)
    Note over Flow: 所有snapshotで重複判定・業務処理
    Flow-->>Screen: typed state / result
    Screen-->>View: immutable UI state
```

再取得はFlow Storeの明示的なrefresh actionで行う。Repositoryはsnapshotや処理結果を保持しない。screen固有の入力で完結するactionはScreen ViewModel／Storeで扱い、共有業務stateに影響するactionだけをFlow Storeへ送る。

## 禁止する依存と所有

- ViewからRepository／Service／Storageを直接操作しない。Screen ViewModelからbusiness Repositoryを直接read／watchせず、共有業務dataはFlow Storeの契約を使う。
- Flow StoreからScreen ViewModelへ、Login session／App StoreからFlow／Screen Storeへ依存させない。
- Repositoryはruntime cacheや購読中snapshotを所有せず、Riverpodの`Ref`やproviderを受け取らない。
- Repository／Service interfaceは`domain`、実装や外部SDK adapterは`infrastructure`、結線は`app/composition/<responsibility>`に置く。
- production feature内で`ProviderContainer`を生成して別のstate graphを作らない。
