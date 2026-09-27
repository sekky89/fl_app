# ADR 0046: Screen loading 中も本文を維持する

- Status: Accepted
- Date: 2026-09-27
- Supersedes: なし

## 文脈

従来の `AppScreenFrame` は loading 時に本文を進捗表示へ置き換え、画面内 Widget の状態やスクロール位置を破棄していた。遷移先 Screen が生成された時点で取得を開始しても、完了まで本文は表示できなかった。

## 決定

- Screen はデータ未取得でも本文を build し、到着後に更新する。
- `AppScreenFrame` は本文をマウントしたまま、Screen loading 時に操作を遮る overlay と進捗表示を重ねる。
- Loading の真偽と表示文言は Screen／ViewModel 側が決め、Frame は表示と操作遮断を担当する。
- 取得失敗など本文を継続できない状態は、型付きの失敗表示として別に扱う。

## 却下案

- Loading のたびに本文を進捗表示へ置き換える案は、Widget の状態を不要に失うため採用しない。
- すべての通信を App 全体の Loading に連動させる案は、画面固有の操作を過度に遮るため採用しない。

## 帰結

- 遷移アニメーション中に取得が完了すれば、その時点のデータをそのまま表示できる。間に合わない場合だけ overlay が見える。
- 画面全体の操作を遮る間も本文の Element は維持される。

## 検証

- Widget test で overlay 中の本文の存在、解除後の Element 同一性、操作遮断、Semantics identifier を確認する。
- 対象 Screen の取得・送信中表示と失敗表示をアプリテストで確認する。

## 再評価条件

- 本文を構成すること自体が取得完了まで不可能な Screen 要件が現れた場合。
