import assert from "node:assert/strict";
import { after, before, test } from "node:test";
import { createTestHarness } from "wrangler";
import { createDatabase } from "../src/db/client.ts";
import { expiredKeyUpperBound, IDEMPOTENCY_WINDOW_MS } from "../src/application/idempotency_window.ts";
import { cleanupExpiredOperationResults } from "../src/infrastructure/operation_retention_repository.ts";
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

test("scheduled cleanup deletes expired operation results and retains active results", async () => {
  const db = createDatabase(binding);
  const now = Date.now();
  const oldKey = operationIdAt(now - IDEMPOTENCY_WINDOW_MS - 1);
  const newKey = operationIdAt(now - IDEMPOTENCY_WINDOW_MS + 10_000);
  const oldOperation = crypto.randomUUID();
  const newOperation = crypto.randomUUID();
  const legacyOperation = crypto.randomUUID();
  const legacyKey = crypto.randomUUID();
  const records = [
    { operation_id: oldOperation, idempotency_key: oldKey, client_operation_id: oldKey, request_fingerprint: "old", result_json: "{}" },
    { operation_id: newOperation, idempotency_key: newKey, client_operation_id: newKey, request_fingerprint: "new", result_json: "{}" },
    { operation_id: legacyOperation, idempotency_key: legacyKey, client_operation_id: legacyKey, request_fingerprint: "legacy", result_json: "{}", created_at: now - IDEMPOTENCY_WINDOW_MS - 1 },
  ];
  for (const record of records) await db.insertInto("operation_records").values(record).execute();
  const deleted = await cleanupExpiredOperationResults(binding, expiredKeyUpperBound(now), now - IDEMPOTENCY_WINDOW_MS);
  assert.equal(deleted, 2);
  assert.equal(await db.selectFrom("operation_records").select("operation_id").where("operation_id", "=", oldOperation).executeTakeFirst(), undefined);
  assert.equal(await db.selectFrom("operation_records").select("operation_id").where("operation_id", "=", legacyOperation).executeTakeFirst(), undefined);
  assert.ok(await db.selectFrom("operation_records").select("operation_id").where("operation_id", "=", newOperation).executeTakeFirst());
  await db.destroy();
});
