# ADR 0096: Flutter分割UI packageの採用

- Status: Accepted
- Date: 2026-11-15
- Supersedes: なし

## 文脈

Flutter 3.50ではMaterialとCupertinoのUI実装がSDK本体から`material_ui`／`cupertino_ui`packageへ分割され、`package:flutter/material.dart`と`package:flutter/cupertino.dart`は非推奨になった。業務appと`design_system`はMaterial／Cupertino Widgetを直接利用しているため、SDK内の非推奨libraryを参照し続けるとframework更新時に移行漏れが固定化する。

一方、Widgetbook 3.25（最新安定版）は`package:flutter/material.dart`の`ThemeData`を公開APIに持つ。`gen_l10n`も生成delegateに`flutter_localizations`を出力しており、分割package側のlocalization delegateを直接生成しない。

## 決定

- 業務app、`design_system`、`apps/widgetbook`のUI実装は`material_ui`／`cupertino_ui`をimportする。`flutter/material.dart`と`flutter/cupertino.dart`を新規に参照しない。
- `design_system`は`material_ui`と`cupertino_ui`を通常依存として許可する。Widgetbook、annotation、generatorは引き続きdev dependencyに限定し、production APIへ露出させない。
- アプリのlocalization delegateは`lib/l10n/app_localizations_delegates.dart`で構成し、生成されたapp文言delegateと`GlobalMaterialLocalizations.delegates`を合成する。生成`AppLocalizations.localizationsDelegates`はMaterial UI shellへ直接渡さない。
- Widgetbook hostは汎用`ThemeAddon<ThemeData>`と`material_ui`の`MaterialApp`を使うcustom `appBuilder`でcatalogを表示する。Widgetbook自身の管理UIはWidgetbookが所有するshell themeのままとする。
- architecture validatorの`design_system`許可依存・importへ`material_ui`と`cupertino_ui`を追加し、rule testで許可を固定する。Widgetbookのdev dependency制約は変更しない。

## 却下案

- SDK内の非推奨`flutter/material.dart`／`flutter/cupertino.dart`を使い続ける: framework更新時の移行を遅らせるだけで、分割packageとの型混在を残す。
- Widgetbook 4 betaへ移行する: betaも`package:flutter/material.dart`を参照しており、`material_ui.ThemeData`との互換性を提供しない。
- 生成`app_localizations.dart`を手修正する: `gen_l10n`の再生成で失われ、生成差分検査と両立しない。
- Widgetbookを`design_system`の通常依存へ移す: 既存のproduction API非露出方針とplugin graphの制約に反する。

## 帰結

- Widgetbookの管理UIとcatalog use caseでtheme providerが異なるため、Widgetbookが分割package対応するまではhost側のcustom `appBuilder`と汎用ThemeAddonを維持する。
- `material_ui`のlocalization delegateを明示的に合成するため、生成localizationのdelegate一覧を直接利用する箇所を増やさない。
- Flutter SDK、`material_ui`、`cupertino_ui`、Widgetbook、`gen_l10n`の更新時は、ThemeData型とlocalization delegateの互換性を再確認する。

## 検証

- `mise run analyze`がDCLを含めて成功し、`flutter/material.dart`／`flutter/cupertino.dart`の新規参照を検出しないこと。
- `mise run architecture:validate`が`design_system`の許可依存とWidgetbook dev dependency制約を検証すること。
- 業務app、`design_system`、WidgetbookのtestとWeb buildが成功すること。
- `mise run l10n:validate`と`mise run generate:dart:check`が生成差分なしで成功すること。

## 再評価条件

- Widgetbook安定版が`material_ui.ThemeData`と`material_ui`の`MaterialApp`を公開APIで扱えるようになった場合。
- `gen_l10n`が分割package向けlocalization delegateを生成できるようになった場合。
- Flutter SDKが`flutter/material.dart`／`flutter/cupertino.dart`を削除した場合。
