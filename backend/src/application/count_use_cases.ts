import { countAdjustmentLines } from "../domain/count_adjustment.ts";
import { parseQuantity } from "../domain/inventory_format.ts";

export type CountCommand = { clientOperationId: string; warehouseId: string; scopeLocationId: string | null };
export type CountLineCommand = {
  clientOperationId: string; ownerPartyId: string; productId: string;
  lotId: string | null; locationId: string; countedQuantity: string;
};
export type CountOutcome = { status: number; body?: unknown; error?: string };
const fail = (status: number, error: string): CountOutcome => ({ status, error });

export interface CountRepository {
  operation(key: string): Promise<{ request_fingerprint: string; result_json: string } | undefined>;
  view(countId: string): Promise<{ lines: Array<{ countLineId: string }> } & Record<string, unknown> | null>;
  activeWarehouse(warehouseId: string): Promise<boolean>;
  validScopeLocation(warehouseId: string, locationId: string): Promise<boolean>;
  count(countId: string): Promise<{ status: string; warehouse_id: string; scope_location_id: string | null } | undefined>;
  inScope(locationId: string, count: { warehouse_id: string; scope_location_id: string | null }): Promise<boolean>;
  stockKey(ownerId: string, productId: string, lotId: string | null): Promise<{ scale: number } | null>;
  baseline(ownerId: string, productId: string, lotId: string | null, locationId: string): Promise<{ sequence: number; quantity: number }>;
  lines(countId: string): Promise<Array<{
    owner_party_id: string; product_id: string; lot_id: string | null; location_id: string;
    counted_quantity_atoms: number | null; baseline_quantity_atoms: number;
  }>>;
  commitOpen(data: { operationId: string; key: string; fingerprint: string; countId: string; warehouseId: string; scopeLocationId: string | null; now: string }): Promise<void>;
  commitLine(data: { operationId: string; key: string; fingerprint: string; countId: string; lineId: string; command: CountLineCommand; atoms: number; baseline: { sequence: number; quantity: number } }): Promise<void>;
  commitApproval(data: { operationId: string; key: string; fingerprint: string; countId: string; postingId: string; now: string; adjustment: ReturnType<typeof countAdjustmentLines> }): Promise<void>;
}

async function replay(repo: CountRepository, key: string, fingerprint: string): Promise<{ result: Record<string, unknown> | null; error: CountOutcome | null }> {
  const row = await repo.operation(key);
  if (!row) return { result: null, error: null };
  if (row.request_fingerprint !== fingerprint) return { result: null, error: fail(409, "idempotency.conflict") };
  return { result: JSON.parse(row.result_json) as Record<string, unknown>, error: null };
}

async function countResult(repo: CountRepository, countId: string, status = 200): Promise<CountOutcome> {
  const view = await repo.view(countId);
  return view ? { status, body: view } : fail(503, "inventory_count.result_missing");
}

export async function getInventoryCount(repo: CountRepository, countId: string): Promise<CountOutcome> {
  const view = await repo.view(countId);
  return view ? { status: 200, body: view } : fail(404, "inventory_count.not_found");
}

export async function openInventoryCount(repo: CountRepository, command: CountCommand, key: string, fingerprint: string): Promise<CountOutcome> {
  const prior = await replay(repo, key, fingerprint);
  if (prior.error) return prior.error;
  if (prior.result) return countResult(repo, prior.result.countId as string, 201);
  if (!await repo.activeWarehouse(command.warehouseId)) return fail(422, "inventory_count.warehouse_invalid");
  if (command.scopeLocationId && !await repo.validScopeLocation(command.warehouseId, command.scopeLocationId)) {
    return fail(422, "inventory_count.scope_invalid");
  }
  const countId = crypto.randomUUID();
  try {
    // Idempotency record and count creation form one transaction.
    await repo.commitOpen({ operationId: crypto.randomUUID(), key, fingerprint, countId,
      warehouseId: command.warehouseId, scopeLocationId: command.scopeLocationId, now: new Date().toISOString() });
  } catch {
    const raced = await replay(repo, key, fingerprint);
    if (raced.error) return raced.error;
    if (!raced.result) return fail(409, "inventory_count.conflict");
    return countResult(repo, raced.result.countId as string, 201);
  }
  return countResult(repo, countId, 201);
}

export async function recordInventoryCountLine(repo: CountRepository, countId: string, command: CountLineCommand,
  key: string, fingerprint: string): Promise<CountOutcome> {
  const prior = await replay(repo, key, fingerprint);
  if (prior.error) return prior.error;
  const lineResult = async (data: Record<string, unknown>): Promise<CountOutcome> => {
    const view = await repo.view(data.countId as string);
    const line = view?.lines.find((item) => item.countLineId === data.lineId);
    return line ? { status: 201, body: line } : fail(503, "inventory_count.result_missing");
  };
  if (prior.result) return lineResult(prior.result);
  const count = await repo.count(countId);
  if (!count) return fail(404, "inventory_count.not_found");
  if (count.status !== "open") return fail(409, "inventory_count.closed");
  if (!await repo.inScope(command.locationId, count)) return fail(422, "inventory_count.location_invalid");
  const keyInfo = await repo.stockKey(command.ownerPartyId, command.productId, command.lotId);
  if (!keyInfo) return fail(422, "inventory_count.stock_key_invalid");
  const atoms = parseQuantity(command.countedQuantity, keyInfo.scale);
  if (atoms === null || atoms < 0) return fail(422, "inventory_count.quantity_invalid");
  const baseline = await repo.baseline(command.ownerPartyId, command.productId, command.lotId, command.locationId);
  const lineId = crypto.randomUUID();
  try {
    // The baseline and counted value are submitted in the same transaction as the operation record.
    await repo.commitLine({ operationId: crypto.randomUUID(), key, fingerprint, countId, lineId, command, atoms, baseline });
  } catch {
    const raced = await replay(repo, key, fingerprint);
    if (raced.error) return raced.error;
    return raced.result ? lineResult(raced.result) : fail(409, "inventory_count.conflict");
  }
  return lineResult({ countId, lineId });
}

export async function approveInventoryCount(repo: CountRepository, countId: string, key: string, fingerprint: string): Promise<CountOutcome> {
  const prior = await replay(repo, key, fingerprint);
  if (prior.error) return prior.error;
  if (prior.result) return countResult(repo, countId);
  const count = await repo.count(countId);
  if (!count) return fail(404, "inventory_count.not_found");
  if (count.status !== "open") return fail(409, "inventory_count.closed");
  const lines = await repo.lines(countId);
  if (!lines.length || lines.some((line) => line.counted_quantity_atoms === null)) return fail(422, "inventory_count.incomplete");
  const adjustment = countAdjustmentLines(lines.map((line) => ({
    ownerPartyId: line.owner_party_id, productId: line.product_id, lotId: line.lot_id,
    locationId: line.location_id, baselineQuantityAtoms: line.baseline_quantity_atoms,
    countedQuantityAtoms: line.counted_quantity_atoms!,
  })));
  try {
    // Approval, baseline check, and any resulting red/black posting are one D1 transaction.
    await repo.commitApproval({ operationId: crypto.randomUUID(), key, fingerprint, countId,
      postingId: crypto.randomUUID(), now: new Date().toISOString(), adjustment });
  } catch {
    const raced = await replay(repo, key, fingerprint);
    if (raced.error) return raced.error;
    return raced.result ? countResult(repo, countId) : fail(409, "inventory_count.baseline_conflict");
  }
  return countResult(repo, countId);
}
