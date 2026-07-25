# ADR 0011: Widgetbookを独立catalog appとして導入する

- Status: Accepted
- Date: 2026-07-25
- Supersedes: なし

## 文脈

`design_system`のTheme、token、共有Widgetをアプリ画面から独立して確認する手段が
必要である。同時に、Flutterコード短縮案としてWidget／BuildContext extension、
factory、record、generator等を検討したが、行数だけを基準に一括導入すると責務と
Widget treeを隠す可能性がある。

## 決定

Widgetbookを`apps/design_system_catalog`の開発専用Flutter Web appとして配置する。
catalogは`design_system`の公開APIだけに依存し、手書きuse caseで公開visual
primitiveとfoundationを列挙する。起動、test、Web buildは`mise`を入口とする。

最適化パターンは`docs/code_optimization_patterns.md`の採用条件に従う。命名済み
small Widget、sealed state、局所record、既存generator、constを適用し、globalな
Widget extension、BuildContext service locator、万能Widget factory、汎用query／
cache frameworkの先行導入は行わない。

## 却下案

- `design_system`へWidgetbook依存とuse caseを置く案はproduction依存を増やし、
  catalog fixtureと公開primitiveの所有を混在させる。
- `business_app`へcatalogを置く案はRiverpod、routing、外部plugin、flavorを
  design system確認の前提にする。
- annotation／generatorを初期導入する案は、現在のcomponent数では手書きcatalog
  より依存と生成管理の負担が大きい。
- Widget extension／factoryへの一括変換は、layoutとWidget identityを不透明にする。

## 帰結

- Widgetbookはmobile本番artifactへ含まれない。
- Web上でlight／dark、viewport、text scale、alignmentを切り替えられる。
- catalog追加だけではcomponentのbehavior、Semantics、実機accessibilityを
  検証済みとは扱わない。
- app固有`ui/core`を将来catalog化する場合は、business app所有の別scopeとして
  dependency方向を再評価する。

## 検証

- catalog structure／smoke test、workspace analyze、Widgetbook Web buildを実行する。
- architecture validationでworkspace membershipと既存境界を確認する。
- 主要component変更時はdesign system側のwidget testも維持する。

## 再評価条件

- component数が増え、手書き登録の同期漏れが反復した場合。
- goldenまたはWidgetbook Cloudを含むvisual regression運用を導入する場合。
- app固有componentを同一catalogへ含める要件が発生した場合。
