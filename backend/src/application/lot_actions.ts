import { IDEMPOTENCY_WINDOW_MS, issuedAtFromKey } from "./idempotency_window.ts";
import { sha256 } from "./voucher_upload_actions.ts";
import type { AcceptedRequest, RequestAdmission } from "./voucher_import_ports.ts";

export async function createLot(ports: {
  admit(key: string, fingerprint: string, expiresAt: number): Promise<RequestAdmission>;
  create(claim: AcceptedRequest, name: string | null): Promise<unknown>;
}, subject: string, key: string, name: string | null): Promise<{ status: number; body: unknown; retryable?: boolean }> {
  const fingerprint = await sha256(new TextEncoder().encode(JSON.stringify([subject, "POST", "/v1/lots", name])));
  const claim = await ports.admit(key, fingerprint, issuedAtFromKey(key)! + IDEMPOTENCY_WINDOW_MS);
  if (claim.kind === "completed") return { status: claim.status, body: claim.body };
  if (claim.kind === "accepted") return { status: 201, body: await ports.create(claim, name) };
  return { status: claim.kind === "expired" ? 410 : 409, body: { code: claim.kind === "expired" ? "request.expired_idempotency_key"
    : claim.kind === "conflict" ? "request.idempotency_conflict" : "request.in_progress" }, retryable: claim.kind === "processing" };
}
