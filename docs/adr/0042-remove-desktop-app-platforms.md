# ADR 0042: Desktopアプリの対象除外

- Status: Accepted
- Date: 2026-09-27
- Supersedes: ADR 0002のdesktop開発補助プラットフォーム方針

## 背景

ADR 0002ではmacOS／Windowsのdesktop buildを開発補助として維持した。しかし、共通UIや状態遷移の確認にはWebを使用でき、desktopアプリの維持は本番対象のiOS／Androidとは別のプラットフォーム対応を増やす。

## 決定

アプリの対象はiOS／Androidと開発補助のWebに限定し、macOS／Windows／Linux向けアプリを維持しない。desktop向け生成ディレクトリ、専用build task、直接依存、固有実装を追加しない。macOS／Linux／Windowsを開発ホストOSとして扱う方針は変更しない。

## 却下案

desktop buildを開発補助として維持する案は、Webで代替できる確認のために追加プラットフォームの保守負担を残すため採用しない。

## 影響

- desktop上の画面確認はWebで行い、native固有機能はiOS／Android実機で検証する。
- モバイル用プラグインの推移依存に含まれるdesktop実装は、アプリのdesktop対応を意味しない。直接削除せず依存解決に委ねる。
- desktop固有のbuild保証や配布は行わない。

## 検証方法

- アプリのdesktopプラットフォームディレクトリと専用build taskがないことを確認する。
- Web buildとモバイル向けの既存品質ゲートを維持する。

## 再評価条件

desktopアプリの利用者向け配布、またはWebでは代替できない開発確認の要件が生じた場合に再検討する。
