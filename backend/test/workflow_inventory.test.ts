import assert from "node:assert/strict";
import { after, before, test } from "node:test";
import { createTestHarness } from "wrangler";
import { createDatabase } from "../src/db/client.ts";
import { handleInventoryWorkflow } from "../src/workflow_inventory.ts";
import { handleStockApi } from "../src/stock_api.ts";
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

test("inventory workflow lists ledger stock and confirms an observed count exactly once", async () => {
  const db = createDatabase(binding);
  const ownerId = crypto.randomUUID();
  const siteId = crypto.randomUUID();
  const warehouseId = crypto.randomUUID();
  const locationId = crypto.randomUUID();
  const familyId = crypto.randomUUID();
  const productId = crypto.randomUUID();
  const openingId = crypto.randomUUID();
  const openingOperationId = operationIdAt();
  await db.insertInto("parties").values({ id: ownerId, code: ownerId, name: "Owner", active: 1 }).execute();
  await db.insertInto("party_roles").values([{ party_id: ownerId, role: "own_organization" }, { party_id: ownerId, role: "stock_owner" }]).execute();
  await db.insertInto("party_sites").values({ id: siteId, party_id: ownerId, code: siteId, name: "Site", active: 1 }).execute();
  await db.insertInto("warehouses").values({ id: warehouseId, operator_site_id: siteId, code: warehouseId, name: "Warehouse", active: 1 }).execute();
  await db.insertInto("locations").values({ id: locationId, warehouse_id: warehouseId, parent_location_id: null, code: "A-01", name: "Shelf A", kind: "stock", active: 1 }).execute();
  await db.insertInto("product_families").values({ id: familyId, code: familyId, name: "Item", active: 1 }).execute();
  await db.insertInto("products").values({ id: productId, family_id: familyId, code: "SKU-A", name: "Each", package_kind: "each", unit_label: "pcs", quantity_scale: 0, active: 1 }).execute();
  await binding.batch([
    binding.prepare("INSERT INTO operation_records (operation_id,idempotency_key,client_operation_id,request_fingerprint,result_json) VALUES (?,?,?,?,?)")
      .bind(openingOperationId, openingOperationId, openingOperationId, "opening", "{}"),
    binding.prepare("INSERT INTO stock_postings (id,posting_type,operation_id,client_operation_id,posted_at) VALUES (?,'opening',?,?,?)")
      .bind(openingId, openingOperationId, openingOperationId, new Date().toISOString()),
    binding.prepare("INSERT INTO stock_posting_lines (posting_id,line_no,account_kind,owner_party_id,product_id,lot_id,location_id,quantity_atoms) VALUES (?,1,'adjustment',?,?,NULL,NULL,-10)")
      .bind(openingId, ownerId, productId),
    binding.prepare("INSERT INTO stock_posting_lines (posting_id,line_no,account_kind,owner_party_id,product_id,lot_id,location_id,quantity_atoms) VALUES (?,2,'location',?,?,NULL,?,10)")
      .bind(openingId, ownerId, productId, locationId),
  ]);

  const get = (path: string) => new Request(`http://localhost${path}`);
  const first = await handleInventoryWorkflow(get("/v1/workflows/inventory/step-1/items"), db, binding);
  assert.equal(first?.status, 200);
  const firstBody = await first!.json() as { items: Array<{ itemId: string }> };
  assert.ok(firstBody.items.some((item) => item.itemId === locationId));
  const details = await handleInventoryWorkflow(get(`/v1/workflows/inventory/step-2/items?step1ItemId=${locationId}`), db, binding);
  assert.equal(details?.status, 200);
  const detailBody = await details!.json() as { items: Array<{ itemId: string; version: string; displayValues: Array<{ fieldId: string; value: string }> }> };
  assert.equal(detailBody.items.length, 1);
  const target = detailBody.items[0]!;
  assert.equal(target.displayValues.find((item) => item.fieldId === "book_quantity")?.value, "10");

  const key = operationIdAt();
  const payload = { clientOperationId: key, step1ItemId: locationId,
    targets: [{ itemId: target.itemId, expectedVersion: target.version, inputs: [{ fieldId: "quantity", value: 7 }] }] };
  const command = (body: unknown) => new Request("http://localhost/v1/workflows/inventory/actions/confirm", {
    method: "POST", headers: { "Content-Type": "application/json", "Idempotency-Key": key }, body: JSON.stringify(body),
  });
  assert.equal((await handleInventoryWorkflow(command(payload), db, binding))?.status, 403);
  const confirmed = await handleInventoryWorkflow(command(payload), db, binding, true);
  assert.equal(confirmed?.status, 200, await confirmed!.clone().text());
  const result = await confirmed!.json();
  assert.deepEqual(await (await handleInventoryWorkflow(command(payload), db, binding, true))!.json(), result);
  assert.equal((await handleInventoryWorkflow(command({ ...payload, targets: [{ ...payload.targets[0], inputs: [{ fieldId: "quantity", value: 8 }] }] }), db, binding, true))?.status, 409);
  assert.equal((await db.selectFrom("inventory_counts").selectAll().execute()).length, 1);
  assert.equal((await db.selectFrom("stock_postings").selectAll().execute()).length, 2);
  const count = await db.selectFrom("inventory_counts").select(["status", "approved_at"]).executeTakeFirstOrThrow();
  assert.equal(count.status, "approved");
  assert.ok(count.approved_at);
  const updated = await handleInventoryWorkflow(get(`/v1/workflows/inventory/step-2/items?step1ItemId=${locationId}`), db, binding);
  const updatedBody = await updated!.json() as typeof detailBody;
  assert.equal(updatedBody.items[0]!.displayValues.find((item) => item.fieldId === "book_quantity")?.value, "7");
  const staleKey = operationIdAt();
  assert.equal((await handleInventoryWorkflow(new Request("http://localhost/v1/workflows/inventory/actions/confirm", {
    method: "POST", headers: { "Content-Type": "application/json", "Idempotency-Key": staleKey },
    body: JSON.stringify({ ...payload, clientOperationId: staleKey }),
  }), db, binding, true))?.status, 409);
  assert.equal((await db.selectFrom("inventory_counts").selectAll().execute()).length, 1);
  const posting = await db.selectFrom("stock_postings").select("id")
    .where("client_operation_id", "=", key).executeTakeFirstOrThrow();
  await db.deleteFrom("operation_records").where("idempotency_key", "=", key).execute();
  const retained = await handleStockApi(get(`/v1/stock-postings/${posting.id}`), db, binding);
  assert.equal(retained?.status, 200);
  assert.equal((await retained!.json() as { clientOperationId: string }).clientOperationId, key);
  await db.destroy();
});
