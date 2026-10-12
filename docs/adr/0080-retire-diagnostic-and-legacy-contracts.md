# ADR 0080: 旧診断テーブル・汎用業務契約を現行経路から除く

- Status: Accepted
- Date: 2026-10-12
- Supersedes: ADR 0070のprobe_records・operation_records保持、ADR 0069の未使用サービス骨格保持

## 文脈

ユーザーは旧実装をAPI・DBを含めて除外したうえで現行アーキテクチャをレビューするよう指示した。物流・CSV・在庫引当・棚卸の新経路が接続済みでも、診断用テーブルと汎用アクションの照会・DTO、現行モデルに一致しない未使用サービス骨格が残っていた。

## 決定

- probe_recordsとoperation_records、旧操作記録の保持処理を削除する。冪等性は現行api_request_recordsで処理し、業務監査キーは各新業務テーブルに残す。
- /v1/operations/{operationId}と旧ActionExecution・Step1Item・Step2Item群をOpenAPIから除く。ログインセッションの汎用actions定義も除き、登録済み物流画面のメニュー・ルートグラフは維持する。
- 未使用のbusiness_services.ts、独立WorkAllocation、InventoryCountDetailのIDのみの型を除く。現行の具体的なdomain model・型付きID・純粋な工程計画と入力規則は維持する。荷姿変換など未実装要件を型の存在で実装済み扱いしない。
- 現行の物流・取り込み・在庫・マスタ・s_設定テーブルは利用頻度だけを理由に削除しない。ユーザー指定のデータモデルと未公開の属性設計は旧fixtureとは区別する。
- 単一初期migrationから旧テーブル・旧triggerを除き、現行テーブルのSQLコメント・日時trigger・スナップショットを保持する。旧テーブルのある適用済みDBの切替はバックアップを伴う別の適用工程とし、リモートDBを自動変更しない。
- D1の組織分離・constraint検証fixtureを実際のm_orgsへ、期限切れ清掃fixtureをapi_request_recordsへ切り替える。seedは合意済みマスタのみで構成し、診断テーブルを作らない。

## 帰結

OpenAPI・生成型・Flutterセッション変換を同時に同期する必要がある。履歴ADRは残し、現在方針はconceptと業務ドメイン契約に記載する。

## 却下案

旧画面・診断用API・未使用サービス骨格を将来利用のため残す案は採用しない。現行業務の責務と利用可能な契約が曖昧になり、廃止したDTOやテーブルへ依存が戻るため。

## 再評価条件

新しい診断・操作照会の要件が確定した場合は、現行の冪等受付記録と業務監査情報で満たせるかを先に評価し、必要な契約だけを別途設計する。

## 検証

テストスイートはユーザー指示に従い保留する。OpenAPIの構造と生成同期、Drizzleの生成同期、Worker／Flutterの型検査・構造レビューを行い、DB適用や業務動作は実行済みの証拠と区別して報告する。
