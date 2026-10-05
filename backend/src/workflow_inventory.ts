import type { Kysely } from "kysely";
import type { Database } from "./db/client.ts";
import { canonical } from "./application/canonical.ts";
import { confirmWorkflowCount, listWorkflowDetails, listWorkflowLocations,
  type WorkflowAction, type WorkflowOutcome, type WorkflowPage } from "./application/workflow_use_cases.ts";
import { D1WorkflowRepository } from "./infrastructure/workflow_repository.ts";
import { failure, response } from "./stock_api.ts";

const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const idPattern = /^[A-Za-z0-9._:-]{1,128}$/;
function serialize(result: WorkflowOutcome): Response {
  return result.error ? failure(result.status, result.error) : response(result.body, result.status);
}
function validPage(url: URL, requireLocation: boolean): WorkflowPage | Response {
  const pageSizeRaw = url.searchParams.get("pageSize") ?? "50";
  const rawQuery = url.searchParams.get("query") ?? "";
  const query = rawQuery.toLocaleLowerCase();
  const filter = url.searchParams.get("filterId") ?? "all";
  const locationId = url.searchParams.get("step1ItemId");
  if (!/^\d+$/.test(pageSizeRaw) || +pageSizeRaw < 1 || +pageSizeRaw > 100 || rawQuery.length > 200 ||
      !["all", "ready"].includes(filter) || (requireLocation && (!locationId || !idPattern.test(locationId))) ||
      [...url.searchParams.keys()].some((key) => !["pageSize", "query", "filterId", "cursor", "step1ItemId"].includes(key))) {
    return failure(400, "request.invalid");
  }
  let offset = 0;
  const cursor = url.searchParams.get("cursor");
  if (cursor) {
    try {
      const value = JSON.parse(atob(cursor)) as { offset?: unknown; locationId?: unknown; query?: unknown; filter?: unknown };
      if (!Number.isSafeInteger(value.offset) || (value.offset as number) < 0 || value.locationId !== locationId ||
          value.query !== query || value.filter !== filter) return failure(400, "request.invalid_cursor");
      offset = value.offset as number;
    } catch { return failure(400, "request.invalid_cursor"); }
  }
  return { pageSize: +pageSizeRaw, offset, query, filter, locationId };
}

function validAction(value: unknown): value is WorkflowAction {
  if (!value || typeof value !== "object" || Array.isArray(value)) return false;
  const body = value as Record<string, unknown>;
  if (typeof body.clientOperationId !== "string" || !uuid.test(body.clientOperationId) ||
      typeof body.step1ItemId !== "string" || !idPattern.test(body.step1ItemId) ||
      !Array.isArray(body.targets) || body.targets.length < 1 || body.targets.length > 100) return false;
  const targetIds = new Set<string>();
  for (const value of body.targets) {
    if (!value || typeof value !== "object" || Array.isArray(value)) return false;
    const target = value as Record<string, unknown>;
    if (typeof target.itemId !== "string" || !/^stock_[A-Za-z0-9_-]{43}$/.test(target.itemId) || targetIds.has(target.itemId) ||
        typeof target.expectedVersion !== "string" || !/^p\d+$/.test(target.expectedVersion) ||
        !Array.isArray(target.inputs) || target.inputs.length !== 1) return false;
    targetIds.add(target.itemId);
    const input = target.inputs[0];
    if (!input || typeof input !== "object" || Array.isArray(input) ||
        (input as Record<string, unknown>).fieldId !== "quantity" ||
        !Number.isSafeInteger((input as Record<string, unknown>).value) ||
        ((input as Record<string, unknown>).value as number) < 0 ||
        ((input as Record<string, unknown>).value as number) > 999) return false;
  }
  return true;
}


/** Handles the inventory workflow only; other workflows remain with the caller. */
export async function handleInventoryWorkflow(
  request: Request, database: Kysely<Database>, binding: D1Database, canWrite = false,
): Promise<Response | null> {
  const url = new URL(request.url);
  const repo = new D1WorkflowRepository(database, binding);
  if (url.pathname === "/v1/workflows/inventory/step-1/items" && request.method === "GET") {
    const page = validPage(url, false);
    return page instanceof Response ? page : serialize(await listWorkflowLocations(repo, page));
  }
  if (url.pathname === "/v1/workflows/inventory/step-2/items" && request.method === "GET") {
    const page = validPage(url, true);
    return page instanceof Response ? page : serialize(await listWorkflowDetails(repo, page));
  }
  if (url.pathname === "/v1/workflows/inventory/actions/confirm" && request.method === "POST") {
    if (!canWrite) return failure(403, "permission.denied");
    const key = request.headers.get("Idempotency-Key");
    if (!key || !uuid.test(key)) return failure(400, "request.invalid_idempotency_key");
    let raw: unknown;
    try { raw = await request.json(); } catch { return failure(400, "request.invalid_json"); }
    if (!validAction(raw)) return failure(400, "request.invalid");
    if (raw.clientOperationId !== key) return failure(400, "request.operation_id_mismatch");
    return serialize(await confirmWorkflowCount(repo, raw, key,
      canonical({ method: request.method, path: url.pathname, body: raw })));
  }
  return null;
}
