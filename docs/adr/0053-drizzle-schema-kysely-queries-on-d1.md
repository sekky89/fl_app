# ADR 0053: D1スキーマにDrizzle、WorkerのクエリにKyselyを使う

- Status: Accepted
- Date: 2026-10-04
- Supersedes: なし

## 文脈

バックエンドはTypeScript製のCloudflare Worker、構造化データはD1、オブジェクトはR2を使う。HTTP契約は既存のOpenAPI 3.1定義をsource of truthとする。DBスキーマ、migration、WorkerのDBクライアントにも一つの正本が必要である。Drizzleの更新頻度と、KyselyからD1へ接続するdialectの保守状態は導入時のリスクとして扱う。

## 決定

- DrizzleのTypeScriptスキーマをD1のsource of truthとし、Drizzle KitでSQL migrationを生成する。生成SQLをレビューし、WranglerのD1 migration履歴でlocal／remote環境へ適用する。運用環境への直接的なschema pushは使わない。
- Workerの通常クエリはKyselyで記述する。KyselyのDB型はDrizzleの各table定義から`Kyselify`で導出し、列型を別途手書きしない。table名とDrizzle定義の対応は型検査とschema変更時の検証で維持する。
- D1 bindingを受け取るKysely dialectは実装時に選定する。community製dialectを採用する場合はversionと保守状態を確認し、D1上で接続、CRUD、値変換、失敗処理を検証する。複数statementの原子性をKyselyの一般的なtransaction APIから推定しない。必要な操作はD1の能力に沿って別途設計する。
- `openapi/openapi.yaml`は引き続きHTTP契約の正本とし、Worker側の型もここから生成する。DB rowとAPI DTOは別契約として境界で変換する。R2 objectとD1 rowの対応は業務要件が決まった時点で定義する。
- 生成、migration、検証の開発者向け入口は`mise` taskとし、環境依存値は`fnox` profileから取得する。

## 却下案

- sqldefをDBスキーマの正本にする案はSQL中心の管理に適するが、Kysely型を同じ正本から再現可能に導く追加工程が必要になる。
- PrismaはschemaからDB clientを生成できるが、D1へのmigration適用にはPrismaの差分SQLとWranglerの工程を組み合わせる必要がある。今回のKyselyによるクエリ実装ともDB型の接続工程が増える。
- DrizzleのクエリAPIも併用する案は、通常クエリの書き方を二系統にするため採用しない。
- Kysely専用のDB interfaceを手書きする案は、Drizzleスキーマとの二重管理になる。

## 帰結

- スキーマ変更からmigrationとKyselyの列型までDrizzle定義を起点に追跡できる。一方、Drizzle、Drizzle Kit、Kysely、D1 dialectの互換性を保つ必要がある。
- D1向けKysely dialectはCloudflare自身が保守するcomponentとは限らない。依存先の保守状況、対応するD1機能、更新方針を導入時と更新時に確認する。
- migration SQLの正しさは型検査だけでは保証できない。既存データを含むD1での再生と失敗時の挙動を確認する。

## 検証

- 固定したversionでDrizzle schemaからSQL migrationを生成し、生成差分とKysely型検査が通ることを確認する。
- 空のlocal D1と旧schema／既存データを持つlocal D1の両方へmigrationを適用し、意図したschemaとデータ保持を検証する。
- WorkerのD1 bindingを用いた代表的なread／write、null、SQLite integer／boolean、失敗時のerrorを検証する。複数statementの原子性が必要な操作はD1 APIで別途検証する。
- OpenAPIから生成したWorker契約型と実際のrequest／responseについて契約testを行う。

## 再評価条件

- Drizzle／Drizzle KitのD1 migration生成に、対象schemaで解消できない不整合が見つかった場合。
- KyselyのD1 dialectが必要な機能やWorkers runtimeに対応できず、保守可能な代替がない場合。
- スキーマとKysely型の導出に継続的な手動同期が必要になった場合。
