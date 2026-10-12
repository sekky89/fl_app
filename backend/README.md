# ローカル Worker

この Worker は Cloudflare の `cf` CLI で開発・ビルドする。Auth0 の API 向け access token を検証し、`org_id` に対応する D1 binding を選ぶ。検証用の 2 組織と接続は `auth0/tenant.yaml` に定義する。`openapi/openapi.yaml` を HTTP 契約の source of truth とし、TypeScript 型と Flutter クライアントを生成する。DB のスキーマは Drizzle、クエリは Kysely を使う。

## 起動と検証

リポジトリのルートから `mise` task を実行する。

1. `mise run backend:check` で OpenAPI 型の生成差分、TypeScript 型、2 つの D1 と認証・組織分離の統合テストを確認する。
2. `mise run backend:dev` で 2 つのローカル D1 に migration と検証用レコードを適用し、`fnox` の dev profile から Auth0 設定と待受ポートを読み込み、`cf dev` で Worker を起動する。
3. アプリは dev flavor の Auth0 組織でログインし、API 用 access token を付けて Worker に接続する。トークンがない場合は 401、未登録の組織は 403 を返す。

既定のポートは `18082` で、dev profile の `API_BASE_URL` から解決する。ローカル D1 は `backend/.wrangler/` に保存する。`wrangler.jsonc` の database ID はローカル検証専用の架空値であり、そのまま Cloudflare へデプロイできない。

## 契約とスキーマ

現行の `cf` beta では、この環境で `cf d1 migrations apply --local` と `cf d1 raw --local` が結果を出しても終了しない。そのためローカル D1 の migration と seed に限り、終了と適用結果を確認できる Wrangler を使う。`cf dev` と `cf deploy --dry-run` は検証済み。`cloudflare.config.ts` が Worker 設定で、`wrangler.jsonc` は D1 ローカル操作とテスト harness の互換設定として残す。

OpenAPI を変更したら `mise run api:validate` と `mise run backend:api:generate` を実行する。生成型は `backend:check` で同期を確認する。`src/db/schema.ts` を変更したら `mise run backend:migration:generate` で SQL を生成し、内容を確認してから `backend:migrate:local` で各 D1 に適用する。`src/db/client.ts` は `Kyselify` で Drizzle の列型を導出する。

`probe_records` は中立的な検証データである。D1 は boolean を SQLite の整数として返すため、公開 API への変換時に明示的に扱う。選定した D1 dialect の transaction は書き込みを D1 batch へバッファするため、transaction 内の read や `RETURNING` を前提としない。

## マスタseed

`mise run backend:seed:local`で、migration適用後に両方のローカルD1へ新モデルの15種類のマスタseedを投入する。取引・伝票・ロット・在庫などのt系データは投入しない。既存の疎通確認用probe_recordsは維持する。

seedは検証用の架空データであり、定貫／不定貫、ケース／個、産地・規格あり／なし、名称なしロケーション、TC1・TC2・DCを含む。未指定のJAN・ITF・GTINはNULLとし、IDのみのマスタへ名称等を追加しない。名称なしロケーションの共有範囲や在庫状態の業務意味を決めるものではない。

再実行しても重複・上書きせず、初回の日時を維持する。各マスタのID 1〜3をローカルfixture用に明示指定し、同じIDまたはコードに別のデータがある場合は投入前にエラーとする。通常の業務登録はDBの自動採番を使用する。初期データを含む既存環境では、必須列のbackfillを伴うmigration設計が必要であり、このseedは既存データの移行を代替しない。

## 初期マイグレーション

設計段階の履歴を`drizzle/0000_initial_schema.sql`の1本に統合した。現行のm_・t_・s_と疎通確認・操作記録のテーブルを作成し、旧業務テーブルは作成しない。既に旧履歴を適用したDBへ、そのまま追加適用するファイルではない。ローカルDBはバックアップから新テーブルのデータと採番を保持して基準を切り替えた。既存リモートDBの切替方法は適用前に別途決める。

m_・t_・s_のcreated_at・updated_atは作成時にDBのDEFAULTで入り、更新時にはtriggerがupdated_atだけを更新する。created_atは維持する。値はUTC Unix epochミリ秒。D1はDBメタデータとしてのCOMMENT ONを持たないため、テーブル説明はDrizzle定義とSQLのコメントへ記載する。

## 更新要求の期限と受付設計

Idempotency-Keyはモバイル発行の正規形UUIDv7。発行から1時間で失効させ、5分ごとに期限切れの操作応答を清掃する。APIの判定が期限を保証し、清掃の遅延で再実行しない。取り込みジョブ登録APIには受付時のUNIQUE claimと、ジョブ・応答記録を一括するatomic確定を接続済み。詳細はADR 0072に従う。

## 伝票取り込みジョブAPI

POST /v1/voucher-imports/{voucherType}/jobsはfileName・csvSettingIdと任意のsourceFormatを受け、アップロード待ちジョブを登録する。GET /v1/voucher-import-jobs/{jobId}でテナント内の詳細を読む。同一Idempotency-Keyでの再送は同じ201応答となる。ファイルのR2転送、Queue通知・consumer、CSV/XML等の形式処理は未接続。

CSV列マッピングはs_csv_import_settings → s_csv_import_mappings → s_csv_import_mapping_columnsに保存する。組織・任意の事業所に所属し、列番号は1始まり。ジョブ登録時に設定snapshotとファイル全体の種類を保存する。CSVには種類列を要求しない。設定登録・編集APIとR2イベントconsumerは未接続。
