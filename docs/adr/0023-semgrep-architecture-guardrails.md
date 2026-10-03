# ADR 0023: SemgrepでDart architecture guardrailを検査する

- Status: Superseded
- Superseded by: [ADR 0051](0051-analyzer-plugin-architecture-guardrails.md)
- Date: 2026-08-23

## 文脈

Riverpodのprovider scopeやMVVMの依存方向には、Analyzer pluginで扱える型／lint規則と、既存の
TypeScript製architecture validatorで扱うrepository全体の構造規則がある。一方、Dart AST上の
禁止呼び出しや特定層のimportを追加するたびに独自parserを実装すると、規則本体より検査基盤の
保守負担が大きくなる。

state設計では、同じ業務上の事実をdata access境界とViewModelの表示用fieldへ複製することを
避ける必要がある。ただし、その二つが同じ意味か、正本から再計算できるprojectionか、未保存入力等の
別stateかは名前や構文だけでは安全に判定できない。

## 決定

- Semgrepを`mise`のpipx backendでversion固定し、部分実行entrypointを
  `mise run architecture:semgrep`、pre-push／完了判定用の統合entrypointを`mise run architecture:validate`とする。
- ruleと公式形式のrule testを`tools/semgrep/rules`で所有する。
- 初期ruleは、domain／dataからのRiverpod import、production codeでの独自`ProviderContainer`、
  composition外のView／ViewModel／ControllerからのRepository provider直接参照を拒否する。
- rule testとproduction code scanを一つの部分taskで連続実行し、依存グラフ等と同じ
  `architecture:validate`から必ず実行する。`verify:poc`とpre-pushは統合taskだけを呼ぶ。
- Semgrepの匿名metricsは品質ゲートで無効化し、外部registry ruleへ依存しないlocal configを使用する。
- commit前の新規production sourceも検査するため、scan対象の`lib`ではGit追跡状態による除外を無効化する。
- 同一意味のstateの二重保持、scopeの妥当性、UseCase導入要否はSemgrepで推測せず、
  `docs/concept.md`、architecture test、semantic reviewで判断する。

## 却下案

- すべてをcustom_lint／Analyzer pluginへ実装する案は、Dart解析との統合は強いが、少数の禁止patternに
  対して独自pluginの実装・互換追従コストが大きい。
- 既存のTypeScript validatorへDart構文解析を追加する案は、検査基盤の独自性とparser保守を増やす。
- state field名を規則化して二重保持を検出する案は、意味の異なるstateを誤検出し、名前変更で回避できる。
- Semgrep registryのcommunity ruleを直接品質ゲートへ指定する案は、未reviewのrule変更でbuild結果が
  変わるため採用しない。

## 帰結

- Semgrep配布のためPythonとuvをdevelopment toolとして`mise.toml`へ固定する。first-partyの
  repository check実装をPythonへ戻すものではなく、Bun／TypeScript validatorの所有範囲は維持する。
- AST patternで明確に判定できる規則は、test fixtureと併せて追加できる。
- SemgrepのDart parser差分とCLI更新はdependency update時にrule testで検証する必要がある。
- architectureの健全性をSemgrepだけで証明したとは扱わない。

## 検証

- 各ruleに`ruleid`と`ok`のfixtureを置き、`semgrep test tools/semgrep/rules`が成功する。
- `mise run architecture:semgrep`がproductionの`lib`をscanし、違反時にnon-zeroで終了する。
- `mise run architecture:validate`から同taskが実行され、`verify:poc`とpre-pushのどちらでも省略されない。

## 再評価条件

- Dart Analyzer／custom_lintが同等の規則を低い保守コストで表現できるようになった場合。
- Semgrepが対象host OS、Dart syntax、またはoffline／local rule実行を継続supportしなくなった場合。
- 誤検出／見逃しが規則の便益を上回った場合。
