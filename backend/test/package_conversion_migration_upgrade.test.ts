import assert from "node:assert/strict";
import { readFileSync, readdirSync } from "node:fs";
import { resolve } from "node:path";
import { DatabaseSync } from "node:sqlite";
import test from "node:test";

const directory = resolve(import.meta.dirname, "../drizzle");
const migrations = readdirSync(directory).filter((name) => /^000[0-6]_.*\.sql$/.test(name)).sort();

function openBeforeSnapshot(): DatabaseSync {
  assert.equal(migrations.length, 7);
  const database = new DatabaseSync(":memory:");
  for (const name of migrations.slice(0, 6)) database.exec(readFileSync(resolve(directory, name), "utf8"));
  return database;
}

function seedPosting(database: DatabaseSync, kind: string): { postingId: string; operationId: string } {
  const operationId = crypto.randomUUID();
  const postingId = crypto.randomUUID();
  database.prepare("INSERT INTO operation_records (operation_id,idempotency_key,client_operation_id,request_fingerprint,result_json) VALUES (?,?,?,?,?)")
    .run(operationId, operationId, operationId, "prior", "{}");
  database.prepare("INSERT INTO stock_postings (id,posting_type,operation_id,client_operation_id,posted_at) VALUES (?,?,?,?,?)")
    .run(postingId, kind, operationId, operationId, new Date().toISOString());
  return { postingId, operationId };
}

test("0006 preserves prior postings and the count, work, and immutability guards", () => {
  const database = openBeforeSnapshot();
  try {
    const { postingId, operationId } = seedPosting(database, "opening");
    database.prepare("INSERT INTO product_families (id,code,name,active) VALUES ('family','F','Family',1)").run();
    database.prepare("INSERT INTO products (id,family_id,code,name,package_kind,unit_label,quantity_scale,active) VALUES ('sku','family','SKU','Item','each','pcs',0,1)").run();
    database.prepare("INSERT INTO parties (id,code,name,active) VALUES ('owner','OWNER','Owner',1)").run();
    database.prepare("INSERT INTO stock_posting_lines (posting_id,line_no,account_kind,owner_party_id,product_id,lot_id,location_id,quantity_atoms) VALUES (?,1,'adjustment','owner','sku',NULL,NULL,-1)")
      .run(postingId);

    database.exec(readFileSync(resolve(directory, migrations[6]!), "utf8"));
    const row = database.prepare("SELECT operation_id, client_operation_id, conversion_parent_product_id, conversion_child_product_id FROM stock_postings WHERE id = ?")
      .get(postingId) as Record<string, unknown>;
    assert.deepEqual({ ...row }, {
      operation_id: operationId, client_operation_id: operationId,
      conversion_parent_product_id: null, conversion_child_product_id: null,
    });
    const triggerNames = new Set((database.prepare("SELECT name FROM sqlite_master WHERE type = 'trigger'").all() as Array<{ name: string }>).map((row) => row.name));
    for (const name of ["stock_postings_append_only_update", "stock_postings_append_only_delete",
      "inventory_counts_approve_guard", "warehouse_work_update_guard", "products_quantity_scale_in_use",
      "stock_postings_conversion_master_guard"]) {
      assert.ok(triggerNames.has(name), `${name} must survive the rebuild`);
    }
    assert.throws(() => database.prepare("UPDATE stock_postings SET posted_at = ? WHERE id = ?")
      .run(new Date().toISOString(), postingId), /inventory\.posting_immutable/);
    assert.throws(() => database.prepare("UPDATE products SET quantity_scale = 1 WHERE id = 'sku'").run(), /product\.quantity_scale_in_use/);
    database.prepare("INSERT INTO products (id,family_id,code,name,package_kind,unit_label,quantity_scale,active) VALUES ('each','family','EACH','Each','each','pcs',0,1)").run();
    database.prepare("INSERT INTO package_contents (parent_product_id,child_product_id,contained_quantity_atoms) VALUES ('sku','each',6)").run();
    const staleOperation = crypto.randomUUID();
    database.prepare("INSERT INTO operation_records (operation_id,idempotency_key,client_operation_id,request_fingerprint,result_json) VALUES (?,?,?,?,?)")
      .run(staleOperation, staleOperation, staleOperation, "stale", "{}");
    assert.throws(() => database.prepare(`INSERT INTO stock_postings
      (id,posting_type,operation_id,client_operation_id,conversion_parent_product_id,conversion_child_product_id,
       conversion_child_atoms_per_parent_unit,conversion_parent_quantity_scale,posted_at)
      VALUES (?,'package_conversion',?,?,'sku','each',7,0,?)`)
      .run(crypto.randomUUID(), staleOperation, staleOperation, new Date().toISOString()),
    /posting\.package_snapshot_stale/);
    assert.throws(() => database.prepare(`INSERT INTO stock_postings
      (id,posting_type,operation_id,client_operation_id,conversion_parent_product_id,conversion_child_product_id,
       conversion_child_atoms_per_parent_unit,conversion_parent_quantity_scale,posted_at)
      VALUES (?,'package_conversion',?,?,'sku','each',6,1,?)`)
      .run(crypto.randomUUID(), staleOperation, staleOperation, new Date().toISOString()),
    /posting\.package_snapshot_stale/);
  } finally {
    database.close();
  }
});

test("0006 refuses to invent a ratio for an older package conversion", () => {
  const database = openBeforeSnapshot();
  try {
    seedPosting(database, "package_conversion");
    assert.throws(() => database.exec(readFileSync(resolve(directory, migrations[6]!), "utf8")),
      /stock_postings_conversion_snapshot_check/);
  } finally {
    database.close();
  }
});
