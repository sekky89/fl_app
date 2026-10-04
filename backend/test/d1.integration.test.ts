import assert from "node:assert/strict";
import { after, before, test } from "node:test";
import { createTestHarness } from "wrangler";
import { createDatabase } from "../src/db/client.ts";

const harness = createTestHarness({
  workers: [{ configPath: "./wrangler.jsonc" }],
});

let tenantA: D1Database;
let tenantB: D1Database;

before(async () => {
  await harness.listen();
  const worker = harness.getWorker();
  await worker.applyD1Migrations("TENANT_A_DB");
  await worker.applyD1Migrations("TENANT_B_DB");
  const env = await worker.getEnv();
  tenantA = env.TENANT_A_DB as D1Database;
  tenantB = env.TENANT_B_DB as D1Database;
});

after(async () => {
  await harness.close();
});

test("one Worker uses two isolated D1 bindings with Kysely", async () => {
  const a = createDatabase(tenantA);
  const b = createDatabase(tenantB);

  await a
    .insertInto("probe_records")
    .values({ id: "shared-id", label: "A", enabled: 1, note: null })
    .execute();
  await b
    .insertInto("probe_records")
    .values({ id: "shared-id", label: "B", enabled: 0, note: "tenant B" })
    .execute();

  const fromA = await a
    .selectFrom("probe_records")
    .selectAll()
    .where("id", "=", "shared-id")
    .executeTakeFirstOrThrow();
  const fromB = await b
    .selectFrom("probe_records")
    .selectAll()
    .where("id", "=", "shared-id")
    .executeTakeFirstOrThrow();

  assert.deepEqual(fromA, { id: "shared-id", label: "A", enabled: 1, note: null });
  assert.deepEqual(fromB, { id: "shared-id", label: "B", enabled: 0, note: "tenant B" });

  await a
    .updateTable("probe_records")
    .set({ label: "A updated" })
    .where("id", "=", "shared-id")
    .execute();
  await b.deleteFrom("probe_records").where("id", "=", "shared-id").execute();

  assert.deepEqual(
    await a.selectFrom("probe_records").select("label").executeTakeFirst(),
    { label: "A updated" },
  );
  assert.deepEqual(await b.selectFrom("probe_records").selectAll().execute(), []);

  await a.destroy();
  await b.destroy();
});

test("D1 constraint errors propagate through the dialect", async () => {
  const db = createDatabase(tenantA);
  await assert.rejects(
    db
      .insertInto("probe_records")
      .values({ id: "shared-id", label: "duplicate", enabled: 1, note: null })
      .execute(),
  );
  await db.destroy();
});
