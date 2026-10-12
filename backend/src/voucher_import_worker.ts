import type { WorkerEnv } from "./auth.ts";
import { createDatabase } from "./db/client.ts";
import { sha256 } from "./application/voucher_upload_actions.ts";
import { processVoucherImport } from "./application/voucher_import_processing_actions.ts";
import { mapVoucherCsvJob } from "./infrastructure/voucher_csv_job_mapper.ts";
import { claimVoucherImportProcessing, commitVoucherImportProcessing, failVoucherImportProcessing, validateVoucherImportReferences } from "./infrastructure/voucher_import_processing_repository.ts";

type ImportMessage = { organizationId: string; jobId: number; objectKey: string };
function tenants(env: WorkerEnv) {
  if (!env.TENANT_A_ORG_ID || !env.TENANT_B_ORG_ID || env.TENANT_A_ORG_ID === env.TENANT_B_ORG_ID) {
    throw Error("Import tenant registry is unavailable");
  }
  return [
    { organizationId: env.TENANT_A_ORG_ID, binding: env.TENANT_A_DB },
    { organizationId: env.TENANT_B_ORG_ID, binding: env.TENANT_B_DB },
  ];
}

/** Both API outbox messages and R2 object-create notifications use the saved job's exact key. */
export async function consumeVoucherImports(batch: MessageBatch<unknown>, env: WorkerEnv): Promise<void> {
  for (const message of batch.messages) {
    try {
      const candidates = await resolveImportMessage(message.body, env);
      let retry = false;
      for (const candidate of candidates) {
        if (await runVoucherImport(candidate, env) === "busy") { retry = true; break; }
      }
      if (retry) message.retry({ delaySeconds: 60 });
      else message.ack();
    } catch { message.retry({ delaySeconds: 60 }); }
  }
}

async function resolveImportMessage(body: unknown, env: WorkerEnv): Promise<ImportMessage[]> {
  if (!body || typeof body !== "object") return [];
  if ("organizationId" in body && typeof body.organizationId === "string" && "jobId" in body
    && Number.isSafeInteger(body.jobId) && (body.jobId as number) > 0 && "objectKey" in body && typeof body.objectKey === "string") {
    return [{ organizationId: body.organizationId, jobId: body.jobId as number, objectKey: body.objectKey }];
  }
  if (!("action" in body) || !["PutObject", "CompleteMultipartUpload", "CopyObject"].includes(String(body.action))
    || !("object" in body) || !body.object || typeof body.object !== "object" || !("key" in body.object) || typeof body.object.key !== "string") return [];
  const key = body.object.key;
  const matches: ImportMessage[] = [];
  for (const tenant of tenants(env)) {
    if (!key.startsWith(`voucher-imports/${encodeURIComponent(tenant.organizationId)}/`)) continue;
    const database = createDatabase(tenant.binding);
    try {
      const job = await database.selectFrom("t_voucher_import_jobs").select("id").where("object_key", "=", key).executeTakeFirst();
      if (job) matches.push({ organizationId: tenant.organizationId, jobId: job.id, objectKey: key });
    } finally { await database.destroy(); }
  }
  return matches;
}

export async function runVoucherImport(message: ImportMessage, env: WorkerEnv): Promise<string> {
  const tenant = tenants(env).find((candidate) => candidate.organizationId === message.organizationId);
  if (!tenant || !message.objectKey.startsWith(`voucher-imports/${encodeURIComponent(tenant.organizationId)}/`)) return "ignored";
  const database = createDatabase(tenant.binding);
  try {
    const job = await database.selectFrom("t_voucher_import_jobs").selectAll().where("id", "=", message.jobId).where("object_key", "=", message.objectKey).executeTakeFirst();
    if (!job || job.state === "completed" || job.state === "failed") return "ignored";
    const object = await env.VOUCHER_IMPORT_FILES.get(message.objectKey);
    if (!object) return "busy";
    const failQueued = async (code: string) => {
      const result = await database.updateTable("t_voucher_import_jobs").set({ state: "failed", error_code: code, owner_token: null, lease_expires_at: null })
        .where("id", "=", job.id).where((eb) => eb.or([eb("state", "in", ["pending_upload", "queued"]),
          eb.and([eb("state", "=", "processing"), eb.or([eb("lease_expires_at", "is", null), eb("lease_expires_at", "<=", Date.now())])])])).executeTakeFirst();
      return Number(result.numUpdatedRows) === 1 ? "failed" : "busy";
    };
    if (object.size > 2 * 1024 * 1024) return failQueued("csv.file_too_large");
    const bytes = new Uint8Array(await object.arrayBuffer());
    const digest = await sha256(bytes);
    if ((job.content_sha256 && job.content_sha256 !== digest) || (object.customMetadata?.sha256 && object.customMetadata.sha256 !== digest)) return failQueued("import_job.file_conflict");
    const encoding = object.customMetadata?.encoding ?? job.encoding;
    if (encoding !== "utf-8" && encoding !== "shift_jis") return failQueued("csv.unsupported_encoding");
    if (job.content_sha256 && encoding !== job.encoding) return failQueued("import_job.file_conflict");
    let decodedText: string;
    try { decodedText = new TextDecoder(encoding, { fatal: true }).decode(bytes); }
    catch { return failQueued("csv.invalid_encoding"); }
    // Repair a crash between the immutable R2 write and the database/outbox commit.
    await database.updateTable("t_voucher_import_jobs").set({ state: "queued", content_sha256: digest, encoding })
      .where("id", "=", job.id).where("state", "=", "pending_upload").execute();
    const result = await processVoucherImport({ jobId: job.id, objectKey: message.objectKey, decodedText }, {
      claim: (id, key, token, now, lease) => claimVoucherImportProcessing(database, id, key, token, now, lease),
      map: (id, key, text) => mapVoucherCsvJob(database, id, key, text, 64 * 1024),
      validateReferences: (plan, orgId, officeId) => validateVoucherImportReferences(database, plan, orgId, officeId),
      commit: (claim, plan) => commitVoucherImportProcessing(database, tenant.binding, claim, plan),
      fail: (claim, code) => failVoucherImportProcessing(database, claim, code),
    });
    return result.kind;
  } finally { await database.destroy(); }
}

/** Persisted jobs are the outbox, including expired consumers and missing upload notifications. */
export async function dispatchPendingVoucherImports(env: WorkerEnv): Promise<void> {
  for (const tenant of tenants(env)) {
    const database = createDatabase(tenant.binding);
    try {
      const jobs = await database.selectFrom("t_voucher_import_jobs").select(["id", "object_key", "state"])
        .where((eb) => eb.or([eb("state", "in", ["pending_upload", "queued"]),
          eb.and([eb("state", "=", "processing"), eb.or([eb("lease_expires_at", "is", null), eb("lease_expires_at", "<=", Date.now())])])]))
        .orderBy("updated_at").limit(20).execute();
      for (const job of jobs) {
        if (job.state === "pending_upload" && !await env.VOUCHER_IMPORT_FILES.head(job.object_key)) {
          // Rotate unuploaded jobs so they cannot starve the bounded sweep.
          await database.updateTable("t_voucher_import_jobs").set({ updated_at: Date.now() }).where("id", "=", job.id).where("state", "=", "pending_upload").execute();
          continue;
        }
        await env.VOUCHER_IMPORT_QUEUE.send({ organizationId: tenant.organizationId, jobId: job.id, objectKey: job.object_key });
        await database.updateTable("t_voucher_import_jobs").set({ updated_at: Date.now() }).where("id", "=", job.id).execute();
      }
    } finally { await database.destroy(); }
  }
}
