import assert from "node:assert/strict";
import { after, before, test } from "node:test";
import { createTestHarness } from "wrangler";
import { createDatabase } from "../src/db/client.ts";
import { IDEMPOTENCY_WINDOW_MS } from "../src/application/idempotency_window.ts";
import { cleanupExpiredApiRequests } from "../src/infrastructure/request_admission_repository.ts";
import { operationIdAt } from "./support/operation_id.ts";

const harness = createTestHarness({ workers: [{ configPath: "./wrangler.jsonc" }] });
let binding: D1Database;

before(async () => {
  await harness.listen();
  const worker = harness.getWorker();
  await worker.applyD1Migrations("TENANT_A_DB");
  binding = (await worker.getEnv()).TENANT_A_DB as D1Database;
});
after(async () => { await harness.close(); });

test("scheduled cleanup removes expired admission records and retains active results", async () => {
  const db = createDatabase(binding);
  const now = Date.now();
  const oldKey = operationIdAt(now - IDEMPOTENCY_WINDOW_MS - 1);
  const newKey = operationIdAt(now - IDEMPOTENCY_WINDOW_MS + 10_000);
  await db.insertInto("api_request_records").values([
    { idempotency_key: oldKey, request_fingerprint: "old", state: "completed", response_status: 201,
      response_body_json: "{}", expires_at: now - 1, owner_token: "old-owner", lease_expires_at: now - 1 },
    { idempotency_key: newKey, request_fingerprint: "new", state: "completed", response_status: 201,
      response_body_json: "{}", expires_at: now + 10_000, owner_token: "new-owner", lease_expires_at: now + 10_000 },
  ]).execute();
  assert.equal(await cleanupExpiredApiRequests(db, now), 1);
  assert.equal(await db.selectFrom("api_request_records").select("id").where("idempotency_key", "=", oldKey).executeTakeFirst(), undefined);
  assert.ok(await db.selectFrom("api_request_records").select("id").where("idempotency_key", "=", newKey).executeTakeFirst());
  await db.destroy();
});
