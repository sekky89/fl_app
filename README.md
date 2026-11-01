# fl_app

Flutterを中心としたDart Pub workspaceです。

設計文書は[設計・開発ドキュメント](docs/concept.md)から参照してください。共通ガイドと、このリポジトリの採用設定・業務仕様を分けて記載しています。

## 構成

- repository root: iOS／Androidを主対象とするFlutterアプリ兼Pub workspace root
- `packages/design_system`: 共有デザインシステム
- `packages/image_recognition`: 画像認識SDKとの境界
- `backend`: Cloudflare Workers／D1のバックエンド（[起動と検証](backend/README.md)）

依存関係はルートの`pubspec.yaml`と`pubspec.lock`で一元管理します。初回セットアップと依存更新はリポジトリルートで
`mise run pub:get`を実行してください。

依存packageをmajor versionも含めて更新する場合は`mise run dependencies:upgrade`を実行します。
Pub workspace、独立したarchitecture lint、3つのBun projectのmanifestとlockfileを更新するため、
差分を確認し、`FNOX_PROFILE=dev mise run verify:poc`と変更対象のnative buildを検証してください。
toolchainは`mise upgrade --local --bump --no-prune`で更新し、JavaとGradle等の互換性も確認します。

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
- `mise run coverage`: アプリ・design_system・image_recognitionのlibrary coverageを計測し、LCOVを出力
- `mise run coverage:widgetbook`: 開発専用Widgetbookを独立して計測
- `mise run test:business-app -- test/<path>_test.dart`: Very Good CLIで指定したテストを実行
- `mise run architecture:validate`: layer許可依存グラフ、構造、生成規約、Analyzer Pluginのrule test／解析を一括検証
- `mise run architecture:lints`: architecture lintのrule testとworkspace解析を実行
- `mise run architecture:lints:test`: architecture lintのrule testだけを実行
- `mise run backend:dev`: dev profileでローカルWorkerとD1を起動
- `mise run backend:check`: WorkerのOpenAPI生成同期、型、認証・D1統合テスト、ビルドを検証
- `mise run backend:api:generate`: OpenAPIからWorkerの契約型・経路・入力検証を再生成
- `mise run flavor:validate`: flavor対応表とfnox／Android／iOS設定の整合性を検証
- `mise run verify:poc`: analyze、全test、Web build、architecture／OpenAPI／Codex設定検証をまとめて実行

Dart／Flutterのテストタスクは、miseが固定版のVery Good CLIをリポジトリ専用の`.pub-cache`へ自動導入して実行します。バックエンドの検証は`backend:check`で実行します。

## Dart／Flutter lint

全workspaceで`very_good_analysis 11.0.0`を共通の基準にします。Very Good CLIはテスト等の実行ツールで、
lintルールは別パッケージのVery Good Analysisが提供します。11.0.0はこのworkspaceのDart 3.13と互換性があり、
依存とincludeを固定してルールの意図しない変更を防ぎます。

- 型安全性: strict casts／inference／raw types、dynamic呼び出しの検出
- 非同期・リソース: Futureの待機漏れ、StreamSubscriptionのcancel漏れ、sinkのclose漏れ
- Flutter: 非同期処理後のBuildContext使用、WidgetのKey、constの活用
- 保守性: importと依存の整列、公開APIのドキュメント、ignore理由、不要な記述の検出
- Riverpod: 既存の公式Analyzer Pluginによるprovider検査を継続

例外は`analysis_options.yaml`に理由付きで明示します。行幅は既存の120文字を維持し、末尾カンマはDart formatterに
任せます。単一操作のinterfaceはRepository／Serviceの契約として許可します。生成コードは解析対象から除外します。
Very Good Analysisが既定で抑制する`close_sinks`も有効にしています。

`mise run analyze`はinfoを含む指摘があれば失敗します。IDEとpre-pushでも同じ設定を使います。
既存コードに違反があってもルールを緩めず、コード側を修正します。

プロジェクト固有のDart規約は`tools/architecture_lints`の公式Analyzer Pluginで検査します。domain／infrastructureの
Riverpod import、productionでの独自ProviderContainer生成、Repositoryのmutable field、ScreenからのRepository provider
直接参照を検出します。解決済みASTを使い、import alias、型、継承を考慮します。IDEと`mise run analyze`で同じ診断を
表示し、`--fatal-infos`により違反時は失敗します。既存Semgrepの4ルールはこのPluginへ移行しました。
Plugin設定を変更した後はIDEのDart Analysis Serverを再起動してください。依存グラフ・workspace構造・生成同期などの
repository全体の検査は既存ツールを継続します。ルールの詳細と抑制方法は[Plugin README](tools/architecture_lints/README.md)を参照してください。

## Coverage

公式共通の合格率はありません。このプロジェクトでは**手書きlibrary全体のline coverage 80%、重要な業務ロジック90%以上**を
改善の目安として提案します。閾値による強制停止は導入せず、まず実測値を確認します。数値だけを上げるテストや、
未テストの業務処理を除外する対応は避け、異常系・境界値・状態遷移・副作用もテストで確認します。

`mise run coverage`は導入済みのVery Good CLIでunit／widget testを実行し、各packageの`coverage/lcov.info`を出力します。
専用の計測コードや新しい依存は追加しません。個別計測は`coverage:business-app`、`coverage:design-system`、
`coverage:image-recognition`で実行できます。`--show-uncovered`で未カバーのファイル・行を表示します。
必要になった段階で`--min-coverage=80`による合格率のチェックも既存CLIで追加できます。

生成ディレクトリ、生成suffix、生成localizationはCLIのcoverage算定と未カバー行表示から除外します。
Very Good CLIの除外指定は、既に収集された生成コードのrecordをLCOVから削除する機能ではありません。
LCOVを別のviewerで表示する場合は、そのviewerにも同じ除外設定が必要です。
対象は各packageの`lib/`で、そこに配置された開発用catalog／fixtureも含みます。Widgetbookは開発専用のため別計測、
api_clientは生成専用のため集計対象外、TypeScriptバックエンドと実機integration testはこの計測に含めません。
Widgetbookの既存golden失敗は独立taskの失敗として扱います。

`--collect-coverage-from=all`により未importのファイルも0%として含めます。ただしVery Good CLI 1.5.0は、そのファイルの
分母を実行可能行ではなくコメント等を除いた文字行から推定します。branch coverageや実機品質の保証には使いません。
テストが失敗した計測結果は採用しません。LCOVはGit管理対象外です。

## バージョン／環境管理

アプリの`pubspec.yaml`のバージョンはCiderで管理します。`mise run version`で確認し、`mise run version -- 0.2.0+2`で明示的に設定します。`mise run version:bump -- patch --bump-build`のように更新すると、ストア向けbuild numberも増やせます。Ciderはmiseから固定版をリポジトリ専用の`.pub-cache`へ導入します。

flavorは`FNOX_PROFILE`で`dev`、`stg`、`prod`のいずれかを必ず選択します。未指定のdebug／buildは
開始前に失敗します。対応表の正本は
`config/flavors.json`で、debug／build開始前とpre-pushでfnox profile、native identifier、表示名、icon、Schemeとの
不整合をfail-fastします。
Auth0について静的に検証するのは、fnox上のdomain/client ID宣言とnative application ID／bundle ID、callback schemeの
対応材料までです。tenantに登録された完全なcallback URLとの一致は、実Auth0環境を用いる統合検証で別途確認します。

検証項目と実機計測条件は[品質基盤と移行状況](docs/project/quality.md)を参照してください。

## Marionette／Patrol MCP

Debug buildでは`MarionetteBinding`を初期化します。Material標準ButtonはMarionetteが組み込みで操作対象として扱います。Release buildは通常のFlutter bindingを使用します。Patrol／integration testのentrypointは専用bindingを使用し、Marionette bindingと同じprocessで併用しません。

MCP serverはアプリやリポジトリで管理する依存ではありません。各開発者が利用するAI toolへglobalに導入・登録します。

```sh
dart pub global activate marionette_mcp
```

生成された`marionette_mcp`をstdio MCP serverとして登録します。native Patrol scenarioを追加する段階で`patrol_mcp`も別途globalに導入・登録します。アプリの`pubspec.yaml`や共有MCP設定へ追加しません。

アプリをdebug起動し、Flutterが出力するVM service URIへMarionette MCPを接続します。Marionetteによる探索結果のうち継続保証する重要flowは、widget／integration／Patrol testへ変換します。

旧デモのintegration／Patrol smokeは廃止しています。物流フローのnativeシナリオとrunner設定は、実機検証を整備する段階で追加します。
