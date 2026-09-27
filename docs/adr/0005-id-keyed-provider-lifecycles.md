# ADR 0005: Providerの寿命を型付きIDとroute hostで所有する

- Status: Superseded
- Superseded by: ADR 0047
- Date: 2026-07-20
- Supersedes: なし

## 文脈

親業務から子画面へ進んでも保持するstate、pageを離れたら破棄するstate、アプリ起動中だけ共有するFilterが必要である。
Navigatorやnested `ProviderScope`の存在だけでは、stateの生成・破棄時点を保証できない。

## 決定

root `ProviderScope`を一つ置き、App、Login session、Business flow、Pageを論理的な寿命として扱う。短命stateは型付きの
`sessionId`、`flowInstanceId`、`pageInstanceId`をkeyにした生成auto-dispose familyとし、対応route hostが必要な期間watchする。
logout／認証期限切れではsession所有stateを破棄し、Menuへ戻って業務Shellが外れた時点でflow所有stateを破棄する。
stateのない論理的な寿命を表すためだけのmarker providerは作らない。route hostから直接watchできないflow stateは、通常の
flow exit navigationが確定した後に該当keyをinvalidateし、logout／認証期限切れではsession終了処理から破棄する。

## 却下案

- すべてをApp scopeへ置く案は、別業務・別ユーザーへのstate漏洩を招く。
- 画面ごとにnested `ProviderScope`へmutable stateを集約する案は、論理寿命とWidget subtreeを不必要に結合する。

## 帰結

- 子画面push中も親page／flow stateを保持でき、子popでは子pageだけを破棄できる。
- process内Filterは所有寿命に応じて配置し、再起動後には復元しない。
- `keepAlive`にはlistener不在でも維持する根拠と明示的な破棄条件が必要になる。
- `ProviderScope`はContext相当のcontainer、ID付きfamilyはkeyed storeとして区別でき、scopeという語だけで不要なcontainerやstateを増やさない。

## 検証

- child pop、flow exit、logout、認証期限切れを別々のlifecycle testで確認する。
- `ref.onDispose`によるTimer、Stream、通信等の解放を観測する。

## 再評価条件

- 複数branch stack、background処理所有のstate、再起動後の画面state復元が要件化した場合。
