import { sql, type Kysely } from "kysely";
import type { Database } from "../db/client.ts";
import type { StockKeyRow, WorkflowRepository } from "../application/workflow_use_cases.ts";
import { executeInventoryBatch } from "./inventory_batch.ts";

export class D1WorkflowRepository implements WorkflowRepository {
  private readonly database: Kysely<Database>;
  private readonly binding: D1Database;
  constructor(database: Kysely<Database>, binding: D1Database) {
    this.database = database;
    this.binding = binding;
  }

  location(locationId: string) {
    return this.database.selectFrom("locations as location")
      .innerJoin("warehouses as warehouse", "warehouse.id", "location.warehouse_id")
      .select(["location.id", "location.name", "location.code", "location.kind", "location.active",
        "location.warehouse_id", "warehouse.name as warehouse_name"])
      .where("location.id", "=", locationId).executeTakeFirst();
  }

  activeLocations() {
    return this.database.selectFrom("locations as location")
      .innerJoin("warehouses as warehouse", "warehouse.id", "location.warehouse_id")
      .select(["location.id", "location.name", "location.code", "location.active", "warehouse.name as warehouse_name"])
      .where("location.kind", "=", "stock").where("location.active", "=", 1)
      .orderBy("location.id").execute();
  }

  async stockKeys(locationId: string): Promise<StockKeyRow[]> {
    const rows = await this.database.selectFrom("stock_posting_lines as line")
      .innerJoin("stock_postings as posting", "posting.id", "line.posting_id")
      .innerJoin("products as product", "product.id", "line.product_id")
      .innerJoin("parties as owner", "owner.id", "line.owner_party_id")
      .leftJoin("lots as lot", "lot.id", "line.lot_id")
      .select([
        "line.owner_party_id", "line.product_id", "line.lot_id",
        sql<number>`sum(line.quantity_atoms)`.as("quantity_atoms"),
        sql<number>`max(posting.posting_sequence)`.as("posting_sequence"),
        "product.name as product_name", "product.code as product_code",
        "product.unit_label", "product.quantity_scale",
        "owner.name as owner_name", "lot.code as lot_code",
      ])
      .where("line.account_kind", "=", "location")
      .where("line.location_id", "=", locationId)
      .groupBy(["line.owner_party_id", "line.product_id", "line.lot_id", "product.name", "product.code",
        "product.unit_label", "product.quantity_scale", "owner.name", "lot.code"])
      .orderBy("line.owner_party_id").orderBy("line.product_id").orderBy("line.lot_id")
      .execute();
    return rows;
  }

  operation(key: string) {
    return this.database.selectFrom("operation_records").select(["request_fingerprint", "result_json"])
      .where("idempotency_key", "=", key).executeTakeFirst();
  }

  async commitConfirmation(data: Parameters<WorkflowRepository["commitConfirmation"]>[0]): Promise<void> {
    const queries = [
      this.database.insertInto("operation_records").values({
        operation_id: data.operationId, idempotency_key: data.key,
        client_operation_id: data.key, request_fingerprint: data.fingerprint,
        result_json: JSON.stringify(data.result),
      }).compile(),
      this.database.insertInto("inventory_counts").values({
        id: data.countId, warehouse_id: data.warehouseId, scope_location_id: data.locationId,
        status: "open", opened_at: data.now, approved_at: null,
      }).compile(),
    ];
    for (const choice of data.chosen) {
      queries.push(this.database.insertInto("inventory_count_lines").values({
        id: choice.lineId, count_id: data.countId,
        owner_party_id: choice.row.owner_party_id, product_id: choice.row.product_id,
        lot_id: choice.row.lot_id, location_id: data.locationId,
        counted_quantity_atoms: choice.countedAtoms,
        baseline_posting_sequence: choice.row.posting_sequence,
        baseline_quantity_atoms: choice.row.quantity_atoms, version: 1,
      }).compile());
    }
    queries.push(this.database.updateTable("inventory_counts").set({ status: "approved", approved_at: data.now })
      .where("id", "=", data.countId).compile());
    const changed = data.chosen.filter((choice) => choice.countedAtoms !== choice.row.quantity_atoms);
    if (changed.length) {
      queries.push(this.database.insertInto("stock_postings").values({
        id: data.postingId, posting_type: "adjustment", operation_id: data.operationId,
        client_operation_id: data.key,
        source_count_id: data.countId, source_work_result_id: null, reverses_posting_id: null,
        posted_at: data.now,
      }).compile());
      let lineNo = 1;
      for (const choice of changed) {
        const delta = choice.countedAtoms - choice.row.quantity_atoms;
        queries.push(this.database.insertInto("stock_posting_lines").values({
          posting_id: data.postingId, line_no: lineNo++, account_kind: "location",
          owner_party_id: choice.row.owner_party_id, product_id: choice.row.product_id,
          lot_id: choice.row.lot_id, location_id: data.locationId, quantity_atoms: delta,
        }).compile());
        queries.push(this.database.insertInto("stock_posting_lines").values({
          posting_id: data.postingId, line_no: lineNo++, account_kind: "adjustment",
          owner_party_id: choice.row.owner_party_id, product_id: choice.row.product_id,
          lot_id: choice.row.lot_id, location_id: null, quantity_atoms: -delta,
        }).compile());
      }
    }
    await executeInventoryBatch(this.binding, queries);
  }
}
