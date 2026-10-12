import { sql, type Kysely } from "kysely";
import type { Database } from "../db/client.ts";
import type { AcceptedRequest } from "../application/voucher_import_ports.ts";
import type { CsvEncoding } from "../application/voucher_upload_actions.ts";
import { requestOwnership } from "./request_admission_repository.ts";

export async function putImmutableVoucherFile(bucket: R2Bucket, objectKey: string, bytes: Uint8Array, digest: string, encoding: CsvEncoding): Promise<boolean> {
  const object = await bucket.put(objectKey, bytes, { onlyIf: { etagDoesNotMatch: "*" },
    httpMetadata: { contentType: "text/csv" }, customMetadata: { sha256: digest, encoding } });
  if (object) return true;
  const existing = await bucket.head(objectKey);
  return existing?.customMetadata?.sha256 === digest && existing.customMetadata.encoding === encoding;
}

export async function commitVoucherUpload(database: Kysely<Database>, binding: D1Database, claim: AcceptedRequest,
  jobId: number, digest: string, encoding: CsvEncoding): Promise<{ status: number; body: unknown }> {
  const update = sql`UPDATE t_voucher_import_jobs SET state = 'queued', content_sha256 = ${digest}, encoding = ${encoding}
    WHERE id = ${jobId} AND state = 'pending_upload' AND ${requestOwnership(claim)}`;
  const complete = sql`UPDATE api_request_records SET state = 'completed', response_status =
      CASE WHEN EXISTS(SELECT 1 FROM t_voucher_import_jobs WHERE id = ${jobId} AND content_sha256 = ${digest} AND encoding = ${encoding}) THEN 202 ELSE 409 END,
    response_body_json = CASE WHEN EXISTS(SELECT 1 FROM t_voucher_import_jobs WHERE id = ${jobId} AND content_sha256 = ${digest} AND encoding = ${encoding}) THEN
      json_object('jobId', ${jobId}, 'state', (SELECT state FROM t_voucher_import_jobs WHERE id = ${jobId}))
      ELSE json_object('code', 'import_job.file_conflict') END
    WHERE id = ${claim.id} AND ${requestOwnership(claim)} RETURNING response_status, response_body_json`;
  const statements = [update, complete].map((query) => { const compiled = query.compile(database); return binding.prepare(compiled.sql).bind(...compiled.parameters); });
  const results = await binding.batch<{ response_status: number; response_body_json: string }>(statements);
  const row = results[1]?.results[0];
  if (!row || results.some((result) => !result.success)) throw Error("Upload lost its request ownership");
  return { status: row.response_status, body: JSON.parse(row.response_body_json) };
}
