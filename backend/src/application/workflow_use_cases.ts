import { formatQuantity } from "../domain/inventory_format.ts";
import { canonical } from "./canonical.ts";

export type StockKeyRow = {
  owner_party_id: string; product_id: string; lot_id: string | null;
  quantity_atoms: number; posting_sequence: number; product_name: string;
  product_code: string; unit_label: string; quantity_scale: number;
  owner_name: string; lot_code: string | null;
};
type Location = {
  id: string; name: string; code: string; kind: string; active: number;
  warehouse_id: string; warehouse_name: string;
};
export type WorkflowPage = { pageSize: number; offset: number; query: string; filter: string; locationId: string | null };
export type WorkflowAction = {
  clientOperationId: string; step1ItemId: string;
  targets: Array<{ itemId: string; expectedVersion: string; inputs: Array<{ fieldId: string; value: number }> }>;
};
export type WorkflowOutcome = { status: number; body?: unknown; error?: string };
const fail = (status: number, error: string): WorkflowOutcome => ({ status, error });
export interface WorkflowRepository {
  location(id: string): Promise<Location | undefined>;
  activeLocations(): Promise<Array<Pick<Location, "id" | "name" | "code" | "active" | "warehouse_name">>>;
  stockKeys(locationId: string): Promise<StockKeyRow[]>;
  operation(key: string): Promise<{ request_fingerprint: string; result_json: string } | undefined>;
  commitConfirmation(data: {
    operationId: string; key: string; fingerprint: string; result: Record<string, unknown>;
    countId: string; postingId: string; warehouseId: string; locationId: string; now: string;
    chosen: Array<{ lineId: string; row: StockKeyRow; countedAtoms: number }>;
  }): Promise<void>;
}

function newId(): string {
  const bytes = crypto.getRandomValues(new Uint8Array(16));
  let ms = Date.now();
  for (let index = 5; index >= 0; index--) { bytes[index] = ms & 255; ms = Math.floor(ms / 256); }
  bytes[6] = (bytes[6]! & 15) | 0x70;
  bytes[8] = (bytes[8]! & 63) | 0x80;
  const hex = [...bytes].map((byte) => byte.toString(16).padStart(2, "0")).join("");
  return `${hex.slice(0, 8)}-${hex.slice(8, 12)}-${hex.slice(12, 16)}-${hex.slice(16, 20)}-${hex.slice(20)}`;
}
async function keyId(locationId: string, row: Pick<StockKeyRow, "owner_party_id" | "product_id" | "lot_id">): Promise<string> {
  const bytes = new TextEncoder().encode(canonical([locationId, row.owner_party_id, row.product_id, row.lot_id]));
  const digest = new Uint8Array(await crypto.subtle.digest("SHA-256", bytes));
  return `stock_${btoa(String.fromCharCode(...digest)).replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/, "")}`;
}

export async function listWorkflowLocations(repo: WorkflowRepository, page: WorkflowPage): Promise<WorkflowOutcome> {
  const rows = await repo.activeLocations();
  const filtered = rows.filter((row) => !page.query || `${row.code} ${row.name} ${row.warehouse_name}`.toLocaleLowerCase().includes(page.query));
  const selected = filtered.slice(page.offset, page.offset + page.pageSize);
  const hasMore = filtered.length > page.offset + page.pageSize;
  return { status: 200, body: {
    items: selected.map((row) => ({
      itemId: row.id, version: "v1", title: row.name, subtitle: row.warehouse_name,
      status: "ready", displayValues: [{ fieldId: "location_code", label: { ja: "ロケーション", en: "Location" }, value: row.code }],
    })),
    hasMore, nextCursor: hasMore ? btoa(JSON.stringify({ offset: page.offset + page.pageSize,
      locationId: null, query: page.query, filter: page.filter })) : null,
  } };
}

export async function listWorkflowDetails(repo: WorkflowRepository, page: WorkflowPage): Promise<WorkflowOutcome> {
  const selectedLocation = await repo.location(page.locationId!);
  if (!selectedLocation || selectedLocation.active !== 1 || selectedLocation.kind !== "stock") return fail(404, "item.not_found");
  const all = await repo.stockKeys(selectedLocation.id);
  const filtered = all.filter((row) => !page.query || `${row.product_name} ${row.product_code} ${row.owner_name} ${row.lot_code ?? ""}`.toLocaleLowerCase().includes(page.query));
  const selected = filtered.slice(page.offset, page.offset + page.pageSize);
  const hasMore = filtered.length > page.offset + page.pageSize;
  const items = await Promise.all(selected.map(async (row) => ({
    itemId: await keyId(selectedLocation.id, row), version: `p${row.posting_sequence}`,
    title: row.product_name, subtitle: `${row.owner_name}${row.lot_code ? ` / ${row.lot_code}` : ""}`,
    status: "unconfirmed", availableActionIds: ["confirm"],
    displayValues: [
      { fieldId: "product_code", label: { ja: "商品コード", en: "Product code" }, value: row.product_code },
      { fieldId: "book_quantity", label: { ja: "帳簿数量", en: "Book quantity" }, value: formatQuantity(row.quantity_atoms, row.quantity_scale) },
      { fieldId: "unit", label: { ja: "単位", en: "Unit" }, value: row.unit_label },
    ],
  })));
  return { status: 200, body: {
    step1Item: { itemId: selectedLocation.id, version: "v1", title: selectedLocation.name },
    items, hasMore, nextCursor: hasMore ? btoa(JSON.stringify({ offset: page.offset + page.pageSize,
      locationId: page.locationId, query: page.query, filter: page.filter })) : null,
  } };
}

export async function confirmWorkflowCount(repo: WorkflowRepository, body: WorkflowAction, key: string, fingerprint: string): Promise<WorkflowOutcome> {
  const previous = await repo.operation(key);
  if (previous) return previous.request_fingerprint === fingerprint
    ? { status: 200, body: JSON.parse(previous.result_json) } : fail(409, "idempotency.conflict");
  const selectedLocation = await repo.location(body.step1ItemId);
  if (!selectedLocation || selectedLocation.active !== 1 || selectedLocation.kind !== "stock") return fail(404, "item.not_found");
  const keys = await repo.stockKeys(body.step1ItemId);
  const byId = new Map(await Promise.all(keys.map(async (row) => [await keyId(body.step1ItemId, row), row] as const)));
  const chosen: Array<{ itemId: string; lineId: string; row: StockKeyRow; countedAtoms: number }> = [];
  for (const target of body.targets) {
    const row = byId.get(target.itemId);
    if (!row) return fail(404, "item.not_found");
    if (target.expectedVersion !== `p${row.posting_sequence}`) return fail(409, "inventory_count.baseline_conflict");
    const countedAtoms = target.inputs[0]!.value * 10 ** row.quantity_scale;
    if (!Number.isSafeInteger(countedAtoms)) return fail(422, "inventory_count.quantity_invalid");
    chosen.push({ itemId: target.itemId, lineId: newId(), row, countedAtoms });
  }
  const operationId = newId();
  const countId = newId();
  const postingId = newId();
  const now = new Date().toISOString();
  const result = {
    operationId, clientOperationId: key, state: "completed", completedAt: now,
    itemResults: chosen.map(({ itemId }) => ({ itemId, state: "completed" })),
  };
  try {
    // Count, approval, optional posting, and replay result are one atomic DB operation.
    await repo.commitConfirmation({ operationId, key, fingerprint, result, countId, postingId,
      warehouseId: selectedLocation.warehouse_id, locationId: selectedLocation.id, now, chosen });
  } catch {
    const raced = await repo.operation(key);
    if (raced) return raced.request_fingerprint === fingerprint
      ? { status: 200, body: JSON.parse(raced.result_json) } : fail(409, "idempotency.conflict");
    return fail(409, "inventory_count.baseline_conflict");
  }
  return { status: 200, body: result };
}
