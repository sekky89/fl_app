# ADR 0018: 単一Widgetbook mainでアプリScreenを合成する

- Status: Accepted
- Date: 2026-08-16
- Updated: 2026-08-24

## 文脈

ADR 0015ではDesign System primitive／componentのUse Caseを所有sourceへ同居させる。
Widgetbook runtimeのtransitive native pluginをproduction applicationへ登録させない境界も維持する必要がある。
production依存境界を守りながら、Riverpodやアプリlocalizationへ依存する実Screenと、
検索、tab、filter等のアプリ状態を組み合わせるfull-screen patternも同じWidgetbookから確認する
必要がある。後者をDesign Systemに置くと画面状態の所有境界が曖昧になり、Design Systemからroot
applicationへの依存は循環を作る。一方、root applicationへWidgetbookを依存させるとproduction
packageへ開発toolが混在する。

## 決定

- Design System primitive／component／foundation／specimenの`@UseCase`は各所有sourceへ同居させ、生成navigation fragmentだけを`packages/design_system/lib/src/catalog/widgetbook`に置く。
- `packages/design_system`のWidgetbook runtime／annotation／generatorはdev dependencyに限定する。Use Case symbolは通常の`design_system.dart`の明示的`show` exportから除外し、生成fragmentは専用`widgetbook_catalog.dart` entrypointだけをcatalog appへ公開する。
- アプリ状態と操作を組み合わせるfull-screen patternはroot applicationのScreenとViewModelが所有し、
  Design System catalogにspecimenとして残さない。
- 実行可能なWidgetbook `main()`とWeb shellは`apps/widgetbook`だけに置き、Design Systemの生成fragmentとアプリUse Caseを一つのtreeへ合成する。
- `widgetbook_catalog`はroot applicationとDesign Systemへ一方向に依存し、一つのUse Case treeを生成する。
- アプリScreenとアプリ所有のfull-screen patternのUse Caseとfixtureは`widgetbook_catalog`が所有する。Use Caseは実Screenだけを定義し、
  唯一の`main()`に置くroot `ProviderScope`から、決定的なViewModel stateまたはRepository mockを注入する。
- アプリScreenは`[App Screens]` category配下に置く。
- aggregate navigationではDesign System treeを`[Design System]` category配下に置き、
  `[App Screens]`と所有境界を明示する。

## 却下案

- Design System Use Caseを中央のcatalog sourceへ集約する案は、所有sourceとの往復と追加漏れを再導入するため採用しない。
- 二つ目のWidgetbook executableを追加する案はcatalogを分断するため採用しない。
- root applicationへWidgetbookを直接依存させる案はproduction依存境界を侵食するため採用しない。

## 帰結

- Design Systemの通常依存とproduction applicationのplugin graphからWidgetbook由来pluginを除外しつつ、単一Widgetbookの探索体験を維持できる。
- Design System部品とUse Caseを同じpackageで変更でき、追加漏れと別directoryを探すコストを減らせる。
- full-screen patternの状態と操作はroot applicationのMVVM境界で実装され、Design Systemは
  業務知識を持たないprimitive／componentに留まる。
- root applicationはWidgetbookを知らず、app catalogだけが実Screenと開発fixtureを知る。
- Design System fragmentはDesign System package、app Screen treeは開発専用appで生成し、実行時に単一catalogへ合成する。

## 検証

- architecture validationでroot applicationとDesign Systemの通常依存／production APIにWidgetbookが露出せず、所有source以外へ漏れず、実行可能mainが一つだけであることを確認する。production applicationのplugin metadataにWidgetbook由来pluginがないことも確認する。
- widget testで`[App Screens]` path、ProviderScope fixture、`[Design System]`配下のtree合成を確認する。
- `mise run generate:dart:check`と`mise run build:widgetbook:web`を実行する。

## 再評価条件

- Widgetbookがnative pluginを含まないproduction-safeなannotation/runtime分離を公式に提供した場合。
- catalogの規模により生成またはWeb buildの分離が必要になった場合。
