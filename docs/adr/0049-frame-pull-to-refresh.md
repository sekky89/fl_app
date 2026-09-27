# ADR 0049: Frameで任意のPull-to-refreshを提供する

- Status: Accepted
- Date: 2026-09-27
- Extends: ADR 0048のFrameの共通操作

## 文脈

ユーザー要件として、Frameにcallbackを渡した場合にPull-to-refreshを有効にする。共通の操作と進捗表示を集約しつつ、ADR 0048の画面固有の失敗表示・業務処理の境界を維持する必要がある。

## 決定

AppScreenFrameに任意の`RefreshCallback? onRefresh`を追加する。Flutter標準のRefreshIndicatorでジェスチャーと実行中の重複操作を扱い、返されたFutureの完了までindicatorを表示する。FrameはproviderやRepositoryへ依存せず、エラー分類や自動再試行を追加しない。ScreenがViewModelのactionへ接続し、業務状態と失敗を既存の責任者で扱う。

Screenは空表示も含めて縦ScrollViewを本文に構成する。FrameはAlwaysScrollableScrollPhysicsを既定のplatform physicsに合成し、短い本文でも更新できるようにする。Screenが明示するphysicsは優先する。スクロール対象は標準の通知depth判定に従い、内側の独立したスクロールには反応しない。Screen loadingの操作遮断は引き続き適用する。

## 却下案

- 外部パッケージ追加: 必要な挙動はFlutter標準で提供される。
- Frameからデータ取得: Screen／ViewModel／Storeの所有境界を越える。
- 本文全体を別のScrollViewで包む: 既存のListViewやExpandedの制約、遅延構築とスクロール所有を壊す。

## 帰結

利用側はcallbackの指定で更新操作を有効にできる。非スクロール本文はScreenでScrollViewに構成する必要がある。callback未指定の既存画面の動作は変わらない。今回の変更では特定の業務画面の再取得操作には接続しない。

## 検証

Android／iOSのThemeで空・短い・長い一覧のドラッグ、Future待機と重複抑止、完了後の再実行、callback未指定、Loading中の操作遮断と本文維持をwidget testで確認する。host上のwidget testは実機のジェスチャーやVoiceOver／TalkBackの検証を代替しない。

## 再評価条件

非スクロール本文やNestedScrollViewを含む複数viewportで共通の更新対象選択が必要になった場合、実際のScreen構成をもとに契約を再検討する。
