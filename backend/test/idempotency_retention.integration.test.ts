import assert from "node:assert/strict";
import { after, before, test } from "node:test";
import { createTestHarness } from "wrangler";
import { handleApi } from "../src/api.ts";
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

test("same-key retry replays within one day and expired keys return 410", async () => {
  const key = operationIdAt();
  const request = (id: string) => new Request("http://localhost/v1/parties", {
    method: "POST",
    headers: { "Accept-Language": "ja", "Content-Type": "application/json", "Idempotency-Key": id },
    body: JSON.stringify({ code: "retention-owner", name: "Owner", roles: ["own_organization"], active: true }),
  });
  const tenant = { database: binding, subject: "test", organizationId: "tenant-a", permissions: ["master:write"] };
  const first = await handleApi(request(key), tenant);
  assert.equal(first.status, 201, await first.clone().text());
  const firstBody = await first.json();
  const retry = await handleApi(request(key), tenant);
  assert.equal(retry.status, 201, await retry.clone().text());
  assert.deepEqual(await retry.json(), firstBody);
  const expired = await handleApi(request(operationIdAt(Date.now() - IDEMPOTENCY_WINDOW_MS)), tenant);
  assert.equal(expired.status, 410);
  assert.equal((await expired.json() as { code: string }).code, "request.expired_idempotency_key");
});

test("scheduled cleanup deletes expired results while preserving posted audit IDs and guards", async () => {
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
  const postingId = crypto.randomUUID();
  await db.insertInto("stock_postings").values({
    id: postingId, posting_type: "opening", operation_id: oldOperation, client_operation_id: oldKey,
    source_work_result_id: null, source_count_id: null, reverses_posting_id: null,
    posted_at: new Date().toISOString(),
  }).execute();

  const deleted = await cleanupExpiredOperationResults(binding, expiredKeyUpperBound(now), now - IDEMPOTENCY_WINDOW_MS);
  assert.equal(deleted, 2);
  assert.equal(await db.selectFrom("operation_records").select("operation_id").where("operation_id", "=", oldOperation).executeTakeFirst(), undefined);
  assert.equal(await db.selectFrom("operation_records").select("operation_id").where("operation_id", "=", legacyOperation).executeTakeFirst(), undefined);
  assert.ok(await db.selectFrom("operation_records").select("operation_id").where("operation_id", "=", newOperation).executeTakeFirst());
  assert.ok(await db.selectFrom("stock_postings").select("id").where("id", "=", postingId).executeTakeFirst());
  await assert.rejects(db.updateTable("stock_postings").set({ posted_at: new Date().toISOString() }).where("id", "=", postingId).execute());
  await db.destroy();
});
