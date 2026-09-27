# ADR 0034: feature内のstate ownerを寿命別に配置する

- Status: Accepted
- Partially superseded by: ADR 0047（instance ID必須の決定）
- Date: 2026-08-25

## 文脈

feature単位の`ui/<feature>/view_models`はUIとstate ownerを近接させる一方、Page、Business flow、
Login session、Appの異なる寿命を同じ場所へ置けた。provider annotation、family引数、コメントを読めば
寿命を判定できるが、配置だけではownerと破棄条件を判断できず、App stateがdevtools UI配下に残る例もあった。

## 決定

- featureを第一の所有軸、state lifetimeを第二の配置軸とする。
- PageとPage-scoped Controller／ViewModelは`ui/<feature>/pages/<page>`へ置く。
- 複数PageをまたぐBusiness flow stateは`ui/<feature>/flow`へ置き、`FlowInstanceId`をkeyにする。
- Login sessionとApp stateは`app/<responsibility>`へ置き、Login session stateはtyped session keyを持つ。
- App全体のUI表現そのものを所有するstateだけは`ui/core`へ置ける。
- `ui/<feature>/view_models`をstate ownerの配置先として使用せず、architecture validatorで再導入を拒否する。
- pureな業務規則、共有action／query、外部接続、DIはそれぞれ`domain`、`usecase`、`data`、
  `app/composition`の既存境界を維持する。

## 却下案

- Page／Flow／Session／Appをtop-level directoryにする案は、feature所有を失い変更理由の異なる実装を集約するため採用しない。
- class名とコメントだけで寿命を表す案は、配置時の誤りをarchitecture gateで検出できないため採用しない。
- 全Pageへ一律に`PageInstanceId`を要求する案は、同時に一instanceしか存在しない固定Pageへ不要なkeyを増やすため採用しない。

## 影響

- feature内のファイルpathと一部のstate owner名、生成provider名が変わる。
- Page stateはauto-dispose、Flow／Session stateはtyped owner IDによって破棄契約を示す。
- stateのないWidgetやfeature-local helperは、利用画面またはfeature直下の責務が明確な場所へ置ける。
- ファイル移動自体は永続schema、API contract、route IDを変更しない。

## 検証方法

- architecture validatorが`ui/<feature>/view_models`のstate ownerと、`FlowInstanceId`を持たない`flow` ownerを拒否する。
- Page pop、flow exit、logout／認証期限切れのlifecycle testで対応providerの破棄を確認する。
- `mise run generate:dart:check`と`mise run architecture:validate`で生成物と配置規約を検証する。

## 再評価条件

- 一つのfeature内でPage／Flow以外の独立したUI lifetimeが複数実装されるようになった場合。
- featureがworkspace packageへ昇格し、package公開APIと内部配置を別に設計する必要が生じた場合。
- directory規約がstate owner探索を改善せず、移動コストだけを増やすことが継続的に観測された場合。
