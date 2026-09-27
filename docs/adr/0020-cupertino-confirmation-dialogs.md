# ADR 0020: 確認DialogをCupertinoデザインへ統一する

- Status: Accepted
- Date: 2026-08-16
- Supersedes: なし

## 文脈

アプリの確認Dialogは複数featureからDesign Systemの`ConfirmDialog`を通じて表示している。
platformごとに見た目を切り替えず、プロダクトとして一貫したCupertinoデザインを採用する。

## 決定

- `AppDialog`は`CupertinoAlertDialog`と`CupertinoDialogAction`で構成する。
- 任意個数のアクションと各アクションの文字スタイル・操作を受け取る`AppDialog`を共通ベースとし、`ConfirmDialog`と一つのOKアクションを持つ`NotificationDialog`をその上に構成する。各アクションの安定したSemantics IDもベースで扱う。
- `showConfirmDialog`は`showCupertinoDialog`を使用する。
- `showNotificationDialog`も`showCupertinoDialog`を使用する。ViewModelは表示の意味を通知し、文言の解決とDialogの表示はView側で行う。
- destructive actionはCupertinoのdestructive action表現を使用する。
- この方針はiOS、Android、Webの全対象platformへ同じように適用する。
- `[Material]` catalogにあるFlutter標準Material Dialogの参照見本は、プロダクト用Dialogとは分離して維持する。

## 却下案

- platformに応じてMaterialとCupertinoを切り替える案は、プロダクトの指定する一貫した見た目にならないため採用しない。
- featureごとにDialog実装を持つ案は、見た目、結果型、Semanticsの契約が分散するため採用しない。

## 帰結

- 全featureの確認DialogがDesign Systemの一箇所からCupertinoデザインを受け取る。
- AndroidとWebでもCupertino Dialogの視覚・操作様式になる。
- fullscreen dialogやbottom sheetなど、確認Dialog以外のfeedback surfaceはこの決定の対象外とする。

## 検証

- Design Systemのwidget testで`CupertinoAlertDialog`、action数、destructive表現、boolean結果、Semantics identifierを確認する。
- Widgetbookの`ConfirmDialog` Use Caseでlight／dark、長文、大きなtext scaleを観察する。

## 再評価条件

- platform nativeのDialogへ戻すproduct要件が追加された場合。
- Cupertino alertでは表現できない入力、複数選択、custom layoutが共通要件になった場合。
