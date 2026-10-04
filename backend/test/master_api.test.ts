import assert from "node:assert/strict";
import { after, before, test } from "node:test";
import { createTestHarness } from "wrangler";
import { createDatabase } from "../src/db/client.ts";
import { responseBodyValidators } from "../src/generated/request_validators.ts";
import { handleMasterApi } from "../src/master_api.ts";

const harness = createTestHarness({ workers: [{ configPath: "./wrangler.jsonc" }] });
let binding: D1Database;

before(async () => {
  await harness.listen();
  const worker = harness.getWorker();
  await worker.applyD1Migrations("TENANT_A_DB");
  binding = (await worker.getEnv()).TENANT_A_DB as D1Database;
});
after(async () => { await harness.close(); });

test("master writes are authorized, atomic, and replayable by idempotency key", async () => {
  const db = createDatabase(binding);
  const key = crypto.randomUUID();
  const request = (body: unknown) => new Request("http://localhost/v1/parties", {
    method: "POST", headers: { "Content-Type": "application/json", "Idempotency-Key": key },
    body: JSON.stringify(body),
  });
  const body = { code: "owner-test", name: "Owner", roles: ["own_organization", "stock_owner"], active: true };
  assert.equal((await handleMasterApi(request(body), db, binding))?.status, 403);
  const first = await handleMasterApi(request(body), db, binding, true);
  assert.equal(first?.status, 201, await first!.clone().text());
  const created = await first!.json() as { partyId: string; roles: string[] };
  assert.equal(responseBodyValidators["createParty:201"](created), true);
  assert.equal((await handleMasterApi(request(body), db, binding, true))?.status, 201);
  assert.equal((await handleMasterApi(request({ ...body, name: "Different" }), db, binding, true))?.status, 409);
  assert.equal((await db.selectFrom("parties").select("id").execute()).length, 1);
  assert.deepEqual((await db.selectFrom("party_roles").select("role").execute()).map((row) => row.role).sort(), created.roles.sort());

  const patch = await handleMasterApi(new Request(`http://localhost/v1/parties/${created.partyId}`, {
    method: "PATCH", headers: { "Content-Type": "application/json", "Idempotency-Key": crypto.randomUUID() },
    body: JSON.stringify({ roles: ["own_organization"] }),
  }), db, binding, true);
  assert.equal(patch?.status, 200);
  assert.deepEqual((await patch!.json() as { roles: string[] }).roles, ["own_organization"]);
  assert.deepEqual((await db.selectFrom("party_roles").select("role").execute()).map((row) => row.role), ["own_organization"]);

  const site = await handleMasterApi(new Request("http://localhost/v1/sites", {
    method: "POST", headers: { "Content-Type": "application/json", "Idempotency-Key": crypto.randomUUID() },
    body: JSON.stringify({ partyId: created.partyId, code: "site", name: "Site", active: true }),
  }), db, binding, true);
  assert.equal(site?.status, 201);
  await db.destroy();
});

test("master API rejects cross-warehouse location parents and cross-family package contents", async () => {
  const db = createDatabase(binding);
  const post = async (path: string, body: unknown) => handleMasterApi(new Request(`http://localhost/v1/${path}`, {
    method: "POST", headers: { "Content-Type": "application/json", "Idempotency-Key": crypto.randomUUID() },
    body: JSON.stringify(body),
  }), db, binding, true);
  const party = await (await post("parties", { code: "operator-2", name: "Operator", roles: ["own_organization"], active: true }))!.json() as { partyId: string };
  const site = await (await post("sites", { partyId: party.partyId, code: "site-2", name: "Site", active: true }))!.json() as { siteId: string };
  const warehouse1 = await (await post("warehouses", { operatorSiteId: site.siteId, code: "w-1", name: "One", active: true }))!.json() as { warehouseId: string };
  const warehouse2 = await (await post("warehouses", { operatorSiteId: site.siteId, code: "w-2", name: "Two", active: true }))!.json() as { warehouseId: string };
  const unchangedRole = await handleMasterApi(new Request(`http://localhost/v1/parties/${party.partyId}`, {
    method: "PATCH", headers: { "Content-Type": "application/json", "Idempotency-Key": crypto.randomUUID() },
    body: JSON.stringify({ roles: ["own_organization"] }),
  }), db, binding, true);
  assert.equal(unchangedRole?.status, 200);
  const root = await (await post("locations", { warehouseId: warehouse1.warehouseId, parentLocationId: null, code: "root", name: "Root", kind: "group", active: true }))!.json() as { locationId: string };
  const child = await (await post("locations", { warehouseId: warehouse1.warehouseId, parentLocationId: root.locationId, code: "child", name: "Child", kind: "group", active: true }))!.json() as { locationId: string };
  assert.equal((await post("locations", { warehouseId: warehouse2.warehouseId, parentLocationId: root.locationId, code: "cross", name: "Cross", kind: "stock", active: true }))?.status, 422);
  const cycle = await handleMasterApi(new Request(`http://localhost/v1/locations/${root.locationId}`, {
    method: "PATCH", headers: { "Content-Type": "application/json", "Idempotency-Key": crypto.randomUUID() },
    body: JSON.stringify({ parentLocationId: child.locationId }),
  }), db, binding, true);
  assert.equal(cycle?.status, 422);

  const family1 = await (await post("product-families", { code: "f-1", name: "First", active: true }))!.json() as { productFamilyId: string };
  const family2 = await (await post("product-families", { code: "f-2", name: "Second", active: true }))!.json() as { productFamilyId: string };
  const product1 = await (await post("products", { productFamilyId: family1.productFamilyId, code: "p-1", name: "First", packageKind: "case", unitLabel: "case", quantityScale: 0, active: true }))!.json() as { productId: string };
  const product2 = await (await post("products", { productFamilyId: family2.productFamilyId, code: "p-2", name: "Second", packageKind: "each", unitLabel: "each", quantityScale: 0, active: true }))!.json() as { productId: string };
  assert.equal(responseBodyValidators["createProduct:201"](product1), true);
  assert.equal(responseBodyValidators["createProduct:201"](product2), true);
  assert.equal((await post("package-contents", { parentProductId: product1.productId, childProductId: product2.productId, quantity: "12" }))?.status, 422);
  await db.destroy();
});
