import { convertVoucherCsv } from "../domain/voucher_csv_conversion.ts";
import type { VoucherImportProcessingPorts } from "./voucher_import_processing_ports.ts";

/** One whole-file import; transient failures leave the processing lease available for takeover. */
export async function processVoucherImport(input: { readonly jobId: number; readonly objectKey: string; readonly decodedText: string }, ports: VoucherImportProcessingPorts) {
  const now = Date.now();
  const admission = await ports.claim(input.jobId, input.objectKey, crypto.randomUUID(), now, now + 300_000);
  if (admission.kind !== "claimed") return admission;
  const { job } = admission;
  const fail = async (code: string) => await ports.fail(job, code) ? { kind: "failed" as const, code } : { kind: "busy" as const };
  const mapped = await ports.map(input.jobId, input.objectKey, input.decodedText);
  if (mapped.kind === "rejected") return fail(mapped.code);
  if (mapped.records.length > 200) return fail("csv.too_many_records");
  const converted = convertVoucherCsv(mapped.records, job.orgOfficeId);
  if (converted.kind === "rejected") return fail(converted.code);
  const invalidReference = await ports.validateReferences(converted.plan, job.orgId, job.orgOfficeId);
  if (invalidReference) return fail(invalidReference);
  return await ports.commit(job, converted.plan) ? { kind: "completed" as const, recordCount: converted.plan.recordCount } : { kind: "busy" as const };
}
