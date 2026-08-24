# ADR 0033: application layer依存を許可グラフで検査する

- Status: Accepted
- Date: 2026-08-25

## 文脈

従来のarchitecture validatorは、`data`、`domain`、`usecase`、`ui`等について既知の禁止importを
個別条件で列挙していた。この方式では既存条件にない新しいlayer間edgeが暗黙に許可され、設計上の依存方向と
検査対象の差をreview時に発見する必要があった。

一方、`app`はcomposition rootとApp state、`routing`はroute host、`ui`は画面とViewModelを所有するため、
top-level directoryだけを単純なDAGにすると実際のcompositionとroute構築を表現できない。実行時のbusiness data
flowと、生成providerやroute hostを結線する静的import graphは区別する必要がある。

## 決定

- `lib`内のtop-level layerごとに、import可能なtarget layerを許可集合として宣言する。
- 同一layer内importは許可し、layerをまたぐimportは許可集合に存在するedgeだけを受け入れる。
- Page／Business flow／Login session／Appのstate lifetime、UI feature間import、App state ownerからroutingへの依存等、
  top-level graphだけでは表せない規則は追加制約として維持する。
- 許可グラフはTypeScript architecture validator内の単一定義を実行上の正本とし、全source layerから全target layerへの
  組合せをrule testで検証する。
- 新しいtop-level layerまたはedgeを追加する場合は、所有者、依存理由、逆向きedgeの要否、破棄条件をreviewし、
  graphとtestを同じ変更で更新する。

## 却下案

- 禁止edgeを追加し続ける案は、未知のedgeをdefault allowにしてしまうため採用しない。
- top-level directoryを厳密なDAGにする案は、composition root、route host、Viewの静的結線とbusiness data flowを
  同一視し、provider contractのためだけの不自然なpackage分割を招くため採用しない。
- import graphだけでstate lifetimeやUseCase導入要否を判定する案は、構文から所有の意味を証明できないため採用しない。

## 影響

- 未宣言のlayer edgeは、対象コードが型検査可能でもarchitecture gateで失敗する。
- 既存のfeature間、state owner、生成規約、Semgrepの検査は許可グラフを補完する。
- 許可edgeは推奨依存を意味せず、そのedge内でも最小の所有境界と単方向business data flowをreviewする。

## 検証方法

- architecture validatorのtestで、全layer組合せについて許可edgeが通り、未許可edgeが失敗することを確認する。
- repository全体へvalidatorを実行し、現在のimport edgeが宣言済みgraphに収まることを確認する。
- `mise run architecture:validate`でTypeScript validatorとSemgrepを一つのgateとして実行する。

## 再評価条件

- `app`、`routing`、`ui`間のedgeが増え、top-level分類では循環や所有者をreviewできなくなった場合。
- workspace package間の依存を含む統一graphが必要になった場合。
- Dart analyzerがrepository固有のlayer graphを同等以上に低コストで検査できるようになった場合。
