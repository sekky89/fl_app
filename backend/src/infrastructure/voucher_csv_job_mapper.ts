import type { Kysely } from "kysely";
import type { Database } from "../db/client.ts";
import { routeVoucherCsv, type VoucherCsvRoutingResult } from "./voucher_csv_router.ts";

/** Applies the job's immutable setting rather than a definition edited after upload. */
export async function mapVoucherCsvJob(
  database: Kysely<Database>, jobId: number, objectKey: string, decodedText: string, maxRecordSize: number,
): Promise<VoucherCsvRoutingResult | Readonly<{ kind: "rejected"; code: "csv.job_not_found" | "csv.object_key_mismatch" | "csv.job_setting_missing" }>> {
  const job = await database.selectFrom("t_voucher_import_jobs").selectAll().where("id", "=", jobId).executeTakeFirst();
  if (!job) return { kind: "rejected", code: "csv.job_not_found" };
  if (job.object_key !== objectKey) return { kind: "rejected", code: "csv.object_key_mismatch" };
  if (!job.voucher_type || !job.csv_mapping_snapshot_json) return { kind: "rejected", code: "csv.job_setting_missing" };
  const snapshot: unknown = JSON.parse(job.csv_mapping_snapshot_json);
  if (!snapshot || typeof snapshot !== "object" || !("definition" in snapshot)) return { kind: "rejected", code: "csv.job_setting_missing" };
  return routeVoucherCsv(decodedText, snapshot.definition, job.voucher_type, maxRecordSize);
}
