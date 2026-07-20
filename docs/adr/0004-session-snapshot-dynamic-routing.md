# ADR 0004: 動的ルーティングをLogin session snapshotに限定する

- Status: Accepted
- Date: 2026-07-20
- Supersedes: なし

## 文脈

ログイン後のメニューと業務遷移はロードデータで変わる。一方、サーバーから任意の画面実装を受け入れたり、操作中にroute graphを
差し替えたりすると、型安全性、画面stateの所有、戻るstack、検証可能性が崩れる。

## 決定

実装済みscreenのregistryをコード側の境界とし、ロードデータは登録済みscreenの構成だけを選択する。メニューとroute graphは
Session loadingで同時に検証し、immutableなLogin session snapshotとして保持する。固定routeはgo_router_builder、業務routeは
`RoutingConfig`で同じRouterへ合成する。ViewModelは型付きNavigation Intentを発行し、routeには識別用parameterだけを渡す。

## 却下案

- 全業務routeを固定コード化する案は、環境・利用者別の構成変更を満たさない。
- 任意Widget、任意path、操作中のgraph更新を許す案は、コード境界とlifecycleを検証できない。

## 帰結

- 不正graphはMenu表示前の設定エラーとなり、前回snapshotへfallbackしない。
- メニュー非表示はUX制御であり、API認可の代替にはならない。
- 業務データはroute `extra`ではなく、識別子で特定したprovider scopeに残る。

## 検証

- 未知screen、重複path、循環、到達不能、parameter不正のfixture testを行う。
- logout、認証期限切れ、Back、重複pushでroute graphとscopeの破棄を確認する。

## 再評価条件

- Login session中の構成hot update、業務Deep Link、同一screenの複数instanceが要件化した場合。

