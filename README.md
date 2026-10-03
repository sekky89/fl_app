# fl_app

Flutterを中心としたDart Pub workspaceです。

## 構成

- repository root: iOS／Androidを主対象とするFlutterアプリ兼Pub workspace root
- `packages/design_system`: 共有デザインシステム
- `packages/image_recognition`: 画像認識SDKとの境界

依存関係はルートの`pubspec.yaml`と`pubspec.lock`で一元管理します。初回セットアップと依存更新はリポジトリルートで
`mise run pub:get`を実行してください。

## 開発コマンド

すべてリポジトリルートから実行します。

- `mise run debug ios -- <Flutterの追加引数>`: iOSアプリを起動。接続実機が複数でもboot済みSimulatorが1台なら自動選択
- `mise run debug android -- <Flutterの追加引数>`: Androidアプリを起動
- `mise run debug:web -- <Flutterの追加引数>`: fnoxの`WEB_PORT`でWeb開発サーバーを起動し、ready後に既定ブラウザを開く
- `mise run build:ios -- <Flutterの追加引数>`: iOSをビルド
- `mise run build:android -- <Flutterの追加引数>`: Android App Bundleをビルド
- `mise run build:web -- <Flutterの追加引数>`: Webをビルド
- `mise run clean`: アプリのFlutter生成物を削除
- `mise run pub:get`: workspace全体の依存関係を解決
- `mise run analyze`: workspace全体を解析
- `mise run test`: workspace全体のテストを実行
- `mise run test:business-app -- test/<path>_test.dart`: Very Good CLIで指定したテストを実行
- `mise run architecture:validate`: layer許可依存グラフ、構造、生成規約、Semgrep rule test／production scanを一括検証
- `mise run architecture:semgrep`: 調査時にSemgrep部分だけを実行
- `mise run api:mock:run`: HTTP性能・失敗系計測用のOpenAPI mock serverを起動
- `mise run test:mock-api`: mock serverのfixture／middleware testを実行
- `mise run test:mock-api-client`: strict mock serverを起動し、生成Dart clientとの実接続を検証
- `mise run api:mock:generate`: OpenAPIからstrict server codeを再生成
- `mise run api:mock:generate:check`: strict server codeがOpenAPIと同期していることを検証
- `mise run flavor:validate`: flavor対応表とfnox／Android／iOS設定の整合性を検証
- `mise run verify:poc`: analyze、全test、Web build、architecture／OpenAPI／Codex設定検証をまとめて実行
- `mise run test:integration -- -d <device-id>`: 指定deviceで主要なintegration smokeを実行

Dart／Flutterのテストタスクは、miseが固定版のVery Good CLIをリポジトリ専用の`.pub-cache`へ自動導入して実行します。Goのmock APIテストは従来どおり`go test`を使用します。

## Dart／Flutter lint

全workspaceで`very_good_analysis 10.3.0`を共通の基準にします。Very Good CLIはテスト等の実行ツールで、
lintルールは別パッケージのVery Good Analysisが提供します。10.3.0はこのworkspaceのDart 3.12と互換性があり、
依存とincludeを固定してルールの意図しない変更を防ぎます。

- 型安全性: strict casts／inference／raw types、dynamic呼び出しの検出
- 非同期・リソース: Futureの待機漏れ、StreamSubscriptionのcancel漏れ、sinkのclose漏れ
- Flutter: 非同期処理後のBuildContext使用、WidgetのKey、constの活用
- 保守性: importと依存の整列、公開APIのドキュメント、ignore理由、不要な記述の検出
- Riverpod: 既存の公式Analyzer Pluginによるprovider検査を継続

例外は`analysis_options.yaml`に理由付きで明示します。行幅は既存の120文字を維持し、末尾カンマはDart formatterに
任せます。単一操作のinterfaceはRepository／Serviceの契約として許可します。生成コードとSemgrepの違反fixtureは解析対象から除外します。
Very Good Analysisが既定で抑制する`close_sinks`も有効にしています。

`mise run analyze`はinfoを含む指摘があれば失敗します。IDEとpre-pushでも同じ設定を使います。
既存コードに違反があってもルールを緩めず、コードの移行は別途行います。

## バージョン／環境管理

アプリの`pubspec.yaml`のバージョンはCiderで管理します。`mise run version`で確認し、`mise run version -- 0.2.0+2`で明示的に設定します。`mise run version:bump -- patch --bump-build`のように更新すると、ストア向けbuild numberも増やせます。Ciderはmiseから固定版をリポジトリ専用の`.pub-cache`へ導入します。

flavorは`FNOX_PROFILE`で`dev`、`stg`、`prod`のいずれかを必ず選択します。未指定のdebug／buildは
開始前に失敗します。対応表の正本は
`config/flavors.json`で、debug／build開始前とpre-pushでfnox profile、native identifier、表示名、icon、Schemeとの
不整合をfail-fastします。
Auth0について静的に検証するのは、fnox上のdomain/client ID宣言とnative application ID／bundle ID、callback schemeの
対応材料までです。tenantに登録された完全なcallback URLとの一致は、実Auth0環境を用いる統合検証で別途確認します。

検証項目と実機計測条件は[`docs/poc_verification_runbook.md`](docs/poc_verification_runbook.md)を参照してください。

## Marionette／Patrol MCP

Debug buildでは`MarionetteBinding`を初期化します。Material標準ButtonはMarionetteが組み込みで操作対象として扱います。Release buildは通常のFlutter bindingを使用します。Patrol／integration testのentrypointは専用bindingを使用し、Marionette bindingと同じprocessで併用しません。

MCP serverはアプリやリポジトリで管理する依存ではありません。各開発者が利用するAI toolへglobalに導入・登録します。

```sh
dart pub global activate marionette_mcp
```

生成された`marionette_mcp`をstdio MCP serverとして登録します。native Patrol scenarioを追加する段階で`patrol_mcp`も別途globalに導入・登録します。アプリの`pubspec.yaml`や共有MCP設定へ追加しません。

アプリをdebug起動し、Flutterが出力するVM service URIへMarionette MCPを接続します。Marionetteによる探索結果のうち継続保証する重要flowは、widget／integration／Patrol testへ変換します。

Patrolの最小smokeは`patrol_test/app_smoke_test.dart`に置いています。native runner設定と`patrol_cli`の導入後、リポジトリルートから次のように実行します。

```sh
patrol test -t patrol_test/app_smoke_test.dart
```
