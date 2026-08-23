# ADR 0015: Widgetbook Use Caseを所有Widgetへ同居させる

- Status: Accepted
- Date: 2026-07-26
- Supersedes: ADR 0014
- Updated: 2026-08-24

## 文脈

ADR 0014では公開`StatelessWidget`のconstructorを解析し、中央の生成ファイルへ
Knob付きUse Caseを出力した。しかし、意味のある初期値、複数引数の不変条件、
操作を伴うsurfaceは型情報だけでは決められず、手動Use Caseとの二系統になった。
Widgetの変更時に所有sourceと中央生成物を往復する構造は、統合によって解消したかった
対応箇所の分散を再導入していた。

## 決定

- 公開`StatelessWidget`の公式`@UseCase(type: ...)`は、対象Widget定義の直後へ置く。
- Knobとconstructor引数の対応は明示的に記述し、独自Use Case generatorを持たない。
- function-based surfaceとfoundation specimenも、それぞれの所有sourceへ置く。
- `widgetbook_generator`によるnavigation treeだけを生成物として維持する。
- `lib/design_system.dart`ではproduction symbolだけを`show`で列挙する。

## 却下案

- 中央の生成Use Caseを維持する案は、生成不能な例外との二系統と対応箇所の分散を残す。
- 手書きsourceをgeneratorが直接更新する案は、既存コードを壊さず再生成する契約が複雑になる。
- Widgetごとの隣接生成ファイルは物理的な分離を残し、現在のcomponent数では保守上の利益がない。

## 帰結

- Widget APIとcatalog表現を一か所で確認できる。
- Use Case追加時の記述量は増えるが、意味のある状態と不変条件をreviewできる。
- Widgetbook依存はWidget sourceから参照されるが、business appから不要なcatalog symbolは
  tree shakingされ、通常の公開APIにも露出させない。
- 独自generator、analyzer依存、generator test、中央Use Caseファイルを削除できる。

## 検証

- architecture validationで、公開`StatelessWidget`と同じsourceに対応する
  `@UseCase(type: ...)`が存在することを確認する。
- `mise run generate:dart:check`で公式navigation treeの同期を確認する。
- design system testとWidgetbook Web buildで全Use Caseの描画を確認する。

## 再評価条件

- WidgetbookまたはDartの公式機能で、所有sourceとの対応を失わずにUse Caseを宣言できる
  安定した自動生成方式が提供された場合。
- component数の増加により、同居Use Caseの保守コストが反復して問題化した場合。

## ADR 0018との関係

実行可能な`main()`とアプリScreen Use CaseはADR 0018どおり`apps/widgetbook`が所有する。
Design System側はWidgetbookをdev dependencyに限定し、同居Use Caseをproductionの`show` exportから除外する。
production applicationのplugin metadataにWidgetbook由来pluginが入らないことを検査し、この境界が崩れた場合は
隣接するdev-only sourceへの分離を再評価する。
