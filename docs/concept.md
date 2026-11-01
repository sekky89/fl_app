# 設計・開発ドキュメント

## 文書の役割

設計・開発の共通ポリシーと、このリポジトリの採用設定・業務仕様を分けて管理する。共通ポリシーと適用設定は併せて読み、過去のADRは判断理由と変更履歴の確認に使う。

| 文書 | 役割 |
| --- | --- |
| [Webアプリケーション設計・開発ガイド](guidelines/README.md) | 業務・製品・リポジトリに依存しない共通ポリシー |
| [Flutterへの適用規約](project/flutter.md) | ディレクトリ、生成規約、Riverpod、UI、routing、Model |
| [実行環境・通信設定・配布規約](project/runtime-and-delivery.md) | 対象platform・最低OS、環境、認証、具体的な通信条件、native連携、配布 |
| [プロダクト・バックエンド仕様](project/backend.md) | PoCの目的、業務モデル、API・DBの固有契約、対象外 |
| [品質基盤と移行状況](project/quality.md) | 採用ツール、検証手順、未実装・未検証の差 |
| [ADR](adr/README.md) | 重要な設計判断の理由と履歴 |

共通ガイドはWebアプリケーションの設計対象に沿って章を分ける。画面を持つ他のクライアントにも適用し、Flutter固有の実現方法は適用規約で定める。

## 共通ガイドの章構成

1. [要件・品質目標](guidelines/requirements.md)
2. [アーキテクチャ](guidelines/architecture.md)
3. [データ設計](guidelines/data-design.md)
4. [API設計](guidelines/api-design.md)
5. [UI設計](guidelines/ui-design.md)
6. [セキュリティ設計](guidelines/security.md)
7. [テスト・品質設計](guidelines/quality.md)
8. [デリバリー設計](guidelines/delivery.md)
9. [運用設計](guidelines/operations.md)

## 適用と変更

共通ガイドは採用する原則と判断基準、プロジェクト文書は具体的な技術・値・対象を定める。ID形式、再送回数、対応端末などの設定値を、共通ポリシーの例外と混同しない。共通方針から外れる場合は、対象、理由、検証方法をADRへ記録する。現在の利用者の指示を優先し、変更した方針と対応する適用設定を同時に更新する。

採用方針と実装の事実を分ける。今回の文書改訂だけで、既存画面・通信基盤・lintの移行が完了したとは扱わない。未実施の移行は[品質基盤と移行状況](project/quality.md#採用方針と実装の差)を参照する。

## 業務仕様と実行手順

- [業務ドメイン契約](business_domain_contracts.md)
- [在庫ドメイン設計](inventory_domain_design.md)
- [物流フロー設計](logistics_flow_design.md)
- [開発・検証コマンド](../README.md)
- [バックエンドの起動と検証](../backend/README.md)

これらはこのリポジトリに固有の資料として管理し、共通ガイドの前提には含めない。文書再編の判断と旧文書からの対応は[ADR 0094](adr/0094-separate-general-guidelines-and-project-profile.md)に記録する。
