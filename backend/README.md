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
