# ADR 0018: 単一Widgetbook mainでアプリScreenを合成する

- Status: Accepted
- Date: 2026-08-16

## 文脈

ADR 0015により、Design System componentのUse Caseは追加漏れを防ぐため所有Widget sourceへ
同居している。この配置を崩さず、Riverpodやアプリlocalizationへ依存する実Screenも同じ
Widgetbookから確認する必要がある。Design Systemからroot applicationへの依存は循環を作り、
root applicationへWidgetbookを依存させるとproduction packageへ開発toolが混在する。

## 決定

- Design System componentの`@UseCase`と生成navigation treeは`packages/design_system`に維持する。
- 実行可能なWidgetbook `main()`とWeb shellだけを`apps/app_widgetbook`へ移し、Widgetbookの
  実行プロジェクトを一つに保つ。
- `app_widgetbook`はroot applicationとDesign Systemへ一方向に依存し、双方のUse Case treeを合成する。
- アプリScreenのUse Caseとfixtureは`app_widgetbook`が所有する。Use Caseは実Screenだけを定義し、
  唯一の`main()`に置くroot `ProviderScope`から、決定的なViewModel stateまたはRepository mockを注入する。
- アプリScreenは`[App Screens]` category配下に置く。

## 却下案

- Design System Use Caseを別packageへ移す案は追加漏れ防止の同居契約を失うため採用しない。
- 二つ目のWidgetbook executableを追加する案はcatalogを分断するため採用しない。
- root applicationへWidgetbookを直接依存させる案はproduction依存境界を侵食するため採用しない。

## 帰結

- Design Systemの同居Use Case契約と、単一Widgetbookの探索体験を両立できる。
- root applicationはWidgetbookを知らず、app catalogだけが実Screenと開発fixtureを知る。
- Design Systemとapp catalogのnavigation treeは別packageで生成し、単一mainで合成する。

## 検証

- architecture validationでDesign System Widgetの同居Use Caseを継続確認する。
- root applicationにWidgetbook依存・importがないことと、実行可能mainが一つだけであることを確認する。
- widget testで`[App Screens]` path、ProviderScope fixture、Design System treeの合成を確認する。
- `mise run generate:dart:check`と`mise run build:widgetbook:web`を実行する。

## 再評価条件

- Widgetbookがdependency packageのUse Caseを単一navigation treeへ直接収集できる公式機構を提供した場合。
- catalogの規模により生成またはWeb buildの分離が必要になった場合。
