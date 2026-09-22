# ADR 0036: 起動認証をAuth0 Universal Loginへ統一する

- Status: Accepted
- Date: 2026-09-22
- Supersedes: なし

## 背景

従来の起動フローは、保存セッションがない場合にアプリ内Login画面を表示し、利用者の操作後にセッション設定をロードしていた。一方、認証情報の入力と認証UIはAuth0へ集約し、アプリ起動時に認証済み状態を確定する必要がある。

## 決定

- 起動時はAuth0 Credentials Managerから有効なセッションを復元する。
- 有効なセッションがなければ、起動処理からAuth0 Universal Loginを直ちに開く。
- 復元またはUniversal Login成功後にSession loadingを実行し、Login session scopeを構築する。
- Universal Loginのキャンセルまたは失敗時は固定のLogin画面を表示し、Universal Loginを再度開く操作だけを提供する。
- アプリ内にID、password、またはAuth0接続固有の認証フォームを実装しない。
- 明示的なlogoutではAuth0のlogoutを完了してからLogin sessionを終了する。

## 却下案

- 常にアプリ内Login画面を先に表示する案は、セッションがない場合にUniversal Loginを自動開始する要件を満たさないため採用しない。
- アプリ内に認証フォームを持つ案は、認証UIとcredential処理の責務がアプリへ漏れるため採用しない。

## 影響

- 未認証での初回起動時に外部認証UIへの画面遷移が発生する。
- Login画面は認証入力画面ではなく、キャンセルまたは失敗後の再試行導線になる。
- Auth0設定不備や利用不能は起動失敗として扱い、利用者キャンセルとは区別する。

## 検証

- 有効な保存セッションではUniversal Loginを開かずSession loadingへ進むことをunit testで確認する。
- 保存セッションがない場合はUniversal Loginを一度開き、成功後にSession loadingへ進むことをunit testで確認する。
- キャンセル時はLogin画面へ遷移し、再試行操作でUniversal Loginを再度開くことをwidget testで確認する。
- iOS／Android実機でUniversal Login callback、セッション復元、logoutを確認する。

## 再評価条件

複数IdPのアプリ内選択、組織選択、step-up認証、または端末共有向けの明示的なaccount chooserが要件化された場合に再評価する。
