# ADR 0002: モバイルを主対象とするプラットフォーム範囲

- Status: Superseded
- Date: 2026-07-20
- Superseded by: ADR 0042

## 背景

本PoCはiOS／Android業務アプリへ転用するアーキテクチャを検証する。Web、macOS、Windowsも開発時の確認先として有用だが、
全platformの機能同等性、固有UX、native plugin、配布、性能を同じ水準で保証すると、モバイル検証より補助platform対応が優先される。

## 決定

iOS／Androidを本番アプリの主対象とし、機能、UI／UX、アクセシビリティ、native連携、配布、性能、品質保証は両モバイルplatformを
基準にする。Web／macOS／Windowsは、native連携を伴わないUI、状態遷移、Dartロジック、stub、portabilityを確認する開発補助platformとする。

補助platformは確認に必要な範囲でbuild可能性を維持するが、完全な機能同等性、専用UX、配布、全native plugin対応、継続的な性能保証を
初期要件に含めない。native固有機能と最終性能はiOS／Android実機で検証する。

## 却下案

- iOS／Androidだけをrepositoryへ残し、Web／desktopでの高速な共通実装確認を行わない。
- 全platformを同等の本番対象とし、各platform固有実装と品質保証を初期段階から行う。

前者は開発時の確認手段を狭め、後者はPoCの主目的に対して実装・検証範囲が過大になるため採用しない。

## 影響

- interface互換のstub／no-opを優先し、補助platform専用の本番基盤を安易に追加しない。
- mobile専用pluginが補助platformのbuildを阻害する場合は、adapter分離またはmobile専用test package化を検討する。
- Simulator／emulator／debug／desktopの性能値は診断証拠とし、モバイル実機profile／releaseの合否を代替しない。

## 検証方法

- iOS／Androidの実機または明示した代替環境で、対象機能ごとの証拠matrixを管理する。
- Web buildと主要な共通flowのsmoke testを継続する。
- 補助platform固有対応がモバイル開発を遅くしていないか、dependency、build時間、保守経路をreviewする。

## 再評価条件

- Webまたはdesktop版を利用者へ配布する要件が生じる。
- 補助platformで確認できない共通実装が増え、維持費が便益を上回る。
- native pluginの制約により共通package構成を変更する必要が生じる。
