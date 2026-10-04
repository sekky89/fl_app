import { InvalidStockPosting, validateStockPosting, type ProposedStockLine, type StockPostingKind } from "../domain/stock_posting.ts";
import { formatQuantity, parseQuantity } from "../domain/inventory_format.ts";
import { validPackageConversion, type PackageConversionSnapshot } from "../domain/package_conversion.ts";

export type CreatePosting = {
  clientOperationId: string;
  postingType: StockPostingKind;
  sourceWorkResultId?: string | null;
  sourceCountId?: string | null;
  reversesPostingId?: string | null;
  lines: Array<{
    lineNo: number; accountKind: "location" | "external" | "adjustment";
    ownerPartyId: string; productId: string; lotId: string | null;
    locationId: string | null; quantityDelta: string;
  }>;
};
export type UseCaseResult = { status: number; body?: unknown; error?: string };
const failed = (status: number, error: string): UseCaseResult => ({ status, error });
export interface StockRepository {
  operation(key: string): Promise<{ request_fingerprint: string; result_json: string } | undefined>;
  posting(id: string): Promise<Record<string, unknown> | null>;
  productScales(ids: string[]): Promise<Map<string, number>>;
  referenceSnapshot(lines: readonly ProposedStockLine[]): Promise<{
    activeOwners: Set<string>; ownerRoles: Set<string>; productFamilies: Map<string, string>;
    lotFamilies: Map<string, string>; stockLocations: Set<string>;
  }>;
  reversalLines(postingId: string): Promise<Array<{
    line_no: number; account_kind: string; owner_party_id: string; product_id: string;
    lot_id: string | null; location_id: string | null; quantity_atoms: number;
  }>>;
  packageRelation(a: string, b: string): Promise<{
    parent_product_id: string; child_product_id: string; contained_quantity_atoms: number;
  } | null>;
  productScale(id: string): Promise<number | null>;
  commit(data: {
    operationId: string; postingId: string; key: string; fingerprint: string;
    clientOperationId: string; kind: StockPostingKind; reversesPostingId: string | null;
    now: string; lines: readonly ProposedStockLine[]; packageConversion: PackageConversionSnapshot | null;
  }): Promise<void>;
  latestSequence(): Promise<number>;
  balanceRows(options: {
    warehouseId: string; ownerPartyId: string | null; productId: string | null;
    asOf: number; offset: number; pageSize: number;
  }): Promise<Array<{
    owner_party_id: string; product_id: string; lot_id: string | null;
    location_id: string | null; quantity_atoms: number; quantity_scale: number;
  }>>;
}

async function validateReferences(repo: StockRepository, lines: readonly ProposedStockLine[]): Promise<string | null> {
  const facts = await repo.referenceSnapshot(lines);
  for (const line of lines) {
    if (!facts.activeOwners.has(line.ownerPartyId) || !facts.ownerRoles.has(line.ownerPartyId)) return "posting.owner_invalid";
    const family = facts.productFamilies.get(line.productId);
    if (!family) return "posting.product_invalid";
    if (line.lotId && facts.lotFamilies.get(line.lotId) !== family) return "posting.lot_invalid";
    if (line.locationId && !facts.stockLocations.has(line.locationId)) return "posting.location_invalid";
  }
  return null;
}

async function validateSpecial(repo: StockRepository, kind: StockPostingKind,
  reversesPostingId: string | null, lines: readonly ProposedStockLine[]): Promise<string | PackageConversionSnapshot | null> {
  if (kind === "reversal") {
    if (!reversesPostingId) return "posting.reversal_target_required";
    const original = await repo.reversalLines(reversesPostingId);
    if (original.length !== lines.length) return "posting.reversal_mismatch";
    for (let i = 0; i < lines.length; i++) {
      const expected = original[i]!;
      const actual = lines[i]!;
      if (actual.lineNo !== expected.line_no || actual.accountKind !== expected.account_kind ||
          actual.ownerPartyId !== expected.owner_party_id || actual.productId !== expected.product_id ||
          actual.lotId !== expected.lot_id || actual.locationId !== expected.location_id ||
          actual.quantityAtoms !== -expected.quantity_atoms) return "posting.reversal_mismatch";
    }
  } else if (reversesPostingId) return "posting.reversal_target_invalid";
  if (kind === "ownership_transfer") {
    if (lines.length !== 2 || lines[0]!.productId !== lines[1]!.productId ||
        lines[0]!.lotId !== lines[1]!.lotId || lines[0]!.locationId !== lines[1]!.locationId ||
        lines[0]!.ownerPartyId === lines[1]!.ownerPartyId) return "posting.ownership_transfer_invalid";
  }
  if (kind === "package_conversion") {
    if (lines.length !== 2) return "posting.package_conversion_invalid";
    const debit = lines.find((line) => line.quantityAtoms < 0)!;
    const credit = lines.find((line) => line.quantityAtoms > 0)!;
    const relation = await repo.packageRelation(debit.productId, credit.productId);
    if (!relation) return "posting.package_relation_missing";
    const scale = await repo.productScale(relation.parent_product_id);
    if (scale === null || !validPackageConversion(lines, relation.parent_product_id,
      relation.child_product_id, relation.contained_quantity_atoms, scale)) return "posting.package_quantity_invalid";
    return {
      parentProductId: relation.parent_product_id,
      childProductId: relation.child_product_id,
      containedChildAtomsPerParentUnit: relation.contained_quantity_atoms,
      parentQuantityScale: scale,
    };
  }
  return null;
}

export async function createStockPosting(
  repo: StockRepository, body: CreatePosting,
  key: string, fingerprint: string,
): Promise<UseCaseResult> {
  if (body.sourceCountId || body.sourceWorkResultId) return failed(422, "posting.source_managed_by_workflow");
  const replay = async (): Promise<UseCaseResult | null> => {
    const prior = await repo.operation(key);
    if (!prior) return null;
    if (prior.request_fingerprint !== fingerprint) return failed(409, "idempotency.conflict");
    const saved = JSON.parse(prior.result_json) as { postingId?: string };
    const posting = saved.postingId ? await repo.posting(saved.postingId) : null;
    return posting ? { status: 201, body: posting } : failed(503, "posting.result_missing");
  };
  const previous = await replay();
  if (previous) return previous;
  const scales = await repo.productScales([...new Set(body.lines.map((line) => line.productId))]);
  const lines: ProposedStockLine[] = [];
  for (const line of body.lines) {
    const scale = scales.get(line.productId);
    const atoms = scale === undefined ? null : parseQuantity(line.quantityDelta, scale);
    if (atoms === null) return failed(422, "posting.quantity_invalid");
    lines.push({ ...line, quantityAtoms: atoms });
  }
  lines.sort((a, b) => a.lineNo - b.lineNo);
  try { validateStockPosting(body.postingType, lines); }
  catch (error) { return failed(422, error instanceof InvalidStockPosting ? error.code : "posting.invalid"); }
  const referenceError = await validateReferences(repo, lines);
  if (referenceError) return failed(422, referenceError);
  const special = await validateSpecial(repo, body.postingType, body.reversesPostingId ?? null, lines);
  if (typeof special === "string") return failed(422, special);

  const postingId = crypto.randomUUID();
  try {
    // The use case owns this atomic boundary; the adapter translates it to one D1 batch.
    await repo.commit({
      operationId: crypto.randomUUID(), postingId, key, fingerprint,
      clientOperationId: body.clientOperationId, kind: body.postingType,
      reversesPostingId: body.reversesPostingId ?? null, now: new Date().toISOString(), lines,
      packageConversion: special,
    });
  } catch {
    return await replay() ?? failed(409, "posting.conflict");
  }
  const posting = await repo.posting(postingId);
  return posting ? { status: 201, body: posting } : failed(503, "posting.result_missing");
}

export async function getStockPosting(repo: StockRepository, id: string): Promise<UseCaseResult> {
  const posting = await repo.posting(id);
  return posting ? { status: 200, body: posting } : failed(404, "posting.not_found");
}

export async function getStockBalances(repo: StockRepository, options: {
  warehouseId: string; ownerPartyId: string | null; productId: string | null;
  pageSize: number; asOf: number | null; offset: number;
}): Promise<UseCaseResult> {
  const asOf = options.asOf ?? await repo.latestSequence();
  const rows = await repo.balanceRows({ ...options, asOf });
  const hasMore = rows.length > options.pageSize;
  const items = rows.slice(0, options.pageSize).map((row) => ({
    ownerPartyId: row.owner_party_id, productId: row.product_id, lotId: row.lot_id,
    locationId: row.location_id!, quantity: formatQuantity(row.quantity_atoms, row.quantity_scale),
    asOfPostingSequence: asOf,
  }));
  return { status: 200, body: {
    items, hasMore,
    nextCursor: hasMore ? btoa(JSON.stringify({
      sequence: asOf, offset: options.offset + options.pageSize,
      warehouseId: options.warehouseId, ownerPartyId: options.ownerPartyId, productId: options.productId,
    })) : null,
  } };
}
