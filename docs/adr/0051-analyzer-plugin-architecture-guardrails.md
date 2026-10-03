# ADR 0051: Dart architecture guardrailを公式Analyzer Pluginへ移行する

- Status: Accepted
- Date: 2026-10-03
- Supersedes: [ADR 0023](0023-semgrep-architecture-guardrails.md)

## 文脈

ユーザーから、SemgrepよりAnalyzer Pluginで精度を上げられる検査を移行する要求があった。
既存の4ルールはimportや禁止呼び出しを検査するが、名前だけでは同名の無関係なsymbol、
import alias、Repositoryの継承、fieldの宣言形式を十分に区別できない。
採用済みのDart SDKとRiverpod lintは公式Analyzer Pluginに対応している。

## 決定

- Semgrepの4ルールを、`tools/architecture_lints`が所有する公式Analyzer Pluginへ移行する。
  domain／infrastructureからのRiverpod import、productionでの独自ProviderContainer生成、
  Repositoryのmutable field、ScreenからのRepository provider直接参照を検査する。
- 解決済みASTと型・参照情報を使う。Repositoryは既存の`*Repository`契約とその実装・継承関係で
  識別し、private／public、初期値の有無、instance／staticによらずmutableなfieldを検出する。
  Riverpodの型を使用しない同名クラス・メソッドは拒否しない。
- 生成コードとtest codeは対象外にする。既存のbootstrap directoryとUIのflow directoryの
  例外は維持する。`app/bootstrap.dart`というファイル名自体は例外にしない。
- Pluginはstandaloneの開発用Dart packageとし、アプリのworkspace／runtime依存に追加しない。
  root `analysis_options.yaml`から相対pathで読み込み、IDEと`mise run analyze`で同じ診断を使う。
- Plugin hostの依存解決はアプリのlockfile外で行われるため、Plugin APIとAnalyzerの互換versionを
  package側で固定する。SDK／Riverpod lint更新時にはPluginの互換性も検証する。
- `architecture:lints:test`をruleの回帰テスト、`architecture:lints`を回帰テストとworkspace解析の
  部分入口とする。`architecture:validate`は既存構造validatorとこの部分入口を必ず実行する。
  Semgrepのrule、task、専用tool依存は撤去する。
- repository全体の構造・依存グラフ・生成同期は既存validatorの責務を維持する。
  stateの意味や寿命の妥当性は型情報だけで推測せず、semantic reviewと動作テストで確認する。

## 却下案

- SemgrepとPluginで同じ4ルールを二重実行する案は、検査範囲と例外の乖離を招くため採用しない。
- 全repository validatorをPluginへ移す案は、Dartファイル外の構造・設定検査まで移す便益がない。
- 文字列・クラス名の照合だけをPluginへ移す案は、移行の目的である参照解決による精度改善を得られない。

## 帰結

- IDEで該当sourceへ診断を表示でき、CLIの`--fatal-infos`で品質ゲートを失敗させられる。
- Repositoryのfield検査は既存Semgrepのprivate・初期値付きfieldより広い宣言形式を検出する。
- Plugin API／Analyzerとの互換追従とruleの回帰テストをプロジェクトが所有する。
- アプリの実行時依存やplatform挙動は変更しない。

## 検証

- 各ruleで違反、許可例、alias、型・継承、generated／test／許可directoryを回帰テストする。
- 実際のworkspace解析でPluginの診断と失敗終了を確認し、違反fixtureの除去後に成功を確認する。
- `mise run architecture:validate`、`mise run analyze`、Plugin自体の解析を通す。

## 再評価条件

- 公式lintが同じ契約を扱えるようになった場合。
- Analyzer APIの互換追従コスト、解析時間、誤検出／見逃しが便益を上回った場合。
- Repositoryやproviderの契約・所有境界が変更された場合。
