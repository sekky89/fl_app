import assert from "node:assert/strict";
import { after, before, test } from "node:test";
import { createTestHarness } from "wrangler";
import { createLocalJWKSet, exportJWK, generateKeyPair, SignJWT } from "jose";
import { authenticate, type WorkerEnv } from "../src/auth.ts";
import { handleApi } from "../src/api.ts";
import { operationIdAt } from "./support/operation_id.ts";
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
  const request = (jwt: string) => new Request("http://localhost/v1/workflows/inventory/step-1/items", {
    headers: { Authorization: `Bearer ${jwt}`, "Accept-Language": "en" },
  });

  const a = createDatabase(tenantA);
  const b = createDatabase(tenantB);
  await a.insertInto("probe_records").values({ id: "http-a", label: "Only A", enabled: 1, note: null }).execute();
  await b.insertInto("probe_records").values({ id: "http-b", label: "Only B", enabled: 1, note: null }).execute();
  async function seedLocation(database: ReturnType<typeof createDatabase>, suffix: string): Promise<string> {
    const partyId = `isolation-party-${suffix}`;
    const siteId = `isolation-site-${suffix}`;
    const warehouseId = `isolation-warehouse-${suffix}`;
    const locationId = `isolation-location-${suffix}`;
    await database.insertInto("parties").values({ id: partyId, code: partyId, name: suffix, active: 1 }).execute();
    await database.insertInto("party_roles").values({ party_id: partyId, role: "own_organization" }).execute();
    await database.insertInto("party_sites").values({ id: siteId, party_id: partyId, code: siteId, name: suffix, active: 1 }).execute();
    await database.insertInto("warehouses").values({ id: warehouseId, operator_site_id: siteId, code: warehouseId, name: suffix, active: 1 }).execute();
    await database.insertInto("locations").values({ id: locationId, warehouse_id: warehouseId, parent_location_id: null, code: locationId, name: suffix, kind: "stock", active: 1 }).execute();
    return locationId;
  }
  const locationA = await seedLocation(a, "a");
  const locationB = await seedLocation(b, "b");

  const forA = await authenticate(request(await token("org_A")), env, keys);
  const forB = await authenticate(request(await token("org_B")), env, keys);
  assert.ok(!(forA instanceof Response));
  assert.ok(!(forB instanceof Response));
  const pageA = await (await handleApi(request(await token("org_A")), forA)).json() as { items: Array<{ itemId: string }> };
  const pageB = await (await handleApi(request(await token("org_B")), forB)).json() as { items: Array<{ itemId: string }> };
  assert.ok(pageA.items.some((item) => item.itemId === locationA));
  assert.ok(!pageA.items.some((item) => item.itemId === locationB));
  assert.ok(pageB.items.some((item) => item.itemId === locationB));
  assert.ok(!pageB.items.some((item) => item.itemId === locationA));

  assert.equal((await authenticate(request(await token("org_unknown")), env, keys) as Response).status, 403);
  assert.equal((await authenticate(request(await token("org_A", "wrong-audience")), env, keys) as Response).status, 401);
  assert.equal((await authenticate(new Request("http://localhost/"), env, keys) as Response).status, 401);
  await a.destroy();
  await b.destroy();
});

test("action retries return one tenant-local result and conflicting keys fail", async () => {
  const database = createDatabase(tenantA);
  const tenant = { database: tenantA, subject: "user-1", organizationId: "org_A", permissions: ["count:write", "count:approve"] };
  const ownerId = crypto.randomUUID();
  const siteId = crypto.randomUUID();
  const warehouseId = crypto.randomUUID();
  const locationId = crypto.randomUUID();
  const familyId = crypto.randomUUID();
  const productId = crypto.randomUUID();
  const openingId = crypto.randomUUID();
  const openingOperationId = crypto.randomUUID();
  await database.insertInto("parties").values({ id: ownerId, code: ownerId, name: "Owner", active: 1 }).execute();
  await database.insertInto("party_roles").values([{ party_id: ownerId, role: "own_organization" }, { party_id: ownerId, role: "stock_owner" }]).execute();
  await database.insertInto("party_sites").values({ id: siteId, party_id: ownerId, code: siteId, name: "Site", active: 1 }).execute();
  await database.insertInto("warehouses").values({ id: warehouseId, operator_site_id: siteId, code: warehouseId, name: "Warehouse", active: 1 }).execute();
  await database.insertInto("locations").values({ id: locationId, warehouse_id: warehouseId, parent_location_id: null, code: locationId, name: "Shelf", kind: "stock", active: 1 }).execute();
  await database.insertInto("product_families").values({ id: familyId, code: familyId, name: "Family", active: 1 }).execute();
  await database.insertInto("products").values({ id: productId, family_id: familyId, code: productId, name: "Product", package_kind: "each", unit_label: "pcs", quantity_scale: 0, active: 1 }).execute();
  await tenantA.batch([
    tenantA.prepare("INSERT INTO operation_records (operation_id,idempotency_key,client_operation_id,request_fingerprint,result_json) VALUES (?,?,?,?,?)")
      .bind(openingOperationId, openingOperationId, openingOperationId, "opening", "{}"),
    tenantA.prepare("INSERT INTO stock_postings (id,posting_type,operation_id,client_operation_id,posted_at) VALUES (?,'opening',?,?,?)")
      .bind(openingId, openingOperationId, openingOperationId, new Date().toISOString()),
    tenantA.prepare("INSERT INTO stock_posting_lines (posting_id,line_no,account_kind,owner_party_id,product_id,lot_id,location_id,quantity_atoms) VALUES (?,1,'adjustment',?,?,NULL,NULL,-10)")
      .bind(openingId, ownerId, productId),
    tenantA.prepare("INSERT INTO stock_posting_lines (posting_id,line_no,account_kind,owner_party_id,product_id,lot_id,location_id,quantity_atoms) VALUES (?,2,'location',?,?,NULL,?,10)")
      .bind(openingId, ownerId, productId, locationId),
  ]);
  const details = await handleApi(new Request(`http://localhost/v1/workflows/inventory/step-2/items?step1ItemId=${locationId}`, {
    headers: { "Accept-Language": "en" },
  }), tenant);
  assert.equal(details.status, 200);
  const list = await details.json() as { items: Array<{ itemId: string; version: string }> };
  assert.equal(list.items.length, 1);
  const target = list.items[0]!;
  const key = operationIdAt();
  const body = {
    clientOperationId: key, step1ItemId: locationId,
    targets: [{ itemId: target.itemId, expectedVersion: target.version, inputs: [{ fieldId: "quantity", value: 7 }] }],
  };
  const request = (payload: unknown) => new Request("http://localhost/v1/workflows/inventory/actions/confirm", {
    method: "POST", headers: { "Accept-Language": "en", "Idempotency-Key": key, "Content-Type": "application/json" },
    body: JSON.stringify(payload),
  });
  const first = await handleApi(request(body), tenant);
  const retry = await handleApi(request(body), tenant);
  assert.equal(first.status, 200);
  assert.deepEqual(await first.json(), await retry.json());
  assert.equal((await handleApi(request({ ...body, targets: [{ ...body.targets[0], inputs: [{ fieldId: "quantity", value: 8 }] }] }), tenant)).status, 409);
  const staleKey = operationIdAt();
  const stale = new Request("http://localhost/v1/workflows/inventory/actions/confirm", {
    method: "POST", headers: { "Accept-Language": "en", "Idempotency-Key": staleKey, "Content-Type": "application/json" },
    body: JSON.stringify({ ...body, clientOperationId: staleKey }),
  });
  assert.equal((await handleApi(stale, tenant)).status, 409);
  assert.equal((await database.selectFrom("operation_records").selectAll().where("idempotency_key", "=", key).execute()).length, 1);
  await database.destroy();
});

test("master hierarchy and package relationships reject invalid structures", async () => {
  const db = createDatabase(tenantA);
  const suffix = crypto.randomUUID();
  const partyId = `party-${suffix}`;
  const siteId = `site-${suffix}`;
  const warehouseId = `warehouse-${suffix}`;
  const otherWarehouseId = `other-warehouse-${suffix}`;
  const familyId = `family-${suffix}`;
  const otherFamilyId = `other-family-${suffix}`;
  await db.insertInto("parties").values({ id: partyId, code: partyId, name: "Operator", active: 1 }).execute();
  await db.insertInto("party_roles").values({ party_id: partyId, role: "own_organization" }).execute();
  await db.insertInto("party_sites").values({ id: siteId, party_id: partyId, code: siteId, name: "Site", active: 1 }).execute();
  await db.insertInto("warehouses").values([
    { id: warehouseId, operator_site_id: siteId, code: warehouseId, name: "Warehouse", active: 1 },
    { id: otherWarehouseId, operator_site_id: siteId, code: otherWarehouseId, name: "Other", active: 1 },
  ]).execute();
  const externalPartyId = `external-${suffix}`;
  const externalSiteId = `external-site-${suffix}`;
  await db.insertInto("parties").values({ id: externalPartyId, code: externalPartyId, name: "External", active: 1 }).execute();
  await db.insertInto("party_sites").values({ id: externalSiteId, party_id: externalPartyId, code: externalSiteId, name: "External site", active: 1 }).execute();
  await assert.rejects(db.insertInto("warehouses").values({ id: `invalid-${suffix}`, operator_site_id: externalSiteId, code: `invalid-${suffix}`, name: "Invalid", active: 1 }).execute());
  await assert.rejects(db.updateTable("party_sites").set({ party_id: externalPartyId }).where("id", "=", siteId).execute());
  await assert.rejects(db.deleteFrom("party_roles").where("party_id", "=", partyId).where("role", "=", "own_organization").execute());
  const root = `root-${suffix}`;
  const child = `child-${suffix}`;
  await db.insertInto("locations").values({ id: root, warehouse_id: warehouseId, parent_location_id: null, code: root, name: "Root", kind: "group", active: 1 }).execute();
  await db.insertInto("locations").values({ id: child, warehouse_id: warehouseId, parent_location_id: root, code: child, name: "Child", kind: "group", active: 1 }).execute();
  await assert.rejects(db.updateTable("locations").set({ parent_location_id: child }).where("id", "=", root).execute());
  await assert.rejects(db.insertInto("locations").values({ id: `cross-${suffix}`, warehouse_id: otherWarehouseId, parent_location_id: root, code: "cross", name: "Cross", kind: "stock", active: 1 }).execute());

  await db.insertInto("product_families").values([
    { id: familyId, code: familyId, name: "Family", active: 1 },
    { id: otherFamilyId, code: otherFamilyId, name: "Other", active: 1 },
  ]).execute();
  const caseId = `case-${suffix}`;
  const eachId = `each-${suffix}`;
  const otherId = `other-${suffix}`;
  await db.insertInto("products").values([
    { id: caseId, family_id: familyId, code: caseId, name: "Case", package_kind: "case", unit_label: "case", quantity_scale: 0, active: 1 },
    { id: eachId, family_id: familyId, code: eachId, name: "Each", package_kind: "each", unit_label: "each", quantity_scale: 0, active: 1 },
    { id: otherId, family_id: otherFamilyId, code: otherId, name: "Other", package_kind: "each", unit_label: "each", quantity_scale: 0, active: 1 },
  ]).execute();
  await db.insertInto("package_contents").values({ parent_product_id: caseId, child_product_id: eachId, contained_quantity_atoms: 12 }).execute();
  await assert.rejects(db.insertInto("package_contents").values({ parent_product_id: eachId, child_product_id: caseId, contained_quantity_atoms: 1 }).execute());
  await assert.rejects(db.insertInto("package_contents").values({ parent_product_id: caseId, child_product_id: otherId, contained_quantity_atoms: 1 }).execute());
  await db.destroy();
});

test("location stock cannot go below zero and posted lines are immutable", async () => {
  const db = createDatabase(tenantB);
  const suffix = crypto.randomUUID();
  const partyId = `stock-owner-${suffix}`;
  const siteId = `stock-site-${suffix}`;
  const warehouseId = `stock-warehouse-${suffix}`;
  const locationId = `stock-location-${suffix}`;
  const familyId = `stock-family-${suffix}`;
  const productId = `stock-product-${suffix}`;
  await db.insertInto("parties").values({ id: partyId, code: partyId, name: "Stock owner", active: 1 }).execute();
  await db.insertInto("party_roles").values({ party_id: partyId, role: "stock_owner" }).execute();
  await db.insertInto("party_roles").values({ party_id: partyId, role: "own_organization" }).execute();
  await db.insertInto("party_sites").values({ id: siteId, party_id: partyId, code: siteId, name: "Site", active: 1 }).execute();
  await db.insertInto("warehouses").values({ id: warehouseId, operator_site_id: siteId, code: warehouseId, name: "Warehouse", active: 1 }).execute();
  await db.insertInto("locations").values({ id: locationId, warehouse_id: warehouseId, parent_location_id: null, code: locationId, name: "Bin", kind: "stock", active: 1 }).execute();
  await db.insertInto("product_families").values({ id: familyId, code: familyId, name: "Family", active: 1 }).execute();
  await db.insertInto("products").values({ id: productId, family_id: familyId, code: productId, name: "Product", package_kind: "each", unit_label: "each", quantity_scale: 0, active: 1 }).execute();

  const operationId = crypto.randomUUID();
  const postingId = crypto.randomUUID();
  await tenantB.batch([
    tenantB.prepare("INSERT INTO operation_records (operation_id,idempotency_key,client_operation_id,request_fingerprint,result_json) VALUES (?,?,?,?,?)").bind(operationId, operationId, operationId, "opening", "{}"),
    tenantB.prepare("INSERT INTO stock_postings (id,posting_type,operation_id,client_operation_id,posted_at) VALUES (?,?,?,?,?)").bind(postingId, "opening", operationId, operationId, new Date().toISOString()),
    tenantB.prepare("INSERT INTO stock_posting_lines (posting_id,line_no,account_kind,owner_party_id,product_id,location_id,quantity_atoms) VALUES (?,?,?,?,?,?,?)").bind(postingId, 1, "external", partyId, productId, null, -10),
    tenantB.prepare("INSERT INTO stock_posting_lines (posting_id,line_no,account_kind,owner_party_id,product_id,location_id,quantity_atoms) VALUES (?,?,?,?,?,?,?)").bind(postingId, 2, "location", partyId, productId, locationId, 10),
  ]);
  const failedOperationId = crypto.randomUUID();
  const failedPostingId = crypto.randomUUID();
  await assert.rejects(tenantB.batch([
    tenantB.prepare("INSERT INTO operation_records (operation_id,idempotency_key,client_operation_id,request_fingerprint,result_json) VALUES (?,?,?,?,?)").bind(failedOperationId, failedOperationId, failedOperationId, "dispatch", "{}"),
    tenantB.prepare("INSERT INTO stock_postings (id,posting_type,operation_id,client_operation_id,posted_at) VALUES (?,?,?,?,?)").bind(failedPostingId, "dispatch", failedOperationId, failedOperationId, new Date().toISOString()),
    tenantB.prepare("INSERT INTO stock_posting_lines (posting_id,line_no,account_kind,owner_party_id,product_id,location_id,quantity_atoms) VALUES (?,?,?,?,?,?,?)").bind(failedPostingId, 1, "location", partyId, productId, locationId, -11),
  ]));
  assert.equal((await db.selectFrom("stock_postings").select("id").where("id", "=", failedPostingId).execute()).length, 0);
  assert.equal((await db.selectFrom("operation_records").select("operation_id").where("operation_id", "=", failedOperationId).execute()).length, 0);
  await assert.rejects(db.updateTable("stock_posting_lines").set({ quantity_atoms: 9 }).where("posting_id", "=", postingId).where("line_no", "=", 2).execute());
  const balance = await db.selectFrom("stock_posting_lines").select(({ fn }) => fn.sum<number>("quantity_atoms").as("quantity"))
    .where("account_kind", "=", "location").where("owner_party_id", "=", partyId)
    .where("product_id", "=", productId).where("location_id", "=", locationId).executeTakeFirstOrThrow();
  assert.equal(balance.quantity, 10);
  await db.destroy();
});

test("count approval checks every baseline and closes the count lines", async () => {
  const db = createDatabase(tenantA);
  const suffix = crypto.randomUUID();
  const partyId = `count-party-${suffix}`;
  const siteId = `count-site-${suffix}`;
  const warehouseId = `count-warehouse-${suffix}`;
  const locationId = `count-location-${suffix}`;
  const familyId = `count-family-${suffix}`;
  const productId = `count-product-${suffix}`;
  await db.insertInto("parties").values({ id: partyId, code: partyId, name: "Owner", active: 1 }).execute();
  await db.insertInto("party_roles").values({ party_id: partyId, role: "own_organization" }).execute();
  await db.insertInto("party_sites").values({ id: siteId, party_id: partyId, code: siteId, name: "Site", active: 1 }).execute();
  await db.insertInto("warehouses").values({ id: warehouseId, operator_site_id: siteId, code: warehouseId, name: "Warehouse", active: 1 }).execute();
  await db.insertInto("locations").values({ id: locationId, warehouse_id: warehouseId, parent_location_id: null, code: locationId, name: "Bin", kind: "stock", active: 1 }).execute();
  await db.insertInto("product_families").values({ id: familyId, code: familyId, name: "Family", active: 1 }).execute();
  await db.insertInto("products").values({ id: productId, family_id: familyId, code: productId, name: "Product", package_kind: "each", unit_label: "each", quantity_scale: 0, active: 1 }).execute();
  const countId = `count-${suffix}`;
  const lineId = `count-line-${suffix}`;
  await db.insertInto("inventory_counts").values({ id: countId, warehouse_id: warehouseId, scope_location_id: locationId, status: "open", opened_at: new Date().toISOString(), approved_at: null }).execute();
  const line = { id: lineId, count_id: countId, owner_party_id: partyId, product_id: productId, lot_id: null, location_id: locationId, counted_quantity_atoms: 0, baseline_posting_sequence: 0, baseline_quantity_atoms: 0, version: 1 };
  await db.insertInto("inventory_count_lines").values(line).execute();
  await assert.rejects(db.insertInto("inventory_count_lines").values({ ...line, id: `${lineId}-duplicate` }).execute());
  await db.updateTable("inventory_counts").set({ status: "approved", approved_at: new Date().toISOString() }).where("id", "=", countId).execute();
  await assert.rejects(db.updateTable("inventory_count_lines").set({ counted_quantity_atoms: 1 }).where("id", "=", lineId).execute());
  await assert.rejects(db.deleteFrom("inventory_count_lines").where("id", "=", lineId).execute());
  await assert.rejects(db.insertInto("inventory_count_lines").values({ ...line, id: `${lineId}-late`, product_id: productId }).execute());

  const pendingCountId = `pending-${suffix}`;
  await db.insertInto("inventory_counts").values({ id: pendingCountId, warehouse_id: warehouseId, scope_location_id: locationId, status: "open", opened_at: new Date().toISOString(), approved_at: null }).execute();
  await assert.rejects(db.updateTable("inventory_counts").set({ status: "approved", approved_at: new Date().toISOString() }).where("id", "=", pendingCountId).execute());
  await db.insertInto("inventory_count_lines").values({ ...line, id: `${lineId}-pending`, count_id: pendingCountId, counted_quantity_atoms: null }).execute();
  await assert.rejects(db.updateTable("inventory_counts").set({ status: "approved", approved_at: new Date().toISOString() }).where("id", "=", pendingCountId).execute());
  await db.updateTable("inventory_count_lines").set({ counted_quantity_atoms: 0 }).where("id", "=", `${lineId}-pending`).execute();

  for (const quantity of [1, -1]) {
    const operationId = crypto.randomUUID();
    const postingId = crypto.randomUUID();
    await tenantA.batch([
      tenantA.prepare("INSERT INTO operation_records (operation_id,idempotency_key,client_operation_id,request_fingerprint,result_json) VALUES (?,?,?,?,?)").bind(operationId, operationId, operationId, "movement", "{}"),
      tenantA.prepare("INSERT INTO stock_postings (id,posting_type,operation_id,client_operation_id,posted_at) VALUES (?,?,?,?,?)").bind(postingId, quantity > 0 ? "receipt" : "shipment", operationId, operationId, new Date().toISOString()),
      tenantA.prepare("INSERT INTO stock_posting_lines (posting_id,line_no,account_kind,owner_party_id,product_id,location_id,quantity_atoms) VALUES (?,?,?,?,?,?,?)").bind(postingId, 1, "external", partyId, productId, null, -quantity),
      tenantA.prepare("INSERT INTO stock_posting_lines (posting_id,line_no,account_kind,owner_party_id,product_id,location_id,quantity_atoms) VALUES (?,?,?,?,?,?,?)").bind(postingId, 2, "location", partyId, productId, locationId, quantity),
    ]);
  }
  await assert.rejects(db.updateTable("inventory_counts").set({ status: "approved", approved_at: new Date().toISOString() }).where("id", "=", pendingCountId).execute());
  assert.equal((await db.selectFrom("inventory_counts").select("status").where("id", "=", pendingCountId).executeTakeFirstOrThrow()).status, "open");
  await db.destroy();
});

test("document and work lifecycle enforces allocation and partial-result bounds", async () => {
  const db = createDatabase(tenantB);
  const suffix = crypto.randomUUID();
  const ownerId = `work-owner-${suffix}`;
  const siteId = `work-site-${suffix}`;
  const warehouseId = `work-warehouse-${suffix}`;
  const locationId = `work-location-${suffix}`;
  const familyId = `work-family-${suffix}`;
  const productId = `work-product-${suffix}`;
  const documentId = `document-${suffix}`;
  const documentLineId = `document-line-${suffix}`;
  const workId = `work-${suffix}`;
  const workLineId = `work-line-${suffix}`;
  await db.insertInto("parties").values({ id: ownerId, code: ownerId, name: "Owner", active: 1 }).execute();
  await db.insertInto("party_roles").values([{ party_id: ownerId, role: "stock_owner" }, { party_id: ownerId, role: "own_organization" }]).execute();
  await db.insertInto("party_sites").values({ id: siteId, party_id: ownerId, code: siteId, name: "Site", active: 1 }).execute();
  await db.insertInto("warehouses").values({ id: warehouseId, operator_site_id: siteId, code: warehouseId, name: "Warehouse", active: 1 }).execute();
  await db.insertInto("locations").values({ id: locationId, warehouse_id: warehouseId, parent_location_id: null, code: locationId, name: "Bin", kind: "stock", active: 1 }).execute();
  await db.insertInto("product_families").values({ id: familyId, code: familyId, name: "Family", active: 1 }).execute();
  await db.insertInto("products").values({ id: productId, family_id: familyId, code: productId, name: "Product", package_kind: "each", unit_label: "each", quantity_scale: 0, active: 1 }).execute();

  await assert.rejects(db.insertInto("business_documents").values({ id: `${documentId}-bad`, type: "sort", status: "draft", issuer_site_id: null, counterparty_site_id: null }).execute());
  await db.insertInto("business_documents").values({ id: documentId, type: "receipt", status: "draft", issuer_site_id: siteId, counterparty_site_id: null }).execute();
  await assert.rejects(db.updateTable("business_documents").set({ status: "issued" }).where("id", "=", documentId).execute());
  await db.insertInto("business_document_lines").values({ id: documentLineId, document_id: documentId, line_no: 1, owner_party_id: ownerId, product_id: productId, quantity_atoms: 10 }).execute();
  await db.updateTable("business_documents").set({ status: "issued" }).where("id", "=", documentId).execute();
  await assert.rejects(db.insertInto("business_document_lines").values({ id: `${documentLineId}-late`, document_id: documentId, line_no: 2, owner_party_id: ownerId, product_id: productId, quantity_atoms: 1 }).execute());

  await db.insertInto("warehouse_works").values({ id: workId, type: "receipt", status: "draft" }).execute();
  await db.insertInto("warehouse_work_lines").values({ id: workLineId, work_id: workId, line_no: 1, owner_party_id: ownerId, product_id: productId, lot_id: null, source_location_id: null, destination_location_id: locationId, planned_quantity_atoms: 6 }).execute();
  await assert.rejects(db.updateTable("warehouse_works").set({ status: "released" }).where("id", "=", workId).execute());
  await db.insertInto("work_allocations").values({ document_line_id: documentLineId, work_line_id: workLineId, allocated_quantity_atoms: 6 }).execute();
  await assert.rejects(db.insertInto("work_allocations").values({ document_line_id: documentLineId, work_line_id: workLineId, allocated_quantity_atoms: 1 }).execute());
  await db.updateTable("warehouse_works").set({ status: "released" }).where("id", "=", workId).execute();
  await assert.rejects(db.insertInto("work_results").values({ id: `${workLineId}-too-many`, work_line_id: workLineId, quantity_atoms: 7, performed_at: new Date().toISOString() }).execute());
  await db.insertInto("work_results").values({ id: `${workLineId}-first`, work_line_id: workLineId, quantity_atoms: 4, performed_at: new Date().toISOString() }).execute();
  await assert.rejects(db.updateTable("warehouse_works").set({ status: "completed" }).where("id", "=", workId).execute());
  await db.insertInto("work_results").values({ id: `${workLineId}-second`, work_line_id: workLineId, quantity_atoms: 2, performed_at: new Date().toISOString() }).execute();
  await assert.rejects(db.updateTable("warehouse_works").set({ status: "completed" }).where("id", "=", workId).execute());
  for (const [resultId, quantity] of [[`${workLineId}-first`, 4], [`${workLineId}-second`, 2]] as const) {
    const operationId = crypto.randomUUID();
    const postingId = crypto.randomUUID();
    await tenantB.batch([
      tenantB.prepare("INSERT INTO operation_records (operation_id,idempotency_key,client_operation_id,request_fingerprint,result_json) VALUES (?,?,?,?,?)").bind(operationId, operationId, operationId, "work result", "{}"),
      tenantB.prepare("INSERT INTO stock_postings (id,posting_type,operation_id,client_operation_id,source_work_result_id,posted_at) VALUES (?,'receipt',?,?,?,?)").bind(postingId, operationId, operationId, resultId, new Date().toISOString()),
      tenantB.prepare("INSERT INTO stock_posting_lines (posting_id,line_no,account_kind,owner_party_id,product_id,location_id,quantity_atoms) VALUES (?,1,'external',?,?,NULL,?)").bind(postingId, ownerId, productId, -quantity),
      tenantB.prepare("INSERT INTO stock_posting_lines (posting_id,line_no,account_kind,owner_party_id,product_id,location_id,quantity_atoms) VALUES (?,2,'location',?,?,?,?)").bind(postingId, ownerId, productId, locationId, quantity),
    ]);
  }
  await db.updateTable("warehouse_works").set({ status: "completed" }).where("id", "=", workId).execute();
  await assert.rejects(db.updateTable("work_results").set({ quantity_atoms: 1 }).where("id", "=", `${workLineId}-first`).execute());
  await db.destroy();
});
