import { sql, type Kysely } from "kysely";
import type { Database } from "../db/client.ts";
import type { VoucherImportPlan } from "../domain/voucher_import.ts";
import type { AcceptedRequest, SelectedCsvSetting } from "../application/voucher_import_ports.ts";
import { requestOwnership } from "./request_admission_repository.ts";

/** The job and replay payload commit in one D1 batch. */
export async function createVoucherImportJob(
  database: Kysely<Database>, binding: D1Database, claim: AcceptedRequest,
  plan: VoucherImportPlan, objectKey: string, setting: SelectedCsvSetting,
): Promise<unknown> {
  const insert = sql`INSERT INTO t_voucher_import_jobs (creation_key, file_name, source_format, object_key, state, csv_setting_id, voucher_type, csv_mapping_snapshot_json)
    SELECT ${claim.key}, ${plan.fileName}, ${plan.sourceFormat}, ${objectKey}, ${plan.state}, ${setting.id}, ${plan.voucherType}, ${JSON.stringify(setting)}
    WHERE ${requestOwnership(claim)}`.compile(database);
  const complete = sql`UPDATE api_request_records SET state = 'completed', response_status = 201,
    response_body_json = (SELECT json_object('jobId', id, 'fileName', file_name, 'sourceFormat', source_format,
      'objectKey', object_key, 'state', state, 'errorCode', error_code, 'processedRecordCount', processed_record_count, 'csvSettingId', csv_setting_id, 'voucherType', voucher_type,
      'createdAt', strftime('%Y-%m-%dT%H:%M:%fZ', created_at / 1000.0, 'unixepoch'),
      'updatedAt', strftime('%Y-%m-%dT%H:%M:%fZ', updated_at / 1000.0, 'unixepoch'))
      FROM t_voucher_import_jobs WHERE creation_key = ${claim.key})
    WHERE id = ${claim.id} AND ${requestOwnership(claim)} RETURNING response_body_json`.compile(database);
  const result = await binding.batch<{ response_body_json: string }>([
    binding.prepare(insert.sql).bind(...insert.parameters),
    binding.prepare(complete.sql).bind(...complete.parameters),
  ]);
  if (result.some((row) => !row.success || row.meta.changes !== 1)) throw Error("Import job commit did not acquire exactly one request");
  const body = result[1]!.results[0]?.response_body_json;
  if (!body) throw Error("Import job replay payload missing from atomic commit");
  return JSON.parse(body);
}

export async function findVoucherImportJob(database: Kysely<Database>, id: number): Promise<unknown | null> {
  const row = await database.selectFrom("t_voucher_import_jobs").selectAll().where("id", "=", id).executeTakeFirst();
  if (!row) return null;
  return { jobId: row.id, fileName: row.file_name, sourceFormat: row.source_format, objectKey: row.object_key,
    state: row.state, errorCode: row.error_code, processedRecordCount: row.processed_record_count, csvSettingId: row.csv_setting_id, voucherType: row.voucher_type, createdAt: new Date(row.created_at).toISOString(), updatedAt: new Date(row.updated_at).toISOString() };
}
