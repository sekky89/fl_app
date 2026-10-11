import assert from "node:assert/strict";
import { after, before, test } from "node:test";
import { createTestHarness } from "wrangler";
import { createLocalJWKSet, exportJWK, generateKeyPair, SignJWT } from "jose";
import { authenticate, type WorkerEnv } from "../src/auth.ts";
import { handleApi } from "../src/api.ts";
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

test("verified org_id selects only its registered D1 and rejects other tokens", async () => {
  const { publicKey, privateKey } = await generateKeyPair("RS256");
  const jwk = { ...await exportJWK(publicKey), kid: "test-key", alg: "RS256" };
  const keys = createLocalJWKSet({ keys: [jwk] });
  const env: WorkerEnv = {
    TENANT_A_DB: tenantA, TENANT_B_DB: tenantB,
    AUTH0_DOMAIN: "issuer.example.invalid", AUTH0_AUDIENCE: "urn:example:api",
    TENANT_A_ORG_ID: "org_A", TENANT_B_ORG_ID: "org_B",
  };
  const token = (org: string, audience = env.AUTH0_AUDIENCE) => new SignJWT({ org_id: org })
    .setProtectedHeader({ alg: "RS256", kid: "test-key" })
    .setSubject("user-1")
    .setIssuer(`https://${env.AUTH0_DOMAIN}/`)
    .setAudience(audience)
    .setIssuedAt()
    .setExpirationTime("5m")
    .sign(privateKey);
  const request = (jwt: string) => new Request("http://localhost/v1/session/configuration", {
    headers: { Authorization: `Bearer ${jwt}`, "Accept-Language": "en" },
  });

  const a = createDatabase(tenantA);
  const b = createDatabase(tenantB);
  await a.insertInto("probe_records").values({ id: "http-a", label: "Only A", enabled: 1, note: null }).execute();
  await b.insertInto("probe_records").values({ id: "http-b", label: "Only B", enabled: 1, note: null }).execute();
  const forA = await authenticate(request(await token("org_A")), env, keys);
  const forB = await authenticate(request(await token("org_B")), env, keys);
  assert.ok(!(forA instanceof Response));
  assert.ok(!(forB instanceof Response));
  assert.equal(forA.database, tenantA);
  assert.equal(forB.database, tenantB);
  const session = await (await handleApi(request(await token("org_A")), forA)).json() as { workflows: unknown[]; routes: unknown[] };
  assert.deepEqual(session.workflows, []);
  assert.deepEqual(session.routes, []);

  assert.equal((await authenticate(request(await token("org_unknown")), env, keys) as Response).status, 403);
  assert.equal((await authenticate(request(await token("org_A", "wrong-audience")), env, keys) as Response).status, 401);
  assert.equal((await authenticate(new Request("http://localhost/"), env, keys) as Response).status, 401);
  await a.destroy();
  await b.destroy();
});
