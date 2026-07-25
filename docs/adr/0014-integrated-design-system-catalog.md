# ADR 0014: Design system catalogをWidget sourceへ統合する

- Status: Superseded
- Date: 2026-07-25
- Supersedes: ADR 0011
- Superseded by: ADR 0015

## 文脈

独立した`apps/design_system_catalog`にWidgetbookの登録とKnobを手書きすると、
`packages/design_system`のWidget constructorとcatalog use caseに同じ引数対応が
分散する。Widget API変更時にcatalog更新を忘れられ、package分離そのものが
作業漏れの原因になる。

Widgetbook entrypointと生成use caseはbusiness appのproduction entrypointから
到達しない。内部workspace packageである`design_system`から開発ツールの依存解決を
完全に隔離する利益より、Widgetとcatalogを同じsource of truthに置く利益が大きい。

## 決定

- `apps/design_system_catalog`を廃止し、Widgetbook entrypoint、Web shell、use case、
  fixture、生成物を`packages/design_system`へ統合する。
- 通常の公開entrypointは`lib/design_system.dart`、catalog entrypointは
  `lib/widgetbook.dart`に分け、前者からcatalog codeをexportしない。
- `lib/src/widgets`の公開`StatelessWidget`を構造から自動検出し、追加annotationなしで
  constructorからKnob付きPlayground use caseを生成する。
- 対応型は決定的なKnobまたは汎用fixtureへ変換する。生成できないrequired型は
  黙って除外せず生成を失敗させ、必要になった時点で型対応または手動use caseを追加する。
- 複数引数のconstructor不変条件を持つ型は独立Knobへ展開せず、公式の手動
  `@UseCase(type: ...)`で関連引数を一組として構築する。この公式annotationを
  自動生成からの除外判定にも使用し、別の除外設定を作らない。
- 固定状態とfunction-based feedback surfaceは同じpackage内の手動use caseで表す。
- `mise run generate:dart`でconstructor use caseとWidgetbook navigation treeを生成し、
  `mise run generate:dart:check`でstale outputを拒否する。
- Widgetbook Cloudや外部visual regression serviceは導入しない。

## 却下案

- 独立catalog appを維持する案は、Widget constructorとUse Caseの二重管理を残す。
- Widgetごとのopt-in annotationは、付与漏れによってcatalogから黙って欠落するため
  採用しない。
- 全Use Caseの手書きは現在のconstructor対応を重複させるため、固定状態や関数APIなど
  自動生成できない表現に限定する。

## 帰結

- Widget APIとcatalog引数対応のmirror sourceがなくなり、追加・変更の作業漏れを減らせる。
- `design_system`の依存解決にはWidgetbookとgenerator関連packageが加わるが、通常の
  公開entrypointからcatalog codeへ到達させない。
- constructor generatorの対応型を保守する必要がある。独自annotationや設定DSLは持たない。
- catalog生成物とnavigation treeをcommitする。

## 検証

- generator unit testで型別Knob、default値、汎用fixture、未対応型の失敗を確認する。
- architecture validationで公開`StatelessWidget`と生成Use Caseの対応、およびproduction
  entrypointからcatalogがexportされないことを確認する。
- design system test、生成差分検査、Widgetbook Web buildを実行する。

## 再評価条件

- 型だけでは安全なfixtureを決定できないWidgetが反復して追加される場合。
- generatorの保守量が手書きUse Caseの重複量を上回る場合。
- catalog codeがproduction成果物へ含まれる証拠が得られた場合。
