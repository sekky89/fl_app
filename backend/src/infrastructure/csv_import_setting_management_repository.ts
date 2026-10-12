import { sql, type Kysely, type RawBuilder } from "kysely";
import type { Database } from "../db/client.ts";
import type { CsvImportSettingView, CsvSettingMutationResult } from "../application/csv_import_setting_ports.ts";
import type { AcceptedRequest } from "../application/voucher_import_ports.ts";
import type { VoucherCsvRoutingDefinition } from "../domain/voucher_csv_routing.ts";
import { requestOwnership } from "./request_admission_repository.ts";

/** A joined JSON projection reads the entire definition in one consistent statement. */
const settingJson = sql<string>`json_object('settingId', s.id, 'orgId', s.org_id,
  'orgOfficeId', s.org_office_id, 'code', s.code, 'name', s.name,
  'skipRecords', s.skip_records, 'version', s.version,
  'createdAt', strftime('%Y-%m-%dT%H:%M:%fZ', s.created_at / 1000.0, 'unixepoch'),
  'updatedAt', strftime('%Y-%m-%dT%H:%M:%fZ', s.updated_at / 1000.0, 'unixepoch'),
  'mappings', json((SELECT json_group_array(json_object('voucherType', m.voucher_type,
    'columns', json((SELECT json_group_array(json_object('columnNumber', c.column_number,
      'targetField', c.target_field)) FROM s_csv_import_mapping_columns c WHERE c.mapping_id = m.id))))
    FROM s_csv_import_mappings m WHERE m.setting_id = s.id)))`;

export async function findManagedCsvSetting(database: Kysely<Database>, id: number): Promise<CsvImportSettingView | null> {
  const row = await sql<{ body: string }>`SELECT ${settingJson} AS body FROM s_csv_import_settings s WHERE s.id = ${id}`.execute(database);
  return row.rows[0] ? JSON.parse(row.rows[0].body) as CsvImportSettingView : null;
}

export async function listCsvImportSettings(database: Kysely<Database>, orgId: number, orgOfficeId: number | null, afterId: number, limit: number) {
  const rows = await database.selectFrom("s_csv_import_settings")
    .select(["id", "org_id", "org_office_id", "code", "name", "version"])
    .where("org_id", "=", orgId).where("id", ">", afterId)
    .where((eb) => orgOfficeId === null ? eb("org_office_id", "is", null)
      : eb.or([eb("org_office_id", "is", null), eb("org_office_id", "=", orgOfficeId)]))
    .orderBy("id").limit(limit + 1).execute();
  const items = rows.slice(0, limit).map((row) => ({ settingId: row.id, orgId: row.org_id,
    orgOfficeId: row.org_office_id, code: row.code, name: row.name, version: row.version }));
  return { items, nextAfterId: rows.length > limit ? items.at(-1)!.settingId : null };
}

export async function validateCsvSettingScope(database: Kysely<Database>, orgId: number, orgOfficeId: number | null): Promise<boolean> {
  const org = await database.selectFrom("m_orgs").select("id").where("id", "=", orgId).where("deleted_at", "is", null).executeTakeFirst();
  if (!org) return false;
  if (orgOfficeId === null) return true;
  return Boolean(await database.selectFrom("m_org_offices").select("id").where("id", "=", orgOfficeId)
    .where("org_id", "=", orgId).where("deleted_at", "is", null).executeTakeFirst());
}

function admitted(claim: AcceptedRequest) {
  return requestOwnership(claim);
}

/** Serialized with the business batch: completed results survive an ambiguous transport failure. */
export async function releaseUncompletedCsvSettingRequest(database: Kysely<Database>, claim: AcceptedRequest): Promise<void> {
  await database.deleteFrom("api_request_records").where("id", "=", claim.id)
    .where("request_fingerprint", "=", claim.fingerprint).where("owner_token", "=", claim.ownerToken)
    .where("state", "=", "processing").execute();
}

/** Child writes require ownership of the newly committed version, even after a version conflict. */
function replacementStatements(claim: AcceptedRequest, definition: VoucherCsvRoutingDefinition): RawBuilder<unknown>[] {
  const owned = sql`SELECT id FROM s_csv_import_settings WHERE last_operation_key = ${claim.key} AND ${admitted(claim)}`;
  const statements: RawBuilder<unknown>[] = [
    sql`DELETE FROM s_csv_import_mapping_columns WHERE mapping_id IN
      (SELECT id FROM s_csv_import_mappings WHERE setting_id IN (${owned}))`,
    sql`DELETE FROM s_csv_import_mappings WHERE setting_id IN (${owned})`,
  ];
  if (definition.mappings.length) {
    const types = definition.mappings.map((mapping) => sql`(${mapping.voucherType})`);
    statements.push(sql`WITH incoming(voucher_type) AS (VALUES ${sql.join(types)})
      INSERT INTO s_csv_import_mappings (setting_id, voucher_type)
      SELECT s.id, incoming.voucher_type FROM s_csv_import_settings s CROSS JOIN incoming
      WHERE s.last_operation_key = ${claim.key} AND ${admitted(claim)}`);
  }
  const columns = definition.mappings.flatMap((mapping) => mapping.columns.map((column) =>
    sql`(${mapping.voucherType}, ${column.columnNumber}, ${column.targetField})`));
  // D1 allows at most 100 bound parameters per statement: 30 triples plus the owner key and two admission parameters (93 total).
  for (let start = 0; start < columns.length; start += 30) {
    statements.push(sql`WITH incoming(voucher_type, column_number, target_field) AS
      (VALUES ${sql.join(columns.slice(start, start + 30))})
      INSERT INTO s_csv_import_mapping_columns (mapping_id, column_number, target_field)
      SELECT m.id, incoming.column_number, incoming.target_field FROM incoming
      JOIN s_csv_import_mappings m ON m.voucher_type = incoming.voucher_type
      JOIN s_csv_import_settings s ON s.id = m.setting_id WHERE s.last_operation_key = ${claim.key} AND ${admitted(claim)}`);
  }
  return statements;
}

async function commit(database: Kysely<Database>, binding: D1Database, claim: AcceptedRequest,
  parent: RawBuilder<unknown>, definition: VoucherCsvRoutingDefinition, status: number, conflictCode: string): Promise<CsvSettingMutationResult> {
  const owned = sql`EXISTS (SELECT 1 FROM s_csv_import_settings WHERE last_operation_key = ${claim.key})`;
  const complete = sql`UPDATE api_request_records SET state = 'completed',
    response_status = CASE WHEN ${owned} THEN ${status} ELSE 409 END,
    response_body_json = CASE WHEN ${owned} THEN
      (SELECT ${settingJson} FROM s_csv_import_settings s WHERE s.last_operation_key = ${claim.key})
      ELSE json_object('code', ${conflictCode}) END
    WHERE id = ${claim.id} AND ${admitted(claim)}
    RETURNING response_status, response_body_json`;
  const statements = [parent, ...replacementStatements(claim, definition), complete].map((statement) => {
    const compiled = statement.compile(database);
    return binding.prepare(compiled.sql).bind(...compiled.parameters);
  });
  const results = await binding.batch<{ response_status: number; response_body_json: string }>(statements);
  if (results.some((result) => !result.success)) throw Error("CSV setting atomic commit failed");
  const response = results.at(-1)?.results[0];
  if (!response) throw Error("CSV setting commit lost its admission claim");
  return { status: response.response_status, body: JSON.parse(response.response_body_json) };
}

export function createManagedCsvSetting(database: Kysely<Database>, binding: D1Database, claim: AcceptedRequest,
  orgId: number, orgOfficeId: number | null, definition: VoucherCsvRoutingDefinition): Promise<CsvSettingMutationResult> {
  const parent = sql`INSERT INTO s_csv_import_settings (org_id, org_office_id, code, name, skip_records, last_operation_key)
    SELECT ${orgId}, ${orgOfficeId}, ${definition.code}, ${definition.name}, ${definition.skipRecords}, ${claim.key}
    WHERE ${admitted(claim)} ON CONFLICT DO NOTHING`;
  return commit(database, binding, claim, parent, definition, 201, "csv.setting_conflict");
}

export function updateManagedCsvSetting(database: Kysely<Database>, binding: D1Database, claim: AcceptedRequest,
  id: number, expectedVersion: number, definition: VoucherCsvRoutingDefinition): Promise<CsvSettingMutationResult> {
  const parent = sql`UPDATE OR IGNORE s_csv_import_settings SET code = ${definition.code}, name = ${definition.name},
    skip_records = ${definition.skipRecords}, version = version + 1, last_operation_key = ${claim.key}
    WHERE id = ${id} AND version = ${expectedVersion} AND ${admitted(claim)}`;
  return commit(database, binding, claim, parent, definition, 200, "request.version_conflict");
}
