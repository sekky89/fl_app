# ADR 0018: 単一Widgetbook mainでアプリScreenを合成する

- Status: Accepted
- Date: 2026-08-16
- Updated: 2026-08-23

## 文脈

ADR 0015ではDesign System primitive／componentのUse Caseを所有Widget sourceへ同居させたが、
Widgetbook runtimeのtransitive native pluginはDart tree shakingと独立してproduction applicationへ登録される。
production依存境界を守りながら、Riverpodやアプリlocalizationへ依存する実Screenと、
検索、tab、filter等のアプリ状態を組み合わせるfull-screen patternも同じWidgetbookから確認する
必要がある。後者をDesign Systemに置くと画面状態の所有境界が曖昧になり、Design Systemからroot
applicationへの依存は循環を作る。一方、root applicationへWidgetbookを依存させるとproduction
packageへ開発toolが混在する。

## 決定

- Design System primitive／componentの`@UseCase`、Widgetbook runtime／annotation／generator、生成navigation treeは`apps/widgetbook`に置く。
- `packages/design_system`はWidgetbookに依存せず、production APIとWidgetbook型を含まない限定的なcatalog specimen entrypointだけを提供する。
- アプリ状態と操作を組み合わせるfull-screen patternはroot applicationのScreenとViewModelが所有し、
  Design System catalogにspecimenとして残さない。
- 実行可能なWidgetbook `main()`、Web shell、全Use Caseを`apps/widgetbook`に集約し、Widgetbookの実行・生成プロジェクトを一つに保つ。
- `widgetbook_catalog`はroot applicationとDesign Systemへ一方向に依存し、一つのUse Case treeを生成する。
- アプリScreenとアプリ所有のfull-screen patternのUse Caseとfixtureは`widgetbook_catalog`が所有する。Use Caseは実Screenだけを定義し、
  唯一の`main()`に置くroot `ProviderScope`から、決定的なViewModel stateまたはRepository mockを注入する。
- アプリScreenは`[App Screens]` category配下に置く。
- aggregate navigationではDesign System treeを`[Design System]` category配下に置き、
  `[App Screens]`と所有境界を明示する。

## 却下案

- Design System primitive／componentのUse Caseをproduction sourceへ同居させ続ける案は、transitive native pluginのproduction登録を防げないため採用しない。
- 二つ目のWidgetbook executableを追加する案はcatalogを分断するため採用しない。
- root applicationへWidgetbookを直接依存させる案はproduction依存境界を侵食するため採用しない。

## 帰結

- Design Systemのproduction依存graphからWidgetbookとそのtransitive native pluginを除外しつつ、単一Widgetbookの探索体験を維持できる。
- full-screen patternの状態と操作はroot applicationのMVVM境界で実装され、Design Systemは
  業務知識を持たないprimitive／componentに留まる。
- root applicationはWidgetbookを知らず、app catalogだけが実Screenと開発fixtureを知る。
- Design Systemとapp Screenのnavigation treeは開発専用appで一度だけ生成する。

## 検証

- architecture validationでroot applicationとDesign SystemにWidgetbook依存・importがなく、実行可能mainが一つだけであることを確認する。
- widget testで`[App Screens]` path、ProviderScope fixture、`[Design System]`配下のtree合成を確認する。
- `mise run generate:dart:check`と`mise run build:widgetbook:web`を実行する。

## 再評価条件

- Widgetbookがnative pluginを含まないproduction-safeなannotation/runtime分離を公式に提供した場合。
- catalogの規模により生成またはWeb buildの分離が必要になった場合。
