# ADR 0001: 設計・実装原則

- Status: Accepted
- Date: 2026-07-20

## 背景

本PoCは中〜大規模アプリへ転用できる構成を検証する一方、将来予測に基づく過剰な層、抽象化、package、toolingを増やすと、検証対象より基盤の保守が目的化する。SOLIDの適用も、実際の責任境界ではなくclassやinterfaceの増加として解釈される可能性がある。

## 決定

YAGNI、KISS、手書きproduction code量の最小化、SOLIDを共通の設計・実装原則とする。競合時は、現在の要件を満たす最小で明示的な設計を優先する。

抽象化は、複数実装、外部I/O境界、独立したlifecycle、再利用、反復する変更軸のいずれかを確認できる場合に導入する。自動生成コードは手書きコード量の評価から除外するが、依存、生成時間、binary size、公開API、保守性は評価する。

Material標準Widgetの引数を転送するだけのDesign System wrapperは作らない。Buttonの見た目とshapeはThemeをsource of truthとし、画面内の強調度に応じて`FilledButton`、`FilledButton.tonal`、`OutlinedButton`、`TextButton`を直接選ぶ。安定した`SemanticId`は呼び出し側で明示し、loading等の独自契約が複数featureで反復した時だけ専用componentを再検討する。

## 却下案

- 将来の中〜大規模化を見越して、Clean Architectureの層やinterfaceを一律に先行実装する。
- コード行数だけを減らすために、異なる責務を汎用classや共有Widgetへ統合する。
- SOLIDを適用しやすくするため、すべてのclassにinterfaceを用意する。

いずれも現在の複雑性と変更経路を増やし、責任やlifecycleをかえって不明瞭にするため採用しない。

## 影響

- UseCase、package、共有Widget、provider、adapterは必要性を説明できる場合だけ追加する。
- Flutter／Dart標準機能と採用済みlibraryの標準構成を優先する。
- Material Buttonの標準variantとThemeを直接利用し、Design System componentがThemeを上書きしない。
- reviewでは、新しい抽象化やdependencyが解決する現在の問題と、より単純な代替案を確認する。
- 外部I/O、native SDK、永続化、時刻等の差し替えが必要な境界では、少量のinterface追加を許容する。

## 検証方法

- concreteなdiffのreviewで、不要な層、pass-through wrapper、単一実装しかなく差し替え理由もないinterface、所有者不明の共通化を確認する。
- 手書きproduction code、dependency、code generation step、実行経路が変更理由に対して過剰でないか確認する。
- architecture test、analyzer、unit／widget testで依存方向と公開境界を可能な範囲で機械的に検証する。

## 再評価条件

- 複数featureまたは複数appで同じ変更理由が反復する。
- 複数の実装をruntimeまたはtestで交換する要件が生じる。
- 現在の単純な構成が変更頻度、build時間、性能、test容易性の実測上の問題になる。
