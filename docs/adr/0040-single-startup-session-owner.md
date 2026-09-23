# ADR 0040: 起動とLogin sessionの状態所有者を統合する

- Status: Accepted
- Date: 2026-09-23
- Supersedes: なし

## 文脈

起動処理とLogin session処理を別々の長寿命controllerが所有すると、両者の状態を同期する必要があり、認証成功後の一時的な未認証状態や失敗の握りつぶしが生じていた。session設定の取得を素通しするUseCaseも独立した業務判断を持たなかった。

## 決定

App scopeのsession ownerを単一の状態のsource of truthとし、環境設定、認証、必須SDK初期化、session設定の取得・検証から終了までを排他的な状態遷移で表す。Routerの状態はその派生値とする。認証後のLogin-session IDと検証済み設定を一つのimmutable snapshotとして保持し、終了時に進行中の非同期結果を無効化する。設定取得とimmutable snapshot化・route契約の検証は一つのUseCaseにまとめ、Repositoryと認証サービスの境界は維持する。

## 却下案

- 起動とsessionに別々のcontrollerを残す案は、同期状態と遷移の重複が残る。
- 設定取得だけを行うUseCaseを残す案は、Repositoryの責務を付け替えるだけである。

## 帰結

- Splash、Login、Session loading、Menu、設定エラーが同じ状態を参照する。
- 起動後の認証エラーとsession設定エラーを区別できる。
- 認証SDKによる実際の資格情報管理と、アプリ内の検証済みsession snapshotは別の責務のままである。

## 検証

- 起動順序、認証キャンセルと失敗、設定検証、再試行、logoutと認証期限切れ中の非同期競合をテストする。
- RoutingとUIの遷移テスト、コード生成、静的解析、architecture検証を実行する。

## 再評価条件

- 起動後に一部SDKだけを独立して再初期化する要件や、同時に複数のLogin sessionを保持する要件が生じた場合。
