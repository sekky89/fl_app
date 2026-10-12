import type { Kysely } from "kysely";
import type { Database } from "../db/client.ts";

import type { RequestAdmission } from "../application/voucher_import_ports.ts";

/** UNIQUE insertion selects one owner before any business write. */
export async function admitRequest(database: Kysely<Database>, key: string, fingerprint: string, expiresAt: number): Promise<RequestAdmission> {
  if (expiresAt <= Date.now()) return { kind: "expired" };
  const row = await database.insertInto("api_request_records").values({
    idempotency_key: key, request_fingerprint: fingerprint, state: "processing",
    expires_at: expiresAt,
  }).onConflict((oc) => oc.column("idempotency_key").doNothing()).returning("id").executeTakeFirst();
  if (row) return { kind: "accepted", id: row.id, key, fingerprint };
  const existing = await database.selectFrom("api_request_records").selectAll().where("idempotency_key", "=", key).executeTakeFirstOrThrow();
  if (existing.expires_at <= Date.now()) return { kind: "expired" };
  if (existing.request_fingerprint !== fingerprint) return { kind: "conflict" };
  if (existing.state === "completed" && existing.response_status !== null && existing.response_body_json !== null) {
    return { kind: "completed", status: existing.response_status, body: JSON.parse(existing.response_body_json) };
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
    .where("id", "=", claim.id).where("request_fingerprint", "=", claim.fingerprint).where("state", "=", "processing").executeTakeFirst();
  if (Number(row.numUpdatedRows) !== 1) throw Error("Request rejection lost its admission claim");
}
