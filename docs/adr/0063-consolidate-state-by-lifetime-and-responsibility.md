# ADR 0063: 同じ寿命・業務責務の状態を一つのownerへ集める

- Status: Accepted
- Date: 2026-10-10
- Supersedes: ADR 0043の画面ViewModelを必ず経由する部分

## 文脈

在庫のcounting画面はFlow Storeの状態をScreen ViewModelへコピーして同期していた。棚選択と確認画面にはFlow Storeの値・操作を転送するだけのViewModelがあった。また同じcounting画面のDialog効果とNavigation Intentは別々のScreen状態ownerに分かれていた。App scopeには本番の通知発行元がない全画面通知キューが常設されていた。

## 決定

- 同じ寿命・業務責務のmutable stateは一つのStore／ViewModelが所有する。Flow Storeの状態をScreen ViewModelのmutable stateへコピーしない。
- 共有業務stateは認証前のApp Store、認証後のsession取得・snapshotを扱うLogin session Store、各Business flowのFlow Storeを単位とする。platform localeとWidget／native resourceのlifecycle状態は業務stateへ混ぜない。
- 画面固有のmutable stateや効果がある場合のみScreen ViewModelを置き、当該画面のDialog効果とNavigation Intentを同じownerに集める。
- MenuのNavigation IntentはLogin session snapshotではなくMenu画面の状態として所有する。
- 画面固有のstateがない画面は、Flow Storeの読み取り専用projectionとactionを画面向けの型付き契約から直接利用する。型付き契約は維持し、転送専用ViewModelと再公開だけのproviderは作らない。
- 実際の発行元がないApp scopeの全画面通知状態と常設hostは削除する。新しい全画面通知要件が生じた時に所有者と動作契約を定める。

## 却下案

- すべてのScreenに1対1のViewModelを強制すると、正本を持たない委譲層が増える。
- Flow Storeの状態をScreen ViewModelへ`ref.listen`でコピーすると、同じ事実の同期責任が増える。
- 将来の通知に備えて未使用の全画面通知キューを常設すると、発行元のない状態とWidgetを維持することになる。

## 帰結

- Flow Storeが在庫の唯一の業務状態ownerであり、各画面は必要なprojectionを観測する。
- 画面固有の効果はそのScreenのownerにまとまる。画面固有stateのないScreenには転送専用ViewModelがない。
- 起動失敗と業務失敗は既存の各画面で表示する。

## 検証

- FlowとScreenの終了・再進入、logout、認証期限切れでstateと効果が破棄されることをwidget testで確認する。
- `mise run architecture:validate`、`mise run generate:dart:check`、関連Flutter testを実行する。

## 再評価条件

- 別のFlow Storeから同じ画面を利用する具体的な要件、または実際の全画面通知発行元が追加された場合。
