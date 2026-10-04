import { sql, type Kysely } from "kysely";
import type { Database } from "../db/client.ts";
import type { ProposedStockLine, StockPostingKind } from "../domain/stock_posting.ts";
import { formatQuantity } from "../domain/inventory_format.ts";
import { executeInventoryBatch } from "./inventory_batch.ts";
import type { StockRepository } from "../application/stock_use_cases.ts";

export async function loadPosting(database: Kysely<Database>, postingId: string): Promise<Record<string, unknown> | null> {
  const posting = await database.selectFrom("stock_postings").selectAll().where("id", "=", postingId).executeTakeFirst();
  if (!posting) return null;
  const storedLines = await database.selectFrom("stock_posting_lines").selectAll()
    .where("posting_id", "=", postingId).orderBy("line_no").execute();
  const productIds = [...new Set(storedLines.map((line) => line.product_id))];
  const products = productIds.length
    ? await database.selectFrom("products").select(["id", "quantity_scale"]).where("id", "in", productIds).execute()
    : [];
  const scales = new Map(products.map((product) => [product.id, product.quantity_scale]));
  return {
    postingId: posting.id,
    postingSequence: posting.posting_sequence,
    clientOperationId: posting.client_operation_id,
    postingType: posting.posting_type,
    postedAt: posting.posted_at,
    sourceWorkResultId: posting.source_work_result_id,
    sourceCountId: posting.source_count_id,
    reversesPostingId: posting.reverses_posting_id,
    packageConversion: posting.posting_type === "package_conversion" ? {
      parentProductId: posting.conversion_parent_product_id,
      childProductId: posting.conversion_child_product_id,
      containedChildAtomsPerParentUnit: posting.conversion_child_atoms_per_parent_unit,
      parentQuantityScale: posting.conversion_parent_quantity_scale,
    } : null,
    lines: storedLines.map((line) => ({
      lineNo: line.line_no,
      accountKind: line.account_kind,
      ownerPartyId: line.owner_party_id,
      productId: line.product_id,
      lotId: line.lot_id,
      locationId: line.location_id,
      quantityDelta: formatQuantity(line.quantity_atoms, scales.get(line.product_id) ?? 0),
    })),
  };
}

export async function referenceSnapshot(database: Kysely<Database>, lines: readonly ProposedStockLine[]) {
  const owners = [...new Set(lines.map((line) => line.ownerPartyId))];
  const products = [...new Set(lines.map((line) => line.productId))];
  const lots = [...new Set(lines.map((line) => line.lotId).filter((value): value is string => value !== null))];
  const locations = [...new Set(lines.map((line) => line.locationId).filter((value): value is string => value !== null))];
  const [partyRows, roleRows, productRows, lotRows, locationRows] = await Promise.all([
    database.selectFrom("parties").select(["id", "active"]).where("id", "in", owners).execute(),
    database.selectFrom("party_roles").select("party_id").where("party_id", "in", owners).where("role", "=", "stock_owner").execute(),
    database.selectFrom("products").select(["id", "family_id", "active"]).where("id", "in", products).execute(),
    lots.length ? database.selectFrom("lots").select(["id", "product_family_id", "active"]).where("id", "in", lots).execute() : Promise.resolve([]),
    locations.length ? database.selectFrom("locations").select(["id", "kind", "active"]).where("id", "in", locations).execute() : Promise.resolve([]),
  ]);
  return {
    activeOwners: new Set(partyRows.filter((row) => row.active === 1).map((row) => row.id)),
    ownerRoles: new Set(roleRows.map((row) => row.party_id)),
    productFamilies: new Map(productRows.filter((row) => row.active === 1).map((row) => [row.id, row.family_id])),
    lotFamilies: new Map(lotRows.filter((row) => row.active === 1).map((row) => [row.id, row.product_family_id])),
    stockLocations: new Set(locationRows.filter((row) => row.active === 1 && row.kind === "stock").map((row) => row.id)),
  };
}

export async function reversalLines(database: Kysely<Database>, postingId: string) {
  return database.selectFrom("stock_posting_lines").selectAll()
    .where("posting_id", "=", postingId).orderBy("line_no").execute();
}

export async function packageRelation(database: Kysely<Database>, a: string, b: string) {
  return await database.selectFrom("package_contents").selectAll()
    .where("parent_product_id", "=", a).where("child_product_id", "=", b).executeTakeFirst()
    ?? await database.selectFrom("package_contents").selectAll()
      .where("parent_product_id", "=", b).where("child_product_id", "=", a).executeTakeFirst()
    ?? null;
}

export async function productScale(database: Kysely<Database>, id: string) {
  const row = await database.selectFrom("products").select("quantity_scale")
    .where("id", "=", id).executeTakeFirst();
  return row?.quantity_scale ?? null;
}

export async function latestPostingSequence(database: Kysely<Database>): Promise<number> {
  const latest = await database.selectFrom("stock_postings")
    .select(sql<number>`coalesce(max(posting_sequence), 0)`.as("latest")).executeTakeFirst();
  return latest?.latest ?? 0;
}

export async function findOperation(database: Kysely<Database>, key: string) {
  return database.selectFrom("operation_records").selectAll().where("idempotency_key", "=", key).executeTakeFirst();
}

export async function productScales(database: Kysely<Database>, ids: string[]): Promise<Map<string, number>> {
  const rows = await database.selectFrom("products").select(["id", "quantity_scale"])
    .where("id", "in", ids).execute();
  return new Map(rows.map((row) => [row.id, row.quantity_scale]));
}

export async function listBalanceRows(database: Kysely<Database>, options: {
  warehouseId: string; ownerPartyId: string | null; productId: string | null;
  asOf: number; offset: number; pageSize: number;
}) {
  let query = database.selectFrom("stock_posting_lines as line")
    .innerJoin("locations as location", "location.id", "line.location_id")
    .innerJoin("stock_postings as posting", "posting.id", "line.posting_id")
    .innerJoin("products as product", "product.id", "line.product_id")
    .select([
      "line.owner_party_id as owner_party_id", "line.product_id as product_id", "line.lot_id as lot_id",
      "line.location_id as location_id", "product.quantity_scale as quantity_scale",
      sql<number>`sum(line.quantity_atoms)`.as("quantity_atoms"),
    ])
    .where("line.account_kind", "=", "location")
    .where("location.warehouse_id", "=", options.warehouseId)
    .where("posting.posting_sequence", "<=", options.asOf)
    .groupBy(["line.owner_party_id", "line.product_id", "line.lot_id", "line.location_id", "product.quantity_scale"])
    .having(sql<number>`sum(line.quantity_atoms)`, "!=", 0)
    .orderBy("line.owner_party_id").orderBy("line.product_id")
    .orderBy("line.location_id").orderBy("line.lot_id")
    .limit(options.pageSize + 1).offset(options.offset);
  if (options.ownerPartyId) query = query.where("line.owner_party_id", "=", options.ownerPartyId);
  if (options.productId) query = query.where("line.product_id", "=", options.productId);
  return query.execute();
}

export async function insertPosting(database: Kysely<Database>, binding: D1Database, data: {
  operationId: string; postingId: string; key: string; fingerprint: string;
  clientOperationId: string; kind: StockPostingKind; reversesPostingId: string | null;
  now: string; lines: readonly ProposedStockLine[];
  packageConversion: Parameters<StockRepository["commit"]>[0]["packageConversion"];
}): Promise<void> {
  const queries = [
    database.insertInto("operation_records").values({
      operation_id: data.operationId, idempotency_key: data.key,
      client_operation_id: data.clientOperationId, request_fingerprint: data.fingerprint,
      result_json: JSON.stringify({ postingId: data.postingId }),
    }).compile(),
    database.insertInto("stock_postings").values({
      id: data.postingId, posting_type: data.kind, operation_id: data.operationId,
      client_operation_id: data.clientOperationId,
      conversion_parent_product_id: data.packageConversion?.parentProductId ?? null,
      conversion_child_product_id: data.packageConversion?.childProductId ?? null,
      conversion_child_atoms_per_parent_unit: data.packageConversion?.containedChildAtomsPerParentUnit ?? null,
      conversion_parent_quantity_scale: data.packageConversion?.parentQuantityScale ?? null,
      source_work_result_id: null, source_count_id: null,
      reverses_posting_id: data.reversesPostingId, posted_at: data.now,
    }).compile(),
    ...data.lines.map((line) => database.insertInto("stock_posting_lines").values({
      posting_id: data.postingId, line_no: line.lineNo, account_kind: line.accountKind,
      owner_party_id: line.ownerPartyId, product_id: line.productId,
      lot_id: line.lotId, location_id: line.locationId, quantity_atoms: line.quantityAtoms,
    }).compile()),
  ];
  await executeInventoryBatch(binding, queries);
}

export class D1StockRepository implements StockRepository {
  private readonly database: Kysely<Database>;
  private readonly binding: D1Database;
  constructor(database: Kysely<Database>, binding: D1Database) {
    this.database = database;
    this.binding = binding;
  }
  operation(key: string) { return findOperation(this.database, key); }
  posting(id: string) { return loadPosting(this.database, id); }
  productScales(ids: string[]) { return productScales(this.database, ids); }
  referenceSnapshot(lines: readonly ProposedStockLine[]) { return referenceSnapshot(this.database, lines); }
  reversalLines(id: string) { return reversalLines(this.database, id); }
  packageRelation(a: string, b: string) { return packageRelation(this.database, a, b); }
  productScale(id: string) { return productScale(this.database, id); }
  commit(data: Parameters<StockRepository["commit"]>[0]) {
    return insertPosting(this.database, this.binding, data);
  }
  latestSequence() { return latestPostingSequence(this.database); }
  balanceRows(options: Parameters<StockRepository["balanceRows"]>[0]) {
    return listBalanceRows(this.database, options);
  }
}
