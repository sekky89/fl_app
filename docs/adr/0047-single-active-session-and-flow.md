# ADR 0047: Login sessionとBusiness flowをそれぞれ単一にする

- Status: Accepted
- Date: 2026-09-27
- Supersedes: ADR 0005、ADR 0034・0045のinstance IDを必須とする決定

## 文脈

ユーザー要件はLogin sessionと業務Flowがそれぞれ同時に1つだけ存在する構成である。既存実装のUUID発行、route parameter、型付きinstance ID、ID keyed familyは、必要のない並行instance対応を支えていた。同じ画面の再訪に必要なのは前回の状態が破棄されることであり、UUIDの発行自体ではない。

## 決定

- LoginSessionId、FlowInstanceId、ScreenInstanceIdによる汎用的なinstance分離を廃止する。ログにも寿命専用のIDは残さず、`LogFlowId`とrelease telemetryの`flowInstanceId`項目を削除する。
- Login session Storeは単一とし、認証ownerが終了時に明示的にinvalidateする。終了処理中は再認証を開始せず、破棄済みownerの遅延結果を反映しない。
- Business flow Storeは引数なしの生成auto-dispose providerとする。業務Shellのhostがwatchを維持し、子画面push中は生存、flow exit・logout・認証期限切れでhostを外して破棄する。
- Screen固有ownerもauto-disposeとし、共通ownerを異なる画面に使う場合のみ安定した画面種別で区別する。同一画面・別Flowの重複pushは受け入れない。
- 動的route設定のscreenIdから実装Widgetへの安定した対応契約は維持する。これは実装種別の識別子であり、実行中の寿命を示すUUIDではない。
- mutable stateをnested ProviderScopeへ集約したり、独自containerや破棄通知機構を導入したりしない。App／Login session／Flow／Screenの所有責任は維持する。

## 却下案

- UUIDを残して「常に1つだけ」と運用する案は、不要な引数と経路を維持する。
- 全stateをkeepAliveにして毎回一括リセットする案は、route hostと状態の寿命を分離し、破棄漏れの責任範囲を広げる。
- 並行Flowを将来のためにサポートする案は、実要件がない。

## 帰結

routeから寿命専用parameterがなくなり、Flowは同じproviderを小画面間で共有する。RiverpodのinvalidateはNotifier objectを再利用してbuildし得るため、Session Storeはbuildで進行中Futureを切り離し、処理世代で旧結果と完了callbackを無効化する。破棄の保証をobject identityやUUID発行へ依存させない。

## 検証

子pop、flow exit、再進入、logout、認証期限切れを別々に検証し、実providerの破棄と初期状態を確認する。session取得中の終了、再ログイン後に旧取得が完了する経路も確認する。Flowの通信cancelと遅延結果無効化を維持する。

## 再評価条件

複数アカウント、並行Flow、同一画面の複数instance、複数branchの保持が実要件となった場合、その機能の所有寿命だけを再設計する。
