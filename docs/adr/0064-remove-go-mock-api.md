# ADR 0064: Go製mock APIを廃止する

- Status: Accepted
- Date: 2026-10-11
- Supersedes: ADR 0019、0021、0022、0029、0037、0050のGo製mock APIの維持・生成・検証に関する部分

## 文脈

バックエンドはCloudflare Workerへ移行し、同じOpenAPIからWorkerの型・経路・入力検証とFlutter clientを生成している。Go製mock APIは認証を検証しない独立fixtureとして残り、実際のWorkerと異なる実装・生成系の保守が必要になっていた。利用者から現行バックエンドに合わせた削除の要求があった。

## 決定

- `tools/mock_api`、Go toolchain指定、専用mise taskを削除する。
- ローカル開発は既存の`backend:dev`を使用する。
- 全体testとOpenAPI変更時の推奨検証は、Go mockの代わりに既存の`backend:check`を実行する。Workerの生成同期、型、HTTP契約、認証・組織分離、D1統合とdry-run buildを検証する。
- Flutter adapterのunit testとclient生成差分検証を維持する。過去のADR・検証報告は当時の記録として保持する。

## 却下案

- Go mockを維持する案は、実際のWorkerと異なる認証・永続化の挙動と、別の生成系の保守が残るため採用しない。
- Go mock専用チェックを削除するだけの案は、全体testとOpenAPI変更時の検証からバックエンドが抜けるため採用しない。

## 帰結

Goの導入と別サーバーの生成が不要になる。ローカルAPIの認証・DB挙動はWorkerに従い、mock固有のheaderやfixture制御は利用できなくなる。Worker検証はFlutter clientからの実HTTP接続を保証するものではなく、その経路はアプリの統合検証で別途確認する。全体testにもbackend依存とdev profileによるdry-run buildの前提が加わる。

## 検証

- OpenAPI変更に対する検証taskの選択を既存のchange impact testで確認する。
- `backend:check`で現行Workerの契約・認証・D1とビルドを確認する。
- 現行コード、task、案内にGo mockへの実行参照が残っていないことを検索とGit差分で確認する。

## 再評価条件

- Workerとadapterの既存検証では表現できない、独立したHTTP fixture serverの具体的な要求が確定した場合。
