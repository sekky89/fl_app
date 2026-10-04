import type { Kysely } from "kysely";
import type { Database } from "./db/client.ts";
import type { StockPostingKind } from "./domain/stock_posting.ts";
import { createStockPosting, getStockBalances, getStockPosting, type CreatePosting, type UseCaseResult } from "./application/stock_use_cases.ts";
import { D1StockRepository } from "./infrastructure/stock_repository.ts";
import { canonical } from "./application/canonical.ts";

export { canonical } from "./application/canonical.ts";
export { formatQuantity, parseQuantity } from "./domain/inventory_format.ts";
const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const id = /^[A-Za-z0-9._:-]{1,128}$/;
const decimal = /^(-?)(0|[1-9][0-9]*)(?:\.([0-9]+))?$/;
const kinds = new Set<StockPostingKind>([
  "opening", "receipt", "shipment", "transfer", "package_conversion", "ownership_transfer", "adjustment", "reversal",
]);

export function response(body: unknown, status = 200): Response {
  return new Response(JSON.stringify(body), { status, headers: { "Content-Type": "application/json" } });
}
export function failure(status: number, code: string): Response {
  return response({ errorId: crypto.randomUUID(), code, parameters: [], retryable: status >= 500 }, status);
}
function serialize(result: UseCaseResult): Response {
  return result.error ? failure(result.status, result.error) : response(result.body, result.status);
}

function isCreatePosting(value: unknown): value is CreatePosting {
  if (value === null || typeof value !== "object") return false;
  const body = value as Record<string, unknown>;
  if (typeof body.clientOperationId !== "string" || !uuid.test(body.clientOperationId) ||
      typeof body.postingType !== "string" || !kinds.has(body.postingType as StockPostingKind) ||
      !Array.isArray(body.lines) || body.lines.length < 2 || body.lines.length > 100) return false;
  for (const key of ["sourceWorkResultId", "sourceCountId", "reversesPostingId"]) {
    if (body[key] !== undefined && body[key] !== null && (typeof body[key] !== "string" || !id.test(body[key] as string))) return false;
  }
  return body.lines.every((candidate) => {
    if (candidate === null || typeof candidate !== "object") return false;
    const line = candidate as Record<string, unknown>;
    return Number.isSafeInteger(line.lineNo) && (line.lineNo as number) > 0 &&
      ["location", "external", "adjustment"].includes(String(line.accountKind)) &&
      typeof line.ownerPartyId === "string" && id.test(line.ownerPartyId) &&
      typeof line.productId === "string" && id.test(line.productId) &&
      (line.lotId === null || (typeof line.lotId === "string" && id.test(line.lotId))) &&
      (line.locationId === null || (typeof line.locationId === "string" && id.test(line.locationId))) &&
      typeof line.quantityDelta === "string" && decimal.test(line.quantityDelta);
  });
}


async function createPosting(request: Request, database: Kysely<Database>, binding: D1Database, canWrite: boolean): Promise<Response> {
  if (!canWrite) return failure(403, "permission.denied");
  const key = request.headers.get("Idempotency-Key");
  if (!key || !uuid.test(key)) return failure(400, "request.invalid_idempotency_key");
  let raw: unknown;
  try { raw = await request.json(); } catch { return failure(400, "request.invalid_json"); }
  if (!isCreatePosting(raw)) return failure(400, "request.invalid");
  if (key !== raw.clientOperationId) return failure(400, "request.operation_id_mismatch");
  return serialize(await createStockPosting(new D1StockRepository(database, binding), raw, key,
    canonical({ method: request.method, path: new URL(request.url).pathname, body: raw })));
}

async function listBalances(request: Request, repo: D1StockRepository): Promise<Response> {
  const url = new URL(request.url);
  const warehouseId = url.searchParams.get("warehouseId");
  const ownerPartyId = url.searchParams.get("ownerPartyId");
  const productId = url.searchParams.get("productId");
  const pageSizeText = url.searchParams.get("pageSize") ?? "50";
  if (!warehouseId || !id.test(warehouseId) || (ownerPartyId && !id.test(ownerPartyId)) ||
      (productId && !id.test(productId)) || !/^\d+$/.test(pageSizeText) ||
      Number(pageSizeText) < 1 || Number(pageSizeText) > 100) return failure(400, "request.invalid");
  let asOf: number | null = null;
  let offset = 0;
  const cursor = url.searchParams.get("cursor");
  if (cursor) {
    try {
      const decoded = JSON.parse(atob(cursor)) as { sequence?: unknown; offset?: unknown; warehouseId?: unknown; ownerPartyId?: unknown; productId?: unknown };
      if (!Number.isSafeInteger(decoded.sequence) || !Number.isSafeInteger(decoded.offset) ||
          (decoded.sequence as number) < 0 || (decoded.offset as number) < 0 ||
          decoded.warehouseId !== warehouseId || decoded.ownerPartyId !== ownerPartyId || decoded.productId !== productId) {
        return failure(400, "request.invalid_cursor");
      }
      asOf = decoded.sequence as number;
      offset = decoded.offset as number;
    } catch { return failure(400, "request.invalid_cursor"); }
  }
  return serialize(await getStockBalances(repo, { warehouseId, ownerPartyId, productId,
    pageSize: Number(pageSizeText), asOf, offset }));
}

/** Handles the typed stock routes; returns null for routes owned elsewhere. */
export async function handleStockApi(
  request: Request, database: Kysely<Database>, binding: D1Database, canWrite = false,
): Promise<Response | null> {
  const url = new URL(request.url);
  const repo = new D1StockRepository(database, binding);
  if (request.method === "POST" && url.pathname === "/v1/stock-postings") {
    return createPosting(request, database, binding, canWrite);
  }
  if (request.method === "GET" && url.pathname === "/v1/stock-balances") {
    return listBalances(request, repo);
  }
  const postingMatch = /^\/v1\/stock-postings\/([^/]+)$/.exec(url.pathname);
  if (request.method === "GET" && postingMatch) {
    if (!id.test(postingMatch[1]!)) return failure(400, "request.invalid_posting_id");
    return serialize(await getStockPosting(repo, postingMatch[1]!));
  }
  return null;
}
