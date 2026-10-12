import { sql, type Kysely, type SqlBool } from "kysely";
import type { Database } from "../db/client.ts";

import type { AcceptedRequest, RequestAdmission } from "../application/voucher_import_ports.ts";

const REQUEST_LEASE_MS = 60_000;

/** Expiry allows takeover; only a token change fences the previous owner out.
 * Atomic business batches serialize with takeover, so wall-clock expiry cannot
 * disable only the later statements of an otherwise authorized batch.
 */
export function requestOwnership(claim: AcceptedRequest) {
  return sql<SqlBool>`EXISTS (SELECT 1 FROM api_request_records WHERE id = ${claim.id}
    AND request_fingerprint = ${claim.fingerprint} AND owner_token = ${claim.ownerToken}
    AND state = 'processing')`;
}

/** UNIQUE insertion selects one owner before any business write. */
export async function admitRequest(database: Kysely<Database>, key: string, fingerprint: string, expiresAt: number): Promise<RequestAdmission> {
  const now = Date.now();
  if (expiresAt <= now) return { kind: "expired" };
  const ownerToken = crypto.randomUUID();
  const row = await database.insertInto("api_request_records").values({
    idempotency_key: key, request_fingerprint: fingerprint, state: "processing",
    expires_at: expiresAt, owner_token: ownerToken, lease_expires_at: Math.min(now + REQUEST_LEASE_MS, expiresAt),
  }).onConflict((oc) => oc.column("idempotency_key").doNothing()).returning("id").executeTakeFirst();
  if (row) return { kind: "accepted", id: row.id, key, fingerprint, ownerToken };
  const existing = await database.selectFrom("api_request_records").selectAll().where("idempotency_key", "=", key).executeTakeFirstOrThrow();
  if (existing.expires_at <= Date.now()) return { kind: "expired" };
  if (existing.request_fingerprint !== fingerprint) return { kind: "conflict" };
  if (existing.state === "completed" && existing.response_status !== null && existing.response_body_json !== null) {
    return { kind: "completed", status: existing.response_status, body: JSON.parse(existing.response_body_json) };
  }
  const recoveryNow = Date.now();
  if (existing.state === "processing" && existing.lease_expires_at <= recoveryNow) {
    const recovered = await database.updateTable("api_request_records")
      .set({ owner_token: ownerToken, lease_expires_at: Math.min(recoveryNow + REQUEST_LEASE_MS, expiresAt) })
      .where("id", "=", existing.id).where("request_fingerprint", "=", fingerprint)
      .where("state", "=", "processing").where("lease_expires_at", "<=", recoveryNow)
      .where("expires_at", ">", recoveryNow).returning("id").executeTakeFirst();
    if (recovered) return { kind: "accepted", id: recovered.id, key, fingerprint, ownerToken };
  }
  return { kind: "processing" };
}

export async function cleanupExpiredApiRequests(database: Kysely<Database>, now: number): Promise<number> {
  const result = await database.deleteFrom("api_request_records").where("expires_at", "<=", now).executeTakeFirst();
  return Number(result.numDeletedRows);
}

/** Persist a known pre-commit business rejection without abandoning the claim. */
export async function completeRequestError(database: Kysely<Database>, claim: import("../application/voucher_import_ports.ts").AcceptedRequest, status: number, code: string): Promise<void> {
  const row = await database.updateTable("api_request_records")
    .set({ state: "completed", response_status: status, response_body_json: JSON.stringify({ code }) })
    .where("id", "=", claim.id).where(requestOwnership(claim)).executeTakeFirst();
  if (Number(row.numUpdatedRows) !== 1) throw Error("Request rejection lost its admission claim");
}
