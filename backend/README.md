# バックエンドのローカル検証

このディレクトリでは、Drizzleスキーマからmigrationを生成し、Kyselyで2つのローカルCloudflare D1 bindingへ接続する経路を検証する。`probe_records`は検証専用の中立的なテーブル。OpenAPIのrouteとAuth0検証は後で接続するため、現時点のWorkerはすべてのHTTP requestに`404`を返す。

## ローカル開発

リポジトリのルートから`mise` taskを実行する。

1. `mise run backend:install`で`backend/bun.lock`に固定した依存を導入する。
2. `mise run backend:migrate:local`で生成済みSQL migrationを`tenant-a-local`と`tenant-b-local`へ個別に適用する。再実行時には適用済みmigrationを繰り返さない。
3. `mise run backend:check`でTypeScript型検査とWrangler test harnessを使う2つのD1 bindingの統合テストを行う。
4. `mise run backend:dev`でdevの`fnox` profileにある`API_BASE_URL`のportでWranglerを起動する。現時点のHTTP応答は意図的に`404`になる。

既定のport `18082` は既存のmock APIと共用するため、両方を同時には起動しない。

`backend/wrangler.jsonc`のdatabase IDはローカル検証専用の架空値で、Cloudflareアカウントへのデプロイには使えない。この手順にAuth0資格情報、隣接リポジトリ、リモートサービスは不要。WranglerはローカルDBを`backend/.wrangler/`以下に保存する。

## スキーマ変更

`src/db/schema.ts`を変更し、`mise run backend:migration:generate`で`drizzle/`にSQL migrationを生成する。SQLを確認してから各ローカルD1へ適用する。`src/db/client.ts`の`Database`型は`Kyselify`を通じてDrizzle定義から列型を導出するため、Kysely専用の列定義は重複させない。

D1は`enabled`をSQLiteの`integer`値（`0`または`1`）として返す。将来のAPI境界でbooleanへ変換する。選定したD1 dialectのtransaction実装はD1のbatch API向けに書き込みをバッファするため、transaction内のreadや`RETURNING`の結果を前提としない。
