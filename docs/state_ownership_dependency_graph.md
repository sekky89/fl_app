# 状態所有と依存関係の図

図と説明は、設計対象ごとの共通ガイドへ移した。

| 確認したいこと | 移動先 |
| --- | --- |
| システム構成、レイヤー、Interface、依存方向 | [アーキテクチャ](guidelines/architecture.md) |
| 画面の状態、再取得、事前ロードの引継ぎ | [UI設計](guidelines/ui-design.md) |
| 論理ID、通信要求の集約、結果不明の状態 | [API設計](guidelines/api-design.md) |
| テストダブルと契約テスト | [テスト・品質設計](guidelines/quality.md) |

各章にMermaidの図を含める。このリポジトリのRiverpodによる保持・破棄と配置は[Flutterへの適用規約](project/flutter.md#providerのスコープ設計)、既存実装との違いは[品質基盤と移行状況](project/quality.md)で管理する。

文書全体の入口は[concept.md](concept.md)を参照する。
