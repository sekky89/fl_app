import { IDEMPOTENCY_WINDOW_MS, issuedAtFromKey } from "./idempotency_window.ts";
import type { AcceptedRequest, RequestAdmission } from "./voucher_import_ports.ts";

export type CsvEncoding = "utf-8" | "shift_jis";
export interface VoucherUploadPorts {
  admit(key: string, fingerprint: string, expiresAt: number): Promise<RequestAdmission>;
  find(jobId: number): Promise<{ objectKey: string } | null>;
  put(objectKey: string, bytes: Uint8Array, digest: string, encoding: CsvEncoding): Promise<boolean>;
  commit(claim: AcceptedRequest, jobId: number, digest: string, encoding: CsvEncoding): Promise<{ status: number; body: unknown }>;
  fail(claim: AcceptedRequest, status: number, code: string): Promise<void>;
  enqueue(jobId: number, objectKey: string): Promise<void>;
}

export async function uploadVoucherCsv(ports: VoucherUploadPorts, subject: string, key: string,
  jobId: number, bytes: Uint8Array, encoding: CsvEncoding): Promise<{ status: number; body: unknown; retryable?: boolean }> {
  const digest = await sha256(bytes);
  const fingerprint = await sha256(new TextEncoder().encode(JSON.stringify([subject, "PUT", jobId, digest, encoding])));
  const claim = await ports.admit(key, fingerprint, issuedAtFromKey(key)! + IDEMPOTENCY_WINDOW_MS);
  if (claim.kind === "completed") return { status: claim.status, body: claim.body };
  if (claim.kind !== "accepted") return { status: claim.kind === "expired" ? 410 : 409,
    body: { code: claim.kind === "expired" ? "request.expired_idempotency_key" : claim.kind === "conflict" ? "request.idempotency_conflict" : "request.in_progress" }, retryable: claim.kind === "processing" };
  const job = await ports.find(jobId);
  const code = !job ? "import_job.not_found" : !await ports.put(job.objectKey, bytes, digest, encoding) ? "import_job.file_conflict" : null;
  if (code || !job) {
    const status = code === "import_job.not_found" ? 404 : 409;
    await ports.fail(claim, status, code!);
    return { status, body: { code } };
  }
  const result = await ports.commit(claim, jobId, digest, encoding);
  if (result.status === 202) {
    // The persisted queued job is the outbox; the scheduled sweep repairs a failed notification.
    try { await ports.enqueue(jobId, job.objectKey); } catch { /* persisted outbox remains pending */ }
  }
  return result;
}

export async function sha256(bytes: Uint8Array): Promise<string> {
  const digest = await crypto.subtle.digest("SHA-256", bytes as BufferSource);
  return Array.from(new Uint8Array(digest), (byte) => byte.toString(16).padStart(2, "0")).join("");
}
