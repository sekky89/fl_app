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
let importFiles: R2Bucket;
let importQueue: Queue;

before(async () => {
  await harness.listen();
  const worker = harness.getWorker();
  await worker.applyD1Migrations("TENANT_A_DB");
  await worker.applyD1Migrations("TENANT_B_DB");
  const env = await worker.getEnv();
  tenantA = env.TENANT_A_DB as D1Database;
  tenantB = env.TENANT_B_DB as D1Database;
  importFiles = env.VOUCHER_IMPORT_FILES as R2Bucket;
  importQueue = env.VOUCHER_IMPORT_QUEUE as Queue;
});

after(async () => {
  await harness.close();
});

test("one Worker uses two isolated D1 bindings with Kysely", async () => {
  const a = createDatabase(tenantA);
  const b = createDatabase(tenantB);

  await a
    .insertInto("m_orgs")
    .values({ id: 101, code: "shared-code", name: "A" })
    .execute();
  await b
    .insertInto("m_orgs")
    .values({ id: 101, code: "shared-code", name: "B" })
    .execute();

  const fromA = await a
    .selectFrom("m_orgs")
    .select(["id", "code", "name"])
    .where("id", "=", 101)
    .executeTakeFirstOrThrow();
  const fromB = await b
    .selectFrom("m_orgs")
    .select(["id", "code", "name"])
    .where("id", "=", 101)
    .executeTakeFirstOrThrow();

  assert.deepEqual(fromA, { id: 101, code: "shared-code", name: "A" });
  assert.deepEqual(fromB, { id: 101, code: "shared-code", name: "B" });

  await a
    .updateTable("m_orgs")
    .set({ name: "A updated" })
    .where("id", "=", 101)
    .execute();
  await b.deleteFrom("m_orgs").where("id", "=", 101).execute();

  assert.deepEqual(
    await a.selectFrom("m_orgs").select("name").executeTakeFirst(),
    { name: "A updated" },
  );
  assert.deepEqual(await b.selectFrom("m_orgs").selectAll().execute(), []);

  await a.destroy();
  await b.destroy();
});

test("D1 constraint errors propagate through the dialect", async () => {
  const db = createDatabase(tenantA);
  await assert.rejects(
    db
      .insertInto("m_orgs")
      .values({ id: 101, code: "duplicate", name: "duplicate" })
      .execute(),
  );
  await db.destroy();
});

test("verified org_id selects only its registered D1 and rejects other tokens", async () => {
  const { publicKey, privateKey } = await generateKeyPair("RS256");
  const jwk = { ...await exportJWK(publicKey), kid: "test-key", alg: "RS256" };
  const keys = createLocalJWKSet({ keys: [jwk] });
  const env: WorkerEnv = {
    VOUCHER_IMPORT_FILES: importFiles, VOUCHER_IMPORT_QUEUE: importQueue,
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
  const forA = await authenticate(request(await token("org_A")), env, keys);
  const forB = await authenticate(request(await token("org_B")), env, keys);
  assert.ok(!(forA instanceof Response));
  assert.ok(!(forB instanceof Response));
  assert.equal(forA.database, tenantA);
  assert.equal(forB.database, tenantB);
  const session = await (await handleApi(request(await token("org_A")), forA)).json() as { workflows: unknown[]; routes: unknown[] };
  assert.equal(session.workflows.length, 8);
  assert.equal(session.routes.length, 27);

  assert.equal((await authenticate(request(await token("org_unknown")), env, keys) as Response).status, 403);
  assert.equal((await authenticate(request(await token("org_A", "wrong-audience")), env, keys) as Response).status, 401);
  assert.equal((await authenticate(new Request("http://localhost/"), env, keys) as Response).status, 401);
  await a.destroy();
  await b.destroy();
});
