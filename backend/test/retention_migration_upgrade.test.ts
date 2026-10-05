import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { readdirSync } from "node:fs";
import { resolve } from "node:path";
import { DatabaseSync } from "node:sqlite";
import test from "node:test";

test("0005 retains posted audit identity when upgrading a populated 0004 database", () => {
  const database = new DatabaseSync(":memory:");
  try {
    const directory = resolve(import.meta.dirname, "../drizzle");
    const migrations = readdirSync(directory).filter((name) => /^000[0-5]_.*\.sql$/.test(name)).sort();
    assert.equal(migrations.length, 6);
    for (const name of migrations.slice(0, 5)) database.exec(readFileSync(resolve(directory, name), "utf8"));

    const operationId = crypto.randomUUID();
    const clientOperationId = crypto.randomUUID();
    const postingId = crypto.randomUUID();
    database.prepare("INSERT INTO operation_records (operation_id,idempotency_key,client_operation_id,request_fingerprint,result_json) VALUES (?,?,?,?,?)")
      .run(operationId, clientOperationId, clientOperationId, "prior", "{}");
    database.prepare("INSERT INTO stock_postings (id,posting_type,operation_id,posted_at) VALUES (?,?,?,?)")
      .run(postingId, "opening", operationId, new Date().toISOString());

    database.exec(readFileSync(resolve(directory, migrations[5]!), "utf8"));
    const row = database.prepare("SELECT operation_id, client_operation_id FROM stock_postings WHERE id = ?")
      .get(postingId) as { operation_id: string; client_operation_id: string };
    assert.equal(row.operation_id, operationId);
    assert.equal(row.client_operation_id, clientOperationId);
    assert.throws(() => database.prepare("UPDATE stock_postings SET posted_at = ? WHERE id = ?")
      .run(new Date().toISOString(), postingId), /inventory\.posting_immutable/);
    database.prepare("DELETE FROM operation_records WHERE operation_id = ?").run(operationId);
    assert.equal(database.prepare("SELECT client_operation_id FROM stock_postings WHERE id = ?")
      .get(postingId)?.client_operation_id, clientOperationId);
  } finally {
    database.close();
  }
});
