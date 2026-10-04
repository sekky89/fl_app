import type { Kysely } from "kysely";
import type { Database } from "./db/client.ts";
import { canonical } from "./application/canonical.ts";
import {
  approveInventoryCount, getInventoryCount, openInventoryCount, recordInventoryCountLine,
  type CountCommand, type CountLineCommand, type CountOutcome,
} from "./application/count_use_cases.ts";
import { D1CountRepository } from "./infrastructure/count_repository.ts";
import { failure, response } from "./stock_api.ts";

const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const id = /^[A-Za-z0-9._:-]{1,128}$/;
function serialize(outcome: CountOutcome): Response {
  return outcome.error ? failure(outcome.status, outcome.error) : response(outcome.body, outcome.status);
}
async function bodyOf(request: Request): Promise<unknown> {
  try { return await request.json(); } catch { return null; }
}
function hasFields(value: unknown, fields: readonly string[]): value is Record<string, unknown> {
  return value !== null && typeof value === "object" && !Array.isArray(value) &&
    fields.every((field) => field in value);
}

function validOpen(value: unknown): value is CountCommand {
  return hasFields(value, ["clientOperationId", "warehouseId", "scopeLocationId"]) &&
    typeof value.clientOperationId === "string" && uuid.test(value.clientOperationId) &&
    typeof value.warehouseId === "string" && id.test(value.warehouseId) &&
    (value.scopeLocationId === null || (typeof value.scopeLocationId === "string" && id.test(value.scopeLocationId)));
}

function validLine(value: unknown): value is CountLineCommand {
  return hasFields(value, ["clientOperationId", "ownerPartyId", "productId", "lotId", "locationId", "countedQuantity"]) &&
    typeof value.clientOperationId === "string" && uuid.test(value.clientOperationId) &&
    typeof value.ownerPartyId === "string" && id.test(value.ownerPartyId) &&
    typeof value.productId === "string" && id.test(value.productId) &&
    (value.lotId === null || (typeof value.lotId === "string" && id.test(value.lotId))) &&
    typeof value.locationId === "string" && id.test(value.locationId) &&
    typeof value.countedQuantity === "string" && /^(?:0|[1-9][0-9]*)(?:\.[0-9]+)?$/.test(value.countedQuantity);
}

function keyOf(request: Request, clientOperationId: string): string | null {
  const key = request.headers.get("Idempotency-Key");
  return key && uuid.test(key) && key === clientOperationId ? key : null;
}


/** Handles count session and approval routes; returns null for other paths. */
export async function handleCountApi(
  request: Request, database: Kysely<Database>, binding: D1Database,
  canCount = false, canApprove = false,
): Promise<Response | null> {
  const pathname = new URL(request.url).pathname;
  const repo = new D1CountRepository(database, binding);
  if (request.method === "POST" && pathname === "/v1/inventory-counts") {
    if (!canCount) return failure(403, "permission.denied");
    const raw = await bodyOf(request);
    if (!validOpen(raw)) return failure(400, "request.invalid");
    const key = keyOf(request, raw.clientOperationId);
    if (!key) return failure(400, "request.invalid_idempotency_key");
    return serialize(await openInventoryCount(repo, raw, key, canonical({ method: request.method, path: pathname, body: raw })));
  }
  const match = /^\/v1\/inventory-counts\/([^/]+)(?:\/(lines|approve))?$/.exec(pathname);
  if (!match) return null;
  const countId = match[1]!;
  if (!id.test(countId)) return failure(400, "request.invalid_count_id");
  if (request.method === "GET" && !match[2]) return serialize(await getInventoryCount(repo, countId));
  if (request.method === "POST" && match[2] === "lines") {
    if (!canCount) return failure(403, "permission.denied");
    const raw = await bodyOf(request);
    if (!validLine(raw)) return failure(400, "request.invalid");
    const key = keyOf(request, raw.clientOperationId);
    if (!key) return failure(400, "request.invalid_idempotency_key");
    return serialize(await recordInventoryCountLine(repo, countId, raw, key, canonical({ method: request.method, path: pathname, body: raw })));
  }
  if (request.method === "POST" && match[2] === "approve") {
    if (!canApprove) return failure(403, "permission.denied");
    const raw = await bodyOf(request);
    if (!hasFields(raw, ["clientOperationId"]) || typeof raw.clientOperationId !== "string" || !uuid.test(raw.clientOperationId)) {
      return failure(400, "request.invalid");
    }
    const key = keyOf(request, raw.clientOperationId);
    if (!key) return failure(400, "request.invalid_idempotency_key");
    return serialize(await approveInventoryCount(repo, countId, key, canonical({ method: request.method, path: pathname, body: raw })));
  }
  return failure(405, "request.method_not_allowed");
}
