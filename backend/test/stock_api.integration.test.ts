import assert from "node:assert/strict";
import { after, before, test } from "node:test";
import { createTestHarness } from "wrangler";
import { handleApi } from "../src/api.ts";
import { createDatabase } from "../src/db/client.ts";
import { responseBodyValidators } from "../src/generated/request_validators.ts";
import { operationIdAt } from "./support/operation_id.ts";

const harness = createTestHarness({ workers: [{ configPath: "./wrangler.jsonc" }] });
let binding: D1Database;
const tenant = () => ({
  database: binding, subject: "worker-1", organizationId: "org_A",
  permissions: ["master:write", "stock:write", "count:write", "count:approve"],
});

before(async () => {
  await harness.listen();
  const worker = harness.getWorker();
  await worker.applyD1Migrations("TENANT_A_DB");
  binding = (await worker.getEnv()).TENANT_A_DB as D1Database;
  const db = createDatabase(binding);
  await db.insertInto("parties").values({ id: "owner", code: "OWNER", name: "Owner", active: 1 }).execute();
  await db.insertInto("party_roles").values({ party_id: "owner", role: "stock_owner" }).execute();
  await db.insertInto("parties").values({ id: "operator", code: "OP", name: "Operator", active: 1 }).execute();
  await db.insertInto("party_roles").values({ party_id: "operator", role: "own_organization" }).execute();
  await db.insertInto("party_sites").values({ id: "site", party_id: "operator", code: "SITE", name: "Site", active: 1 }).execute();
  await db.insertInto("warehouses").values({ id: "warehouse", operator_site_id: "site", code: "WH", name: "Warehouse", active: 1 }).execute();
  await db.insertInto("locations").values([
    { id: "bin-a", warehouse_id: "warehouse", parent_location_id: null, code: "A", name: "A", kind: "stock", active: 1 },
    { id: "bin-b", warehouse_id: "warehouse", parent_location_id: null, code: "B", name: "B", kind: "stock", active: 1 },
  ]).execute();
  await db.insertInto("product_families").values({ id: "family", code: "FAMILY", name: "Family", active: 1 }).execute();
  await db.insertInto("products").values({
    id: "case", family_id: "family", code: "CASE", name: "Case", package_kind: "case",
    unit_label: "case", quantity_scale: 0, active: 1,
  }).execute();
  await db.destroy();
});

after(async () => { await harness.close(); });

function post(path: string, body: unknown, key = operationIdAt()) {
  return handleApi(new Request(`http://localhost${path}`, {
    method: "POST", headers: {
      "Accept-Language": "en", "Content-Type": "application/json", "Idempotency-Key": key,
    }, body: JSON.stringify(body),
  }), tenant());
}

function get(path: string) {
  return handleApi(new Request(`http://localhost${path}`, { headers: { "Accept-Language": "en" } }), tenant());
}

test("balanced opening and transfer post once; concurrent excess debit rolls back", async () => {
  const openingId = operationIdAt();
  const opening = {
    clientOperationId: openingId, postingType: "opening", lines: [
      { lineNo: 1, accountKind: "adjustment", ownerPartyId: "owner", productId: "case", lotId: null, locationId: null, quantityDelta: "-10" },
      { lineNo: 2, accountKind: "location", ownerPartyId: "owner", productId: "case", lotId: null, locationId: "bin-a", quantityDelta: "10" },
    ],
  };
  assert.equal((await post("/v1/stock-postings", { ...opening, unexpected: true }, openingId)).status, 400);
  assert.equal((await post("/v1/stock-postings", {
    ...opening, lines: [{ ...opening.lines[0], unexpected: true }, opening.lines[1]],
  }, openingId)).status, 400);
  const first = await post("/v1/stock-postings", opening, openingId);
  assert.equal(first.status, 201, await first.clone().text());
  const firstBody = await first.json() as { postingId: string; clientOperationId: string };
  assert.equal(responseBodyValidators["createStockPosting:201"](firstBody), true);
  assert.deepEqual(await (await post("/v1/stock-postings", opening, openingId)).json(), firstBody);
  assert.equal((await post("/v1/stock-postings", { ...opening, lines: opening.lines.slice().reverse() }, openingId)).status, 409);

  const movement = (operationId: string, quantity: number) => ({
    clientOperationId: operationId, postingType: "transfer", lines: [
      { lineNo: 1, accountKind: "location", ownerPartyId: "owner", productId: "case", lotId: null, locationId: "bin-a", quantityDelta: `-${quantity}` },
      { lineNo: 2, accountKind: "location", ownerPartyId: "owner", productId: "case", lotId: null, locationId: "bin-b", quantityDelta: String(quantity) },
    ],
  });
  const a = operationIdAt();
  const b = operationIdAt();
  const [resultA, resultB] = await Promise.all([
    post("/v1/stock-postings", movement(a, 7), a),
    post("/v1/stock-postings", movement(b, 7), b),
  ]);
  assert.deepEqual([resultA.status, resultB.status].sort(), [201, 409]);
  const balances = await (await get("/v1/stock-balances?warehouseId=warehouse")).json() as { items: Array<{ locationId: string; quantity: string }> };
  assert.deepEqual(balances.items.map((item) => [item.locationId, item.quantity]), [["bin-a", "3"], ["bin-b", "7"]]);
  const db = createDatabase(binding);
  assert.equal((await db.selectFrom("stock_postings").select("id").execute()).length, 2);
  assert.equal((await db.selectFrom("operation_records").select("operation_id").execute()).length, 2);
  await db.deleteFrom("operation_records").where("idempotency_key", "=", openingId).execute();
  const retained = await get(`/v1/stock-postings/${firstBody.postingId}`);
  assert.equal(retained.status, 200);
  assert.equal((await retained.json() as { clientOperationId: string }).clientOperationId, openingId);
  await db.destroy();
});

test("package conversion preserves the exact confirmed ratio after master relation removal", async () => {
  const db = createDatabase(binding);
  await db.insertInto("products").values([
    { id: "bundle", family_id: "family", code: "BUNDLE", name: "Bundle", package_kind: "bundle", unit_label: "bundle", quantity_scale: 0, active: 1 },
    { id: "piece", family_id: "family", code: "PIECE", name: "Piece", package_kind: "piece", unit_label: "piece", quantity_scale: 0, active: 1 },
  ]).execute();
  await db.insertInto("package_contents").values({ parent_product_id: "bundle", child_product_id: "piece", contained_quantity_atoms: 6 }).execute();
  const openingId = operationIdAt();
  const opening = await post("/v1/stock-postings", {
    clientOperationId: openingId, postingType: "opening", lines: [
      { lineNo: 1, accountKind: "adjustment", ownerPartyId: "owner", productId: "bundle", lotId: null, locationId: null, quantityDelta: "-2" },
      { lineNo: 2, accountKind: "location", ownerPartyId: "owner", productId: "bundle", lotId: null, locationId: "bin-a", quantityDelta: "2" },
    ],
  }, openingId);
  assert.equal(opening.status, 201, await opening.clone().text());
  const conversionId = operationIdAt();
  const conversion = await post("/v1/stock-postings", {
    clientOperationId: conversionId, postingType: "package_conversion", lines: [
      { lineNo: 1, accountKind: "location", ownerPartyId: "owner", productId: "bundle", lotId: null, locationId: "bin-a", quantityDelta: "-1" },
      { lineNo: 2, accountKind: "location", ownerPartyId: "owner", productId: "piece", lotId: null, locationId: "bin-a", quantityDelta: "6" },
    ],
  }, conversionId);
  assert.equal(conversion.status, 201, await conversion.clone().text());
  const posted = await conversion.json() as { postingId: string; packageConversion: Record<string, unknown> };
  assert.equal(responseBodyValidators["createStockPosting:201"](posted), true);
  assert.deepEqual(posted.packageConversion, {
    parentProductId: "bundle", childProductId: "piece",
    containedChildAtomsPerParentUnit: 6, parentQuantityScale: 0,
  });
  await db.deleteFrom("package_contents").where("parent_product_id", "=", "bundle")
    .where("child_product_id", "=", "piece").execute();
  const reread = await get(`/v1/stock-postings/${posted.postingId}`);
  assert.equal(reread.status, 200);
  assert.deepEqual((await reread.json() as { packageConversion: unknown }).packageConversion, posted.packageConversion);
  await db.destroy();
});

test("count approval posts only the variance and rejects a changed baseline", async () => {
  const countOperation = operationIdAt();
  const opened = await post("/v1/inventory-counts", {
    clientOperationId: countOperation, warehouseId: "warehouse", scopeLocationId: "bin-a",
  }, countOperation);
  assert.equal(opened.status, 201, await opened.clone().text());
  const count = await opened.json() as { countId: string };
  const lineOperation = operationIdAt();
  const line = await post(`/v1/inventory-counts/${count.countId}/lines`, {
    clientOperationId: lineOperation, ownerPartyId: "owner", productId: "case",
    lotId: null, locationId: "bin-a", countedQuantity: "1",
  }, lineOperation);
  assert.equal(line.status, 201);
  const approvalOperation = operationIdAt();
  const approval = await post(`/v1/inventory-counts/${count.countId}/approve`, { clientOperationId: approvalOperation }, approvalOperation);
  assert.equal(approval.status, 200);
  assert.equal((await approval.json() as { state: string }).state, "approved");
  const secondApproval = operationIdAt();
  assert.equal((await post(`/v1/inventory-counts/${count.countId}/approve`, { clientOperationId: secondApproval }, secondApproval)).status, 409);
  const balances = await (await get("/v1/stock-balances?warehouseId=warehouse")).json() as { items: Array<{ locationId: string; quantity: string }> };
  assert.equal(balances.items.find((item) => item.locationId === "bin-a")?.quantity, "1");

  const nextOpenId = operationIdAt();
  const nextOpen = await post("/v1/inventory-counts", {
    clientOperationId: nextOpenId, warehouseId: "warehouse", scopeLocationId: "bin-a",
  }, nextOpenId);
  assert.equal(nextOpen.status, 201);
  const nextCount = await nextOpen.json() as { countId: string };
  const nextLineId = operationIdAt();
  assert.equal((await post(`/v1/inventory-counts/${nextCount.countId}/lines`, {
    clientOperationId: nextLineId, ownerPartyId: "owner", productId: "case",
    lotId: null, locationId: "bin-a", countedQuantity: "1",
  }, nextLineId)).status, 201);
  const movementId = operationIdAt();
  assert.equal((await post("/v1/stock-postings", {
    clientOperationId: movementId, postingType: "transfer", lines: [
      { lineNo: 1, accountKind: "location", ownerPartyId: "owner", productId: "case", lotId: null, locationId: "bin-a", quantityDelta: "-1" },
      { lineNo: 2, accountKind: "location", ownerPartyId: "owner", productId: "case", lotId: null, locationId: "bin-b", quantityDelta: "1" },
    ],
  }, movementId)).status, 201);
  const inspected = createDatabase(binding);
  const baselineLine = await inspected.selectFrom("inventory_count_lines")
    .select("baseline_quantity_atoms").where("count_id", "=", nextCount.countId).executeTakeFirstOrThrow();
  const currentLines = await inspected.selectFrom("stock_posting_lines")
    .select("quantity_atoms").where("account_kind", "=", "location")
    .where("product_id", "=", "case")
    .where("location_id", "=", "bin-a").execute();
  assert.equal(baselineLine.baseline_quantity_atoms, 1);
  assert.equal(currentLines.reduce((sum, line) => sum + line.quantity_atoms, 0), 0);
  await inspected.destroy();
  const staleApprovalId = operationIdAt();
  assert.equal((await post(`/v1/inventory-counts/${nextCount.countId}/approve`, {
    clientOperationId: staleApprovalId,
  }, staleApprovalId)).status, 409);
  const db = createDatabase(binding);
  const countPosting = await db.selectFrom("stock_postings").select("id")
    .where("source_count_id", "=", count.countId).executeTakeFirstOrThrow();
  await db.deleteFrom("operation_records").where("idempotency_key", "=", approvalOperation).execute();
  const retained = await get(`/v1/stock-postings/${countPosting.id}`);
  assert.equal(retained.status, 200);
  assert.equal((await retained.json() as { clientOperationId: string }).clientOperationId, approvalOperation);
  await db.destroy();
});
