import assert from "node:assert/strict";
import { after, before, test } from "node:test";
import { createTestHarness } from "wrangler";
import { createDatabase } from "../src/db/client.ts";
import { handleDocumentWorkApi } from "../src/document_work_api.ts";
import { handleStockApi } from "../src/stock_api.ts";

const harness = createTestHarness({ workers: [{ configPath: "./wrangler.jsonc" }] });
let binding: D1Database;
before(async () => {
  await harness.listen();
  const worker = harness.getWorker();
  await worker.applyD1Migrations("TENANT_A_DB");
  binding = (await worker.getEnv()).TENANT_A_DB as D1Database;
});
after(async () => { await harness.close(); });

test("issued receipt allocates a work line and posts partial results once", async () => {
  const db = createDatabase(binding);
  const ownerId = crypto.randomUUID();
  const siteId = crypto.randomUUID();
  const warehouseId = crypto.randomUUID();
  const locationId = crypto.randomUUID();
  const familyId = crypto.randomUUID();
  const productId = crypto.randomUUID();
  await db.insertInto("parties").values({ id: ownerId, code: ownerId, name: "Owner", active: 1 }).execute();
  await db.insertInto("party_roles").values([{ party_id: ownerId, role: "own_organization" }, { party_id: ownerId, role: "stock_owner" }]).execute();
  await db.insertInto("party_sites").values({ id: siteId, party_id: ownerId, code: siteId, name: "Site", active: 1 }).execute();
  await db.insertInto("warehouses").values({ id: warehouseId, operator_site_id: siteId, code: warehouseId, name: "Warehouse", active: 1 }).execute();
  await db.insertInto("locations").values({ id: locationId, warehouse_id: warehouseId, parent_location_id: null, code: "A-01", name: "Shelf A", kind: "stock", active: 1 }).execute();
  await db.insertInto("product_families").values({ id: familyId, code: familyId, name: "Item", active: 1 }).execute();
  await db.insertInto("products").values({ id: productId, family_id: familyId, code: "SKU-A", name: "Each", package_kind: "each", unit_label: "pcs", quantity_scale: 0, active: 1 }).execute();

  const call = async (path: string, body: Record<string, unknown>, permission: string, key = crypto.randomUUID()) => {
    const request = new Request(`http://localhost${path}`, {
      method: "POST", headers: { "Idempotency-Key": key, "Content-Type": "application/json" },
      body: JSON.stringify({ clientOperationId: key, ...body }),
    });
    const result = await handleDocumentWorkApi(request, db, binding, [permission]);
    assert.ok(result);
    return { status: result.status, body: await result.json() as Record<string, unknown>, key };
  };
  const document = await call("/v1/business-documents", { type: "receipt", issuerSiteId: siteId, counterpartySiteId: null }, "document:write");
  assert.equal(document.status, 201, JSON.stringify(document.body));
  assert.equal((await call("/v1/warehouse-works", { type: "receipt", unexpected: true }, "work:write")).status, 400);
  const documentId = document.body.documentId as string;
  const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-7[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;
  assert.match(documentId, uuid);
  const documentLine = await call(`/v1/business-documents/${documentId}/lines`,
    { lineNo: 1, ownerPartyId: ownerId, productId, quantity: "10" }, "document:write");
  assert.equal(documentLine.status, 201);
  const documentLineId = documentLine.body.documentLineId as string;
  assert.match(documentLineId, uuid);
  assert.equal((await call(`/v1/business-documents/${documentId}/issue`, {}, "document:write")).status, 200);
  const work = await call("/v1/warehouse-works", { type: "receipt" }, "work:write");
  assert.equal(work.status, 201);
  const workId = work.body.workId as string;
  assert.match(workId, uuid);
  const line = await call(`/v1/warehouse-works/${workId}/lines`, {
    lineNo: 1, ownerPartyId: ownerId, productId, lotId: null,
    sourceLocationId: null, destinationLocationId: locationId, plannedQuantity: "10",
  }, "work:write");
  assert.equal(line.status, 201);
  const workLineId = line.body.workLineId as string;
  assert.match(workLineId, uuid);
  assert.equal((await call(`/v1/warehouse-works/${workId}/release`, {}, "work:write")).status, 409);
  assert.equal((await call(`/v1/warehouse-works/${workId}/lines/${workLineId}/allocations`,
    { documentLineId, allocatedQuantity: "10" }, "work:write")).status, 201);
  assert.equal((await call(`/v1/warehouse-works/${workId}/release`, {}, "work:write")).status, 200);
  const firstKey = crypto.randomUUID();
  const first = await call(`/v1/warehouse-works/${workId}/lines/${workLineId}/confirm`, { quantity: "4" }, "work:confirm", firstKey);
  assert.equal(first.status, 201, JSON.stringify(first.body));
  assert.match(first.body.resultId as string, uuid);
  assert.match(first.body.postingId as string, uuid);
  assert.equal((await call(`/v1/warehouse-works/${workId}/lines/${workLineId}/confirm`, { quantity: "4" }, "work:confirm", firstKey)).body.resultId, first.body.resultId);
  assert.equal((await call(`/v1/warehouse-works/${workId}/lines/${workLineId}/confirm`, { quantity: "5" }, "work:confirm", firstKey)).status, 409);
  assert.equal((await call(`/v1/warehouse-works/${workId}/lines/${workLineId}/confirm`, { quantity: "7" }, "work:confirm")).status, 409);
  assert.equal((await call(`/v1/warehouse-works/${workId}/lines/${workLineId}/confirm`, { quantity: "6" }, "work:confirm")).status, 201);
  const completed = await handleDocumentWorkApi(new Request(`http://localhost/v1/warehouse-works/${workId}`), db, binding);
  const view = await completed!.json() as { status: string; lines: Array<{ confirmedQuantity: string; results: unknown[] }> };
  assert.equal(view.status, "completed");
  assert.equal(view.lines[0]!.confirmedQuantity, "10");
  assert.equal(view.lines[0]!.results.length, 2);
  const stock = await db.selectFrom("stock_posting_lines").selectAll().where("location_id", "=", locationId).execute();
  assert.equal(stock.reduce((sum, entry) => sum + entry.quantity_atoms, 0), 10);
  assert.equal((await db.selectFrom("stock_postings").selectAll().execute()).length, 2);
  await db.deleteFrom("operation_records").where("operation_id", "=", firstKey).execute();
  const historicalPosting = await handleStockApi(
    new Request(`http://localhost/v1/stock-postings/${first.body.postingId}`), db, binding,
  );
  assert.ok(historicalPosting);
  assert.equal(historicalPosting.status, 200);
  assert.equal((await historicalPosting.json() as { clientOperationId: string }).clientOperationId, firstKey);
  const destinationId = crypto.randomUUID();
  await db.insertInto("locations").values({ id: destinationId, warehouse_id: warehouseId, parent_location_id: null,
    code: "B-01", name: "Shelf B", kind: "stock", active: 1 }).execute();
  const transfer = await call("/v1/warehouse-works", { type: "transfer" }, "work:write");
  const transferId = transfer.body.workId as string;
  const transferLine = await call(`/v1/warehouse-works/${transferId}/lines`, {
    lineNo: 1, ownerPartyId: ownerId, productId, lotId: null,
    sourceLocationId: locationId, destinationLocationId: destinationId, plannedQuantity: "3",
  }, "work:write");
  assert.equal((await call(`/v1/warehouse-works/${transferId}/release`, {}, "work:write")).status, 200);
  assert.equal((await call(`/v1/warehouse-works/${transferId}/lines/${transferLine.body.workLineId}/confirm`,
    { quantity: "3" }, "work:confirm")).status, 201);
  const sourceStock = await db.selectFrom("stock_posting_lines").selectAll().where("location_id", "=", locationId).execute();
  const movedStock = await db.selectFrom("stock_posting_lines").selectAll().where("location_id", "=", destinationId).execute();
  assert.equal(sourceStock.reduce((sum, entry) => sum + entry.quantity_atoms, 0), 7);
  assert.equal(movedStock.reduce((sum, entry) => sum + entry.quantity_atoms, 0), 3);
  await db.destroy();
});
