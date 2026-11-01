# コード構成・最適化の指針

コード量の短縮、責務の分離、Model変換、テストの方針は、共通ガイドの各章へ集約した。コードが短いことを、runtime性能が改善した証拠にはしない。

| 確認したいこと | 移動先 |
| --- | --- |
| 責務、Interface、共通化、生成コードの評価 | [アーキテクチャ](guidelines/architecture.md) |
| 値変換、正規化、保存用・表示用Model | [データ設計](guidelines/data-design.md) |
| 画面の状態、共通UI、非同期フィードバック | [UI設計](guidelines/ui-design.md) |
| 純粋関数、Fake、静的解析、性能の検証 | [テスト・品質設計](guidelines/quality.md) |

Dartのrecord・sealed型・Freezed・const、Widgetの分割、生成規約、Widgetbookの配置は[Flutterへの適用規約](project/flutter.md)で定める。配置の詳細やpackage名を共通ポリシーへ混在させない。

文書全体の入口は[concept.md](concept.md)を参照する。
