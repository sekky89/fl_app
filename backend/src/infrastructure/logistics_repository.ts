import { sql, type Kysely, type RawBuilder } from "kysely";
import type { Database } from "../db/client.ts";
import type { LogisticsDetail } from "../domain/logistics_execution.ts";
import type { LogisticsMutation, LogisticsActionResult } from "../application/logistics_ports.ts";
import type { AcceptedRequest } from "../application/voucher_import_ports.ts";
import { requestOwnership } from "./request_admission_repository.ts";

const MAX = 9007199254740991;
const orderJson = sql<string>`json_object('workOrderId', o.id, 'voucherDetailId', o.voucher_detail_id,
  'upstreamWorkOrderId', o.upstream_work_order_id, 'sortingMethod', o.sorting_method, 'plannedQuantity', o.planned_quantity, 'version', o.version,
  'steps', json((SELECT json_group_array(json(step_json)) FROM (SELECT json_object('workKind', s.kind, 'sequence', s.sequence,
    'completedQuantity', (SELECT coalesce(sum(r.quantity), 0) FROM t_work_results r WHERE r.work_order_id = o.id AND r.work_kind = s.kind))
    AS step_json FROM t_work_order_steps s WHERE s.work_order_id = o.id ORDER BY s.sequence))))`;
const reservationJson = sql<string>`json_object('reservationId', r.id, 'voucherDetailId', r.voucher_detail_id,
  'stockBalanceId', r.stock_balance_id, 'quantity', r.quantity, 'consumedQuantity', r.consumed_quantity,
  'released', json(CASE WHEN r.released = 1 THEN 'true' ELSE 'false' END), 'version', r.version,
  'allocations', json((SELECT json_group_array(json(slot_json)) FROM
    (SELECT json_object('stockBalanceId', slot.stock_balance_id, 'quantity', slot.quantity) AS slot_json
      FROM t_stock_reservation_details slot WHERE slot.reservation_id = r.id AND slot.quantity > 0 ORDER BY slot.stock_balance_id))))`;
const countJson = sql<string>`json_object('inventoryCountId', c.id, 'stockBalanceId', c.stock_balance_id,
  'baselineQuantity', c.baseline_quantity, 'countedQuantity', c.counted_quantity, 'version', c.version,
  'approvedAt', CASE WHEN c.approved_at IS NULL THEN NULL ELSE strftime('%Y-%m-%dT%H:%M:%fZ', c.approved_at / 1000.0, 'unixepoch') END)`;

export async function findLogisticsDetail(database: Kysely<Database>, id: number): Promise<LogisticsDetail | null> {
  const row = await database.selectFrom("t_voucher_details as d").innerJoin("t_vouchers as v", "v.id", "d.voucher_id")
    .innerJoin("m_logistics_stock_types as l", "l.id", "d.logistics_stock_type_id")
    .select(["d.id", "v.voucher_type", "d.item_variant_id", "d.package_quantity", "d.loose_quantity", "d.units_per_package", "d.logistics_stock_type_id", "l.code"])
    .where("d.id", "=", id).where("l.deleted_at", "is", null).executeTakeFirst();
  return row ? { id: row.id, voucherType: row.voucher_type, itemVariantId: row.item_variant_id,
    packageQuantity: row.package_quantity, looseQuantity: row.loose_quantity, unitsPerPackage: row.units_per_package,
    logisticsStockTypeId: row.logistics_stock_type_id, logisticsStockTypeCode: row.code } : null;
}
export async function findLogisticsWorkOrder(database: Kysely<Database>, id: number): Promise<unknown | null> {
  const result = await sql<{ body: string }>`SELECT ${orderJson} AS body FROM t_work_orders o WHERE o.id = ${id}`.execute(database);
  return result.rows[0] ? JSON.parse(result.rows[0].body) : null;
}
export async function listLogisticsWorkOrders(database: Kysely<Database>, itemVariantId: number | null, voucherType: string | null, afterId: number, limit: number) {
  const filters = [sql`o.id > ${afterId}`];
  if (itemVariantId !== null) filters.push(sql`d.item_variant_id = ${itemVariantId}`);
  if (voucherType !== null) filters.push(sql`v.voucher_type = ${voucherType}`);
  const rows = await sql<{ body: string }>`SELECT ${orderJson} AS body FROM t_work_orders o
    JOIN t_voucher_details d ON d.id = o.voucher_detail_id JOIN t_vouchers v ON v.id = d.voucher_id
    WHERE ${sql.join(filters, sql` AND `)} ORDER BY o.id LIMIT ${limit + 1}`.execute(database);
  const items = rows.rows.slice(0, limit).map((row) => JSON.parse(row.body));
  return { items, nextAfterId: rows.rows.length > limit ? items.at(-1)!.workOrderId as number : null };
}
export async function listLogisticsReservations(database: Kysely<Database>, stockBalanceId: number | null, afterId: number, limit: number) {
  const rows = await sql<{ body: string }>`SELECT ${reservationJson} AS body FROM t_stock_reservations r WHERE r.id > ${afterId}
    AND (${stockBalanceId} IS NULL OR r.stock_balance_id = ${stockBalanceId} OR EXISTS
      (SELECT 1 FROM t_stock_reservation_details WHERE reservation_id = r.id AND stock_balance_id = ${stockBalanceId} AND quantity > 0))
    ORDER BY r.id LIMIT ${limit + 1}`.execute(database);
  const items = rows.rows.slice(0, limit).map((row) => JSON.parse(row.body));
  return { items, nextAfterId: rows.rows.length > limit ? items.at(-1)!.reservationId as number : null };
}
export async function listLogisticsCounts(database: Kysely<Database>, stockBalanceId: number | null, afterId: number, limit: number) {
  const rows = await sql<{ body: string }>`SELECT ${countJson} AS body FROM t_inventory_counts c WHERE c.id > ${afterId}
    AND (${stockBalanceId} IS NULL OR c.stock_balance_id = ${stockBalanceId}) ORDER BY c.id LIMIT ${limit + 1}`.execute(database);
  const items = rows.rows.slice(0, limit).map((row) => JSON.parse(row.body));
  return { items, nextAfterId: rows.rows.length > limit ? items.at(-1)!.inventoryCountId as number : null };
}
export async function listLogisticsCandidates(database: Kysely<Database>, kind: string, partnerOrgId: number | null,
  officeId: number | null, destinationOfficeId: number | null, afterId: number, limit: number) {
  const incoming = ["receiving", "putaway", "labeling", "sorting", "container_sorting"].includes(kind);
  const operation = incoming ? "receipt" : "shipment";
  const operationFilter = kind === "putaway" || kind === "picking"
    ? sql`v.voucher_type IN (${operation}, ${kind})` : sql`v.voucher_type = ${operation}`;
  const filters: RawBuilder<unknown>[] = [sql`d.id > ${afterId}`, operationFilter,
    sql`i.deleted_at IS NULL AND p.deleted_at IS NULL AND variant.deleted_at IS NULL AND l.deleted_at IS NULL`];
  if (partnerOrgId !== null) filters.push(sql`partner.org_id = ${partnerOrgId}`);
  if (officeId !== null) filters.push(incoming ? sql`v.delivery_from_office_id = ${officeId}` : sql`v.delivery_to_office_id = ${officeId}`);
  if (destinationOfficeId !== null) filters.push(sql`(v.delivery_to_office_id = ${destinationOfficeId} OR v.final_delivery_to_office_id = ${destinationOfficeId})`);
  if (["putaway", "picking"].includes(kind)) filters.push(sql`l.code = 'DC'`);
  if (["labeling", "sorting", "container_sorting"].includes(kind)) filters.push(sql`l.code = 'TC2'`);
  const rows = await sql<{ body: string }>`SELECT json_object('voucherDetailId', d.id, 'voucherId', v.id,
    'transactionId', t.id, 'voucherNumber', t.voucher_number, 'voucherType', v.voucher_type, 'itemVariantId', d.item_variant_id,
    'itemCode', i.code, 'origin', variant.origin, 'specification', variant.specification,
    'packageQuantity', d.package_quantity, 'looseQuantity', d.loose_quantity, 'unitsPerPackage', d.units_per_package,
    'quantity', d.package_quantity * d.units_per_package + d.loose_quantity, 'logisticsStockTypeCode', l.code,
    'deliveryFromOfficeId', v.delivery_from_office_id, 'deliveryToOfficeId', v.delivery_to_office_id,
    'finalDeliveryToOfficeId', v.final_delivery_to_office_id, 'workOrderId', o.id) AS body
    FROM t_voucher_details d JOIN t_vouchers v ON v.id = d.voucher_id JOIN t_transactions t ON t.id = v.transaction_id
    JOIN m_item_variants variant ON variant.id = d.item_variant_id JOIN m_item_packages p ON p.id = variant.item_package_id
    JOIN m_items i ON i.id = p.item_id JOIN m_logistics_stock_types l ON l.id = d.logistics_stock_type_id
    LEFT JOIN m_org_offices partner ON partner.id = CASE WHEN ${incoming ? 1 : 0} = 1 THEN v.delivery_from_office_id ELSE v.delivery_to_office_id END
    LEFT JOIN t_work_orders o ON o.voucher_detail_id = d.id WHERE ${sql.join(filters, sql` AND `)} ORDER BY d.id LIMIT ${limit + 1}`.execute(database);
  const items = rows.rows.slice(0, limit).map((row) => JSON.parse(row.body));
  return { items, nextAfterId: rows.rows.length > limit ? items.at(-1)!.voucherDetailId as number : null };
}
export async function listLogisticsStocks(database: Kysely<Database>, ownerOrgId: number, itemVariantId: number | null,
  locationId: number | null, afterId: number, limit: number) {
  let query = database.selectFrom("t_stock_balances").selectAll().where("owner_org_id", "=", ownerOrgId).where("id", ">", afterId);
  if (itemVariantId !== null) query = query.where("item_variant_id", "=", itemVariantId);
  if (locationId !== null) query = query.where("location_id", "=", locationId);
  const rows = await query.orderBy("id").limit(limit + 1).execute();
  const items = rows.slice(0, limit).map((row) => ({ stockBalanceId: row.id, ownerOrgId: row.owner_org_id,
    itemVariantId: row.item_variant_id, locationId: row.location_id, lotId: row.lot_id, stockStatusId: row.stock_status_id,
    quantity: row.quantity, reservedQuantity: row.reserved_quantity, availableQuantity: row.quantity - row.reserved_quantity }));
  return { items, nextAfterId: rows.length > limit ? items.at(-1)!.stockBalanceId : null };
}

/** A decision marker is stored in the same batch before any mutation. All later writes
 * read that marker, so a losing optimistic update cannot mutate related records. */
async function atomic(database: Kysely<Database>, binding: D1Database, claim: AcceptedRequest, condition: RawBuilder<unknown>,
  status: number, code: string | RawBuilder<unknown>, mutations: (guard: RawBuilder<unknown>) => RawBuilder<unknown>[], body: RawBuilder<unknown>): Promise<LogisticsActionResult> {
  const owned = requestOwnership(claim);
  const guard = sql`${owned} AND EXISTS (SELECT 1 FROM api_request_records WHERE id = ${claim.id} AND response_status = ${status})`;
  const statements = [sql`UPDATE api_request_records SET response_status = CASE WHEN ${condition} THEN ${status} ELSE 409 END
    WHERE id = ${claim.id} AND ${owned}`, ...mutations(guard),
    sql`UPDATE api_request_records SET state = 'completed', response_body_json = CASE WHEN response_status = ${status}
      THEN (${body}) ELSE json_object('code', ${code}) END WHERE id = ${claim.id} AND ${owned} RETURNING response_status, response_body_json`];
  const results = await binding.batch<{ response_status: number; response_body_json: string }>(statements.map((statement) => {
    const compiled = statement.compile(database); return binding.prepare(compiled.sql).bind(...compiled.parameters);
  }));
  if (results.some((result) => !result.success)) throw Error("Logistics atomic commit failed");
  const response = results.at(-1)?.results[0];
  if (!response?.response_body_json) throw Error("Logistics commit lost its admission claim");
  return { status: response.response_status, body: JSON.parse(response.response_body_json) };
}

export async function mutateLogistics(database: Kysely<Database>, binding: D1Database, claim: AcceptedRequest, command: LogisticsMutation): Promise<LogisticsActionResult> {
  if (command.kind === "plan") {
    const p = command.plan;
    const upstream = p.upstreamWorkOrderId === null ? sql`1` : sql`EXISTS (SELECT 1 FROM t_work_orders upstream
      JOIN t_voucher_details parent_detail ON parent_detail.id = upstream.voucher_detail_id
      JOIN t_vouchers parent_voucher ON parent_voucher.id = parent_detail.voucher_id
      JOIN t_voucher_details child_detail ON child_detail.item_variant_id = parent_detail.item_variant_id
        AND child_detail.logistics_stock_type_id = parent_detail.logistics_stock_type_id
      JOIN t_vouchers child_voucher ON child_voucher.id = child_detail.voucher_id
      JOIN m_logistics_stock_types logistics ON logistics.id = child_detail.logistics_stock_type_id
      WHERE upstream.id = ${p.upstreamWorkOrderId} AND child_detail.id = ${p.voucherDetailId} AND parent_voucher.voucher_type = 'receipt'
        AND child_voucher.voucher_type = 'shipment' AND (logistics.code <> 'TC2' OR child_voucher.delivery_to_office_id IS NOT NULL)
        AND upstream.planned_quantity >= ${p.quantity} + (SELECT coalesce(sum(planned_quantity), 0) FROM t_work_orders
          WHERE upstream_work_order_id = upstream.id AND voucher_detail_id <> ${p.voucherDetailId}))`;
    return atomic(database, binding, claim, sql`EXISTS (SELECT 1 FROM t_voucher_details WHERE id = ${p.voucherDetailId}) AND ${upstream}
      AND NOT EXISTS (SELECT 1 FROM t_work_orders WHERE voucher_detail_id = ${p.voucherDetailId}
        AND (sorting_method IS NOT ${p.sortingMethod} OR planned_quantity <> ${p.quantity} OR upstream_work_order_id IS NOT ${p.upstreamWorkOrderId}))`, 201, "logistics.plan_conflict", (guard) => [
      sql`INSERT INTO t_work_orders (voucher_detail_id, upstream_work_order_id, sorting_method, planned_quantity)
        SELECT ${p.voucherDetailId}, ${p.upstreamWorkOrderId}, ${p.sortingMethod}, ${p.quantity} WHERE ${guard}
        AND NOT EXISTS (SELECT 1 FROM t_work_orders WHERE voucher_detail_id = ${p.voucherDetailId})`,
      ...p.kinds.map((kind, index) => sql`INSERT INTO t_work_order_steps (work_order_id, kind, sequence)
        SELECT id, ${kind}, ${index + 1} FROM t_work_orders WHERE voucher_detail_id = ${p.voucherDetailId} AND ${guard} ON CONFLICT DO NOTHING`),
    ], sql`SELECT ${orderJson} FROM t_work_orders o WHERE o.voucher_detail_id = ${p.voucherDetailId}`);
  }
  if (command.kind === "execute") return execute(database, binding, claim, command);
  if (command.kind === "reserve" || command.kind === "change_reservation" || command.kind === "release_reservation") return reserve(database, binding, claim, command);
  return count(database, binding, claim, command);
}

function sourceKey(input: Extract<LogisticsMutation, { kind: "execute" }>["input"], itemVariant: RawBuilder<unknown>, locationId: number | undefined) {
  return sql`owner_org_id = ${input.ownerOrgId} AND item_variant_id = (${itemVariant}) AND location_id = ${locationId ?? null}
    AND lot_id = ${input.lotId} AND stock_status_id = ${input.stockStatusId}`;
}

async function execute(database: Kysely<Database>, binding: D1Database, claim: AcceptedRequest, command: Extract<LogisticsMutation, { kind: "execute" }>) {
  const { input: i, workOrderId: id, effects } = command;
  const outgoing = effects.sourceQuantityDelta !== null;
  const incoming = effects.destinationQuantityDelta !== null;
  const usesReservation = effects.reservationDisposition !== "none";
  const variant = sql`SELECT d.item_variant_id FROM t_work_orders o JOIN t_voucher_details d ON d.id = o.voucher_detail_id WHERE o.id = ${id}`;
  const source = sourceKey(i, variant, i.sourceLocationId);
  const destination = sourceKey(i, variant, i.destinationLocationId);
  const reservation = sql`SELECT slot.quantity FROM t_stock_reservations r
    JOIN t_stock_reservation_details slot ON slot.reservation_id = r.id
    JOIN t_stock_balances b ON b.id = slot.stock_balance_id JOIN t_work_orders o ON o.voucher_detail_id = r.voucher_detail_id
    WHERE r.id = ${i.reservationId ?? null} AND o.id = ${id} AND r.released = 0 AND ${source}`;
  // TC2 sorting establishes the direct consignee. A child's shipment cannot borrow
  // another consignee's completed sorting quantities from the same upstream order.
  const ownDestination = sql`SELECT v.delivery_to_office_id FROM t_voucher_details d
    JOIN t_vouchers v ON v.id = d.voucher_id WHERE d.id = o.voucher_detail_id`;
  const sortedUpstream = sql`EXISTS (SELECT 1 FROM t_work_order_steps WHERE work_order_id = o.upstream_work_order_id
    AND kind IN ('sorting', 'container_sorting'))`;
  // Validated numeric identities can be SQL literals here: the repeated correlated
  // sums otherwise exceed D1's parameter limit for a single decision statement.
  const dimensions = sql`r.owner_org_id = ${sql.lit(i.ownerOrgId)} AND r.lot_id = ${sql.lit(i.lotId)}
    AND r.stock_status_id = ${sql.lit(i.stockStatusId)}`;
  const sourceLocation = sql.lit(i.sourceLocationId ?? null);
  const currentDimensions = sql`SELECT coalesce(sum(r.quantity), 0) FROM t_work_results r
    WHERE r.work_order_id = o.id AND r.work_kind = s.kind AND ${dimensions}`;
  const currentSource = sql`SELECT coalesce(sum(r.quantity), 0) FROM t_work_results r
    WHERE r.work_order_id = o.id AND r.work_kind = s.kind AND ${dimensions} AND r.source_location_id = ${sourceLocation}`;
  const previousDimensions = sql`SELECT coalesce(sum(r.quantity), 0) FROM t_work_results r
    JOIN t_work_order_steps previous ON previous.work_order_id = r.work_order_id AND previous.kind = r.work_kind
    WHERE previous.work_order_id = o.id AND previous.sequence = s.sequence - 1 AND ${dimensions}`;
  const previousSource = sql`SELECT coalesce(sum(r.quantity), 0) FROM t_work_results r
    JOIN t_work_order_steps previous ON previous.work_order_id = r.work_order_id AND previous.kind = r.work_kind
    WHERE previous.work_order_id = o.id AND previous.sequence = s.sequence - 1 AND ${dimensions}
      AND r.destination_location_id = ${sourceLocation}`;
  const conditions: RawBuilder<unknown>[] = [sql`EXISTS (SELECT 1 FROM t_work_orders o JOIN t_work_order_steps s ON s.work_order_id = o.id
    WHERE o.id = ${id} AND s.kind = ${i.workKind} AND o.planned_quantity >= ${i.quantity} +
      (SELECT coalesce(sum(quantity), 0) FROM t_work_results WHERE work_order_id = o.id AND work_kind = s.kind)
      AND (s.sequence = 1 OR ${i.quantity} + (SELECT coalesce(sum(quantity), 0) FROM t_work_results WHERE work_order_id = o.id AND work_kind = s.kind)
        <= (SELECT coalesce(sum(r.quantity), 0) FROM t_work_results r JOIN t_work_order_steps previous ON previous.work_order_id = r.work_order_id AND previous.kind = r.work_kind
          WHERE previous.work_order_id = o.id AND previous.sequence = s.sequence - 1))
      AND (s.sequence = 1 OR (${i.quantity} + (${currentDimensions}) <= (${previousDimensions})
        AND (s.kind = 'labeling' OR (SELECT kind FROM t_work_order_steps WHERE work_order_id = o.id AND sequence = s.sequence - 1) = 'labeling'
          OR ${i.quantity} + (${currentSource}) <= (${previousSource}))))
      AND (s.kind <> 'sorting' OR ${i.quantity} + (${currentSource}) <=
        (SELECT coalesce(sum(r.quantity), 0) FROM t_work_results r WHERE r.work_order_id = o.id AND r.work_kind = 'receiving'
          AND ${dimensions} AND r.destination_location_id = ${sourceLocation}))
      AND (o.upstream_work_order_id IS NULL OR ((NOT ${sortedUpstream} OR (${ownDestination}) IS NOT NULL) AND ${i.quantity} +
        (SELECT coalesce(sum(r.quantity), 0) FROM t_work_results r JOIN t_work_orders child ON child.id = r.work_order_id
          JOIN t_voucher_details child_detail ON child_detail.id = child.voucher_detail_id
          JOIN t_vouchers child_voucher ON child_voucher.id = child_detail.voucher_id
          WHERE child.upstream_work_order_id = o.upstream_work_order_id AND r.work_kind = 'shipping'
            AND r.owner_org_id = ${i.ownerOrgId} AND r.lot_id = ${i.lotId} AND r.stock_status_id = ${i.stockStatusId}
            AND r.source_location_id = ${i.sourceLocationId ?? null}
            AND (NOT ${sortedUpstream} OR child_voucher.delivery_to_office_id = (${ownDestination})))
        <= (SELECT coalesce(sum(r.quantity), 0) FROM t_work_results r JOIN t_work_order_steps last_step ON last_step.work_order_id = r.work_order_id AND last_step.kind = r.work_kind
          WHERE r.work_order_id = o.upstream_work_order_id AND last_step.sequence =
            (SELECT max(sequence) FROM t_work_order_steps WHERE work_order_id = o.upstream_work_order_id)
            AND r.owner_org_id = ${i.ownerOrgId} AND r.lot_id = ${i.lotId} AND r.stock_status_id = ${i.stockStatusId}
            AND r.destination_location_id = ${i.sourceLocationId ?? null}
            AND (NOT ${sortedUpstream} OR r.delivery_to_office_id = (${ownDestination}))))))`,
    sql`EXISTS (SELECT 1 FROM m_orgs WHERE id = ${i.ownerOrgId} AND deleted_at IS NULL)`,
    sql`EXISTS (SELECT 1 FROM t_lots WHERE id = ${i.lotId})`,
    sql`EXISTS (SELECT 1 FROM m_stock_statuses WHERE id = ${i.stockStatusId} AND deleted_at IS NULL)`];
  for (const location of [i.sourceLocationId, i.destinationLocationId]) if (location !== undefined) conditions.push(sql`EXISTS (SELECT 1 FROM m_locations WHERE id = ${location} AND deleted_at IS NULL)`);
  if (i.deliveryToOfficeId !== undefined) conditions.push(sql`EXISTS (SELECT 1 FROM m_org_offices WHERE id = ${i.deliveryToOfficeId} AND deleted_at IS NULL)`);
  if (outgoing) conditions.push(sql`EXISTS (SELECT 1 FROM t_stock_balances WHERE ${source}
    AND quantity - reserved_quantity + coalesce((${reservation}), 0) >= ${i.quantity})`);
  if (usesReservation) conditions.push(sql`coalesce((${reservation}), 0) >= ${i.quantity}`);
  if (incoming) conditions.push(sql`coalesce((SELECT quantity FROM t_stock_balances WHERE ${destination}), 0) <= ${MAX - i.quantity}`);
  return atomic(database, binding, claim, sql.join(conditions, sql` AND `), 201, "logistics.execution_conflict", (guard) => {
    const writes: RawBuilder<unknown>[] = [sql`INSERT INTO t_work_results (work_order_id, work_kind, quantity, owner_org_id, lot_id,
      stock_status_id, source_location_id, destination_location_id, delivery_to_office_id, container_code, reservation_id, operation_key)
      SELECT ${id}, ${i.workKind}, ${i.quantity}, ${i.ownerOrgId}, ${i.lotId}, ${i.stockStatusId}, ${i.sourceLocationId ?? null},
      ${i.destinationLocationId ?? null}, ${i.deliveryToOfficeId ?? null}, ${i.containerCode ?? null}, ${i.reservationId ?? null}, ${claim.key} WHERE ${guard}`];
    if (incoming) writes.push(sql`INSERT INTO t_stock_balances (owner_org_id, item_variant_id, location_id, lot_id, stock_status_id)
      SELECT ${i.ownerOrgId}, (${variant}), ${i.destinationLocationId!}, ${i.lotId}, ${i.stockStatusId} WHERE ${guard} ON CONFLICT DO NOTHING`);
    if (outgoing) writes.push(sql`UPDATE t_stock_balances SET quantity = quantity + ${effects.sourceQuantityDelta},
      reserved_quantity = reserved_quantity - ${usesReservation ? i.quantity : 0} WHERE ${source} AND ${guard}`);
    if (incoming) writes.push(sql`UPDATE t_stock_balances SET quantity = quantity + ${effects.destinationQuantityDelta},
      reserved_quantity = reserved_quantity + ${effects.reservationDisposition === "transfer" ? i.quantity : 0} WHERE ${destination} AND ${guard}`);
    if (usesReservation) {
      writes.push(sql`UPDATE t_stock_reservation_details SET quantity = quantity - ${i.quantity}
        WHERE reservation_id = ${i.reservationId} AND stock_balance_id = (SELECT id FROM t_stock_balances WHERE ${source}) AND ${guard}`);
      if (incoming) writes.push(sql`INSERT INTO t_stock_reservation_details (reservation_id, stock_balance_id, quantity)
        SELECT ${i.reservationId}, id, ${i.quantity} FROM t_stock_balances WHERE ${destination} AND ${guard}
        ON CONFLICT (reservation_id, stock_balance_id) DO UPDATE SET quantity = quantity + excluded.quantity`);
      writes.push(sql`UPDATE t_stock_reservations SET consumed_quantity = consumed_quantity + ${effects.reservationDisposition === "consume" ? i.quantity : 0}, version = version + 1
        WHERE id = ${i.reservationId} AND ${guard}`);
    }
    writes.push(sql`UPDATE t_work_orders SET version = version + 1 WHERE id = ${id} AND ${guard}`);
    if (outgoing || incoming) {
      writes.push(sql`INSERT INTO t_stock_movements (work_result_id, operation_key)
        SELECT id, ${claim.key} FROM t_work_results WHERE operation_key = ${claim.key} AND ${guard}`);
      for (const [key, delta] of [[source, effects.sourceQuantityDelta], [destination, effects.destinationQuantityDelta]] as const) {
        if (delta === null) continue;
        writes.push(sql`INSERT INTO t_stock_movement_details (movement_id, stock_balance_id, quantity_delta)
          SELECT m.id, b.id, ${delta} FROM t_stock_movements m CROSS JOIN t_stock_balances b
          WHERE m.operation_key = ${claim.key} AND ${key} AND ${guard}`);
      }
    }
    return writes;
  }, sql`SELECT json_object('workResultId', id, 'workOrderId', work_order_id, 'workKind', work_kind, 'quantity', quantity)
    FROM t_work_results WHERE operation_key = ${claim.key}`);
}

async function reserve(database: Kysely<Database>, binding: D1Database, claim: AcceptedRequest,
  command: Extract<LogisticsMutation, { kind: "reserve" | "change_reservation" | "release_reservation" }>) {
  if (command.kind === "reserve") {
    const { voucherDetailId: detail, stockBalanceId: balance, quantity } = command;
    return atomic(database, binding, claim, sql`EXISTS (SELECT 1 FROM t_stock_balances b JOIN t_voucher_details d ON d.item_variant_id = b.item_variant_id
      WHERE b.id = ${balance} AND d.id = ${detail} AND b.quantity - b.reserved_quantity >= ${quantity}
      AND d.package_quantity * d.units_per_package + d.loose_quantity >= ${quantity} +
      (SELECT coalesce(sum(CASE WHEN released = 1 THEN consumed_quantity ELSE quantity END), 0) FROM t_stock_reservations WHERE voucher_detail_id = d.id))`,
    201, "stock.reservation_conflict", (guard) => [
      sql`INSERT INTO t_stock_reservations (voucher_detail_id, stock_balance_id, quantity) SELECT ${detail}, ${balance}, ${quantity} WHERE ${guard}`,
      sql`INSERT INTO t_stock_reservation_details (reservation_id, stock_balance_id, quantity)
        SELECT id, ${balance}, ${quantity} FROM t_stock_reservations WHERE id =
          (SELECT max(id) FROM t_stock_reservations WHERE voucher_detail_id = ${detail} AND stock_balance_id = ${balance}) AND ${guard}`,
      sql`UPDATE t_stock_balances SET reserved_quantity = reserved_quantity + ${quantity} WHERE id = ${balance} AND ${guard}`,
    ], sql`SELECT ${reservationJson} FROM t_stock_reservations r WHERE r.id =
      (SELECT max(id) FROM t_stock_reservations WHERE voucher_detail_id = ${detail} AND stock_balance_id = ${balance})`);
  }
  const { reservationId: id, expectedVersion: version } = command;
  if (command.kind === "release_reservation") {
    return atomic(database, binding, claim, sql`EXISTS (SELECT 1 FROM t_stock_reservations WHERE id = ${id} AND version = ${version} AND released = 0)`,
      200, "request.version_conflict", (guard) => [
        sql`UPDATE t_stock_balances SET reserved_quantity = reserved_quantity -
          (SELECT quantity FROM t_stock_reservation_details WHERE reservation_id = ${id} AND stock_balance_id = t_stock_balances.id)
          WHERE id IN (SELECT stock_balance_id FROM t_stock_reservation_details WHERE reservation_id = ${id}) AND ${guard}`,
        sql`UPDATE t_stock_reservation_details SET quantity = 0 WHERE reservation_id = ${id} AND ${guard}`,
        sql`UPDATE t_stock_reservations SET released = 1, version = version + 1 WHERE id = ${id} AND ${guard}`,
      ], sql`SELECT ${reservationJson} FROM t_stock_reservations r WHERE r.id = ${id}`);
  }
  return atomic(database, binding, claim, sql`EXISTS (SELECT 1 FROM t_stock_reservations r JOIN t_stock_balances b ON b.id = r.stock_balance_id
    JOIN t_voucher_details d ON d.id = r.voucher_detail_id WHERE r.id = ${id} AND r.version = ${version} AND r.released = 0
    AND NOT EXISTS (SELECT 1 FROM t_work_results WHERE reservation_id = r.id AND work_kind = 'picking')
    AND r.consumed_quantity <= ${command.quantity} AND b.quantity - b.reserved_quantity >= ${command.quantity} - r.quantity
    AND d.package_quantity * d.units_per_package + d.loose_quantity >= ${command.quantity} +
      (SELECT coalesce(sum(CASE WHEN released = 1 THEN consumed_quantity ELSE quantity END), 0) FROM t_stock_reservations WHERE voucher_detail_id = d.id AND id <> r.id))`,
  200, sql`CASE WHEN EXISTS (SELECT 1 FROM t_work_results WHERE reservation_id = ${id} AND work_kind = 'picking')
    THEN 'stock.reservation_transferred' ELSE 'request.version_conflict' END`, (guard) => [
    sql`UPDATE t_stock_balances SET reserved_quantity = reserved_quantity + ${command.quantity} - (SELECT quantity FROM t_stock_reservations WHERE id = ${id})
      WHERE id = (SELECT stock_balance_id FROM t_stock_reservations WHERE id = ${id}) AND ${guard}`,
    sql`UPDATE t_stock_reservation_details SET quantity = ${command.quantity} - (SELECT consumed_quantity FROM t_stock_reservations WHERE id = ${id})
      WHERE reservation_id = ${id} AND stock_balance_id = (SELECT stock_balance_id FROM t_stock_reservations WHERE id = ${id}) AND ${guard}`,
    sql`UPDATE t_stock_reservations SET quantity = ${command.quantity}, version = version + 1 WHERE id = ${id} AND ${guard}`,
  ], sql`SELECT ${reservationJson} FROM t_stock_reservations r WHERE r.id = ${id}`);
}

async function count(database: Kysely<Database>, binding: D1Database, claim: AcceptedRequest,
  command: Extract<LogisticsMutation, { kind: "start_count" | "record_count" | "approve_count" }>) {
  if (command.kind === "start_count") return atomic(database, binding, claim,
    sql`EXISTS (SELECT 1 FROM t_stock_balances WHERE id = ${command.stockBalanceId})`, 201, "stock.balance_not_found", (guard) => [
      sql`INSERT INTO t_inventory_counts (stock_balance_id, baseline_quantity, baseline_movement_id)
        SELECT id, quantity, (SELECT coalesce(max(id), 0) FROM t_stock_movement_details WHERE stock_balance_id = t_stock_balances.id)
        FROM t_stock_balances WHERE id = ${command.stockBalanceId} AND ${guard}`,
    ], sql`SELECT ${countJson} FROM t_inventory_counts c WHERE c.id = last_insert_rowid()`);
  const { inventoryCountId: id, expectedVersion: version } = command;
  if (command.kind === "record_count") return atomic(database, binding, claim,
    sql`EXISTS (SELECT 1 FROM t_inventory_counts WHERE id = ${id} AND version = ${version} AND approved_at IS NULL)`,
    200, "request.version_conflict", (guard) => [sql`UPDATE t_inventory_counts SET counted_quantity = ${command.quantity}, version = version + 1 WHERE id = ${id} AND ${guard}`],
    sql`SELECT ${countJson} FROM t_inventory_counts c WHERE c.id = ${id}`);
  return atomic(database, binding, claim, sql`EXISTS (SELECT 1 FROM t_inventory_counts c JOIN t_stock_balances b ON b.id = c.stock_balance_id
    WHERE c.id = ${id} AND c.version = ${version} AND c.approved_at IS NULL AND c.counted_quantity IS NOT NULL
    AND c.baseline_quantity = b.quantity AND c.counted_quantity >= b.reserved_quantity
    AND NOT EXISTS (SELECT 1 FROM t_stock_movement_details WHERE stock_balance_id = b.id AND id > c.baseline_movement_id))`, 200, "stock.count_conflict", (guard) => [
      sql`INSERT INTO t_stock_movements (inventory_count_id, operation_key) SELECT ${id}, ${claim.key} WHERE ${guard}`,
      sql`INSERT INTO t_stock_movement_details (movement_id, stock_balance_id, quantity_delta)
        SELECT m.id, c.stock_balance_id, c.counted_quantity - c.baseline_quantity FROM t_stock_movements m CROSS JOIN t_inventory_counts c
        WHERE m.operation_key = ${claim.key} AND c.id = ${id} AND c.counted_quantity <> c.baseline_quantity AND ${guard}`,
      sql`UPDATE t_stock_balances SET quantity = (SELECT counted_quantity FROM t_inventory_counts WHERE id = ${id})
        WHERE id = (SELECT stock_balance_id FROM t_inventory_counts WHERE id = ${id}) AND ${guard}`,
      sql`UPDATE t_inventory_counts SET approved_at = cast(unixepoch('subsec') * 1000 as integer), version = version + 1 WHERE id = ${id} AND ${guard}`,
    ], sql`SELECT ${countJson} FROM t_inventory_counts c WHERE c.id = ${id}`);
}
