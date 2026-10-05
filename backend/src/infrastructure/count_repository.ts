import { sql, type Kysely } from "kysely";
import type { Database } from "../db/client.ts";
import type { CountRepository } from "../application/count_use_cases.ts";
import { formatQuantity } from "../domain/inventory_format.ts";
import { executeInventoryBatch } from "./inventory_batch.ts";

export class D1CountRepository implements CountRepository {
  private readonly database: Kysely<Database>;
  private readonly binding: D1Database;
  constructor(database: Kysely<Database>, binding: D1Database) {
    this.database = database;
    this.binding = binding;
  }

  operation(key: string) {
    return this.database.selectFrom("operation_records").select(["request_fingerprint", "result_json"])
      .where("idempotency_key", "=", key).executeTakeFirst();
  }

  async view(countId: string) {
    const count = await this.database.selectFrom("inventory_counts").selectAll().where("id", "=", countId).executeTakeFirst();
    if (!count) return null;
    const lines = await this.database.selectFrom("inventory_count_lines").selectAll()
      .where("count_id", "=", countId).orderBy("id").execute();
    const productIds = [...new Set(lines.map((line) => line.product_id))];
    const products = productIds.length
      ? await this.database.selectFrom("products").select(["id", "quantity_scale"]).where("id", "in", productIds).execute()
      : [];
    const scales = new Map(products.map((row) => [row.id, row.quantity_scale]));
    return {
      countId: count.id, warehouseId: count.warehouse_id, scopeLocationId: count.scope_location_id,
      state: count.status, openedAt: count.opened_at,
      approvedAt: count.status === "approved" ? count.approved_at : null,
      lines: lines.map((line) => ({
        countLineId: line.id, ownerPartyId: line.owner_party_id, productId: line.product_id,
        lotId: line.lot_id, locationId: line.location_id,
        countedQuantity: line.counted_quantity_atoms === null ? null : formatQuantity(line.counted_quantity_atoms, scales.get(line.product_id) ?? 0),
        baselinePostingSequence: line.baseline_posting_sequence,
        baselineQuantity: formatQuantity(line.baseline_quantity_atoms, scales.get(line.product_id) ?? 0),
        version: line.version,
      })),
    };
  }

  async activeWarehouse(warehouseId: string): Promise<boolean> {
    const row = await this.database.selectFrom("warehouses").select("active")
      .where("id", "=", warehouseId).executeTakeFirst();
    return row?.active === 1;
  }

  async validScopeLocation(warehouseId: string, locationId: string): Promise<boolean> {
    const row = await this.database.selectFrom("locations").select(["warehouse_id", "active"])
      .where("id", "=", locationId).executeTakeFirst();
    return row?.warehouse_id === warehouseId && row.active === 1;
  }

  count(countId: string) {
    return this.database.selectFrom("inventory_counts").select(["status", "warehouse_id", "scope_location_id"])
      .where("id", "=", countId).executeTakeFirst();
  }

  async inScope(locationId: string, count: { warehouse_id: string; scope_location_id: string | null }): Promise<boolean> {
    let current: string | null = locationId;
    const seen = new Set<string>();
    while (current !== null && !seen.has(current)) {
      seen.add(current);
      const row: { warehouse_id: string; parent_location_id: string | null; kind: string; active: number } | undefined =
        await this.database.selectFrom("locations").select(["warehouse_id", "parent_location_id", "kind", "active"])
          .where("id", "=", current).executeTakeFirst();
      if (!row || row.warehouse_id !== count.warehouse_id || row.active !== 1) return false;
      if (current === locationId && row.kind !== "stock") return false;
      if (count.scope_location_id === null || current === count.scope_location_id) return true;
      current = row.parent_location_id;
    }
    return false;
  }

  async stockKey(ownerId: string, productId: string, lotId: string | null): Promise<{ scale: number } | null> {
    const owner = await this.database.selectFrom("party_roles").select("party_id")
      .where("party_id", "=", ownerId).where("role", "=", "stock_owner").executeTakeFirst();
    const product = await this.database.selectFrom("products").select(["family_id", "quantity_scale", "active"])
      .where("id", "=", productId).executeTakeFirst();
    const lot = lotId ? await this.database.selectFrom("lots").select(["product_family_id", "active"])
      .where("id", "=", lotId).executeTakeFirst() : null;
    if (!owner || !product || product.active !== 1 ||
        (lotId && (!lot || lot.active !== 1 || lot.product_family_id !== product.family_id))) return null;
    return { scale: product.quantity_scale };
  }

  async baseline(ownerId: string, productId: string, lotId: string | null, locationId: string): Promise<{ sequence: number; quantity: number }> {
    let query = this.database.selectFrom("stock_posting_lines as line")
      .innerJoin("stock_postings as posting", "posting.id", "line.posting_id")
      .select([
        sql<number>`coalesce(sum(line.quantity_atoms), 0)`.as("quantity"),
        sql<number>`coalesce(max(posting.posting_sequence), 0)`.as("sequence"),
      ])
      .where("line.account_kind", "=", "location")
      .where("line.owner_party_id", "=", ownerId)
      .where("line.product_id", "=", productId)
      .where("line.location_id", "=", locationId);
    query = lotId === null ? query.where("line.lot_id", "is", null) : query.where("line.lot_id", "=", lotId);
    return query.executeTakeFirstOrThrow();
  }

  lines(countId: string) {
    return this.database.selectFrom("inventory_count_lines")
      .select(["owner_party_id", "product_id", "lot_id", "location_id", "counted_quantity_atoms", "baseline_quantity_atoms"])
      .where("count_id", "=", countId).execute();
  }

  async commitOpen(data: Parameters<CountRepository["commitOpen"]>[0]): Promise<void> {
    await executeInventoryBatch(this.binding, [
      this.database.insertInto("operation_records").values({
        operation_id: data.operationId, idempotency_key: data.key, client_operation_id: data.key,
        request_fingerprint: data.fingerprint, result_json: JSON.stringify({ countId: data.countId }),
      }).compile(),
      this.database.insertInto("inventory_counts").values({
        id: data.countId, warehouse_id: data.warehouseId, scope_location_id: data.scopeLocationId,
        status: "open", opened_at: data.now, approved_at: null,
      }).compile(),
    ]);
  }

  async commitLine(data: Parameters<CountRepository["commitLine"]>[0]): Promise<void> {
    await executeInventoryBatch(this.binding, [
      this.database.insertInto("operation_records").values({
        operation_id: data.operationId, idempotency_key: data.key, client_operation_id: data.key,
        request_fingerprint: data.fingerprint, result_json: JSON.stringify({ countId: data.countId, lineId: data.lineId }),
      }).compile(),
      this.database.insertInto("inventory_count_lines").values({
        id: data.lineId, count_id: data.countId, owner_party_id: data.command.ownerPartyId,
        product_id: data.command.productId, lot_id: data.command.lotId, location_id: data.command.locationId,
        counted_quantity_atoms: data.atoms, baseline_posting_sequence: data.baseline.sequence,
        baseline_quantity_atoms: data.baseline.quantity, version: 1,
      }).compile(),
    ]);
  }

  async commitApproval(data: Parameters<CountRepository["commitApproval"]>[0]): Promise<void> {
    const queries = [
      this.database.insertInto("operation_records").values({
        operation_id: data.operationId, idempotency_key: data.key, client_operation_id: data.key,
        request_fingerprint: data.fingerprint, result_json: JSON.stringify({ countId: data.countId, postingId: data.postingId }),
      }).compile(),
      this.database.updateTable("inventory_counts").set({ status: "approved", approved_at: data.now })
        .where("id", "=", data.countId).compile(),
    ];
    if (data.adjustment.length) {
      queries.push(this.database.insertInto("stock_postings").values({
        id: data.postingId, posting_type: "adjustment", operation_id: data.operationId,
        client_operation_id: data.key,
        source_count_id: data.countId, source_work_result_id: null, reverses_posting_id: null, posted_at: data.now,
      }).compile());
      for (const line of data.adjustment) {
        queries.push(this.database.insertInto("stock_posting_lines").values({
          posting_id: data.postingId, line_no: line.lineNo, account_kind: line.accountKind,
          owner_party_id: line.ownerPartyId, product_id: line.productId, lot_id: line.lotId,
          location_id: line.locationId, quantity_atoms: line.quantityAtoms,
        }).compile());
      }
    }
    await executeInventoryBatch(this.binding, queries);
  }
}
