# ADR 0038: ビルド時のアプリ設定を Flutter 標準機能で受け渡す

- Status: Superseded
- Superseded by: ADR 0052
- Date: 2026-09-23
- Supersedes: なし

## 文脈

起動設定の取得に iOS／Android 共通の独自 MethodChannel と native 側の設定項目を設けていた。flavor 名と、API・認証用の値を Dart 側へ渡すためだけの実装が重複していた。

## 決定

- ネイティブ flavor 名は Flutter の `appFlavor` を使用する。
- `mise` task で選択した `fnox` profile が export する環境変数を、既存のビルド入口が直接読む。`config/flavors.json` の必須項目を検証し、ネイティブビルドではそれぞれを Flutter の `--dart-define` 引数へ変換する。各値の個別指定を開発者へ要求しない。
- アプリ内では `String.fromEnvironment` でコンパイル済みの値を読む。設定取得用 MethodChannel、生成 Dart ソース、中間 `.env` ファイルは使わない。
- Android の認証 callback に必要な `AUTH0_DOMAIN` の native manifest 設定は維持する。
- iOS の HTTPS callback に必要な Associated Domains entitlement は `webcredentials:$(AUTH0_DOMAIN)` とし、`fnox` が export した同じ値を Xcode の build setting 展開に使用する。すべての flavor／build configuration で Runner に適用する。

## 却下案

- 設定取得専用 MethodChannel は Flutter 標準の flavor とコンパイル定義に重複するため採用しない。
- 中間 `.env` ファイルや生成 Dart ソースは、管理・破棄する成果物を増やすため採用しない。

## 帰結

環境変数は Flutter が自動的にアプリの Dart 定数へ引き継ぐわけではないため、ビルド入口での引数変換は必要である。埋め込む値はアプリ利用者から解析可能であり、秘匿資格情報は含めない。

## 検証

flavor 契約、Flutter 引数、起動設定のテストで値の伝搬と欠落時の失敗を確認する。

## 再評価条件

新たなアプリ内実行時設定が必要になった場合にこの境界を見直す。
