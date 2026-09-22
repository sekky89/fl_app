# ADR 0035: Inventory更新をオンライン即時実行に限定する

- Status: Accepted
- Date: 2026-09-22
- Supersedes: ADR 0007

## 背景

初期検証では、通信失敗時の更新要求を端末へ永続化して自動再送する仕組みを実装していた。しかし、現在の製品要件ではアプリ終了後の未送信更新保持、自動再送、同期状態画面、破損した送信キューの復旧を必要としない。検証用UIと永続同期基盤を本アプリへ残すと、起動、ログアウト、DB migration、バックアップ除外、競合処理の責務が要件以上に広がる。

## 決定

- Inventory更新はオンラインAPIへ即時送信する。
- 通信失敗時はDraftをPage／Business flow scopeに保持し、型付きエラーを表示する。
- 再試行は利用者の明示操作で行い、同じ論理操作ではoperation ID／idempotency keyを再利用する。
- 更新要求、入力途中状態、読み取りcacheを端末へ永続化しない。
- API成功後の正規データだけをメモリ上のStoreへ反映する。
- 実験用画面、計測専用エントリポイント、永続同期DBと関連する起動・ログアウト処理を本アプリから削除する。

## 却下案

- 永続同期基盤を無効化したまま残す案は、利用しないDB migration、復旧、session lifecycle、依存関係を保守し続けるため採用しない。
- HTTP clientへ透過的な再送queueを挟む案は、操作ごとの冪等性、利用者、契約version、競合、validationを通信層だけでは安全に判断できないため採用しない。
- 入力Draftを端末へ自動保存する案は、復元、暗号化、容量、削除条件が現在の要件にないため採用しない。

## 影響

- オフライン時またはアプリ終了後に更新要求を自動再送しない。
- 画面またはflowを離れると未送信Draftは破棄される。
- 起動時のローカルDB整合性検査とログアウト時の未送信件数確認が不要になる。
- 更新失敗、再試行、version競合をオンライン経路だけで検証できる。

## 検証

- API成功、通信失敗、timeout、認証失敗、validation、version競合の状態遷移をunit／widget testで確認する。
- 更新APIへ同じoperation ID／idempotency keyが渡ることをcontract testで確認する。
- `mise run architecture:validate`、`mise run generate:dart:check`、関連testを実行する。

## 再評価条件

アプリ終了後の更新保持、自動再送、background同期、またはオフライン業務継続が製品要件として追加された場合、保存対象、暗号化、容量、ユーザー分離、競合解決、migration、復旧運用を含む新しいArchitecture Decisionとして再設計する。
