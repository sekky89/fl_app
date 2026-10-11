# ADR 0066: Login sessionを認証状態から構築する

- Status: Accepted
- Date: 2026-10-11

## 文脈

App Storeが認証状態を所有しながらLogin session Storeのloadとinvalidateを直接呼ぶと、長い寿命のownerから短い寿命のownerへ依存する。認証期限切れ時はアプリのsessionだけを終了してSDK内の認証情報を残し、明示的なlogoutではSDK失敗前に未認証へ遷移していた。

## 決定

- App Storeは起動と認証状態だけを所有する。Login session StoreはApp Storeの認証状態をwatchするAsyncNotifierとしてsession設定を取得し、認証状態が変われば前の取得結果を無効化する。Routerは両者の状態から表示先を導出する。
- 明示的なlogoutはAuth0 SDKのlogout成功後に未認証へ遷移する。失敗時は既存sessionを維持し、画面に再試行可能な失敗を示す。
- バックエンドが認証を拒否した場合は、SDKに保存された認証情報を消去してアプリのsessionを終了する。NativeではCredentials Managerの消去操作を使用する。Web SDKではlogoutが利用可能な消去操作である。
- SDK消去自体が失敗しても拒否されたsessionの業務画面には戻さず、失敗を診断ログへ記録する。

## 却下案

- App StoreからLogin session Storeを直接操作し続ける案は、state ownerの依存方向を逆転させる。
- SDK logout開始時に未認証へ遷移する案は、失敗時に画面とSDKの認証状態を食い違わせる。
- 期限切れ時にブラウザのlogoutを必ず開く案は、Nativeでローカル認証情報を消すだけの操作に不要な対話を追加する。

## 帰結

Login session取得の完了はApp Storeのbootstrap／sign-in Futureの完了とは独立する。Session loading画面はLogin session Storeの非同期状態を表示する。失敗した明示的logoutではsession snapshotとroute graphを維持する。

## 検証

logout成功・失敗、認証期限切れ時のSDK消去、旧session取得結果の破棄、再ログイン時の新規session取得、画面での失敗通知を確認する。Native／WebのSDK連携は各platformで別途検証する。

## 再評価条件

Auth0 Web SDKが画面遷移を伴わない認証情報消去APIを公開した場合、Web adapterの消去操作を置き換える。
