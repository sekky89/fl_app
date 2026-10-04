import type { Kysely } from "kysely";
import type { Database } from "./db/client.ts";
import { DocumentWorkUseCases, type Command, type Outcome } from "./application/document_work_usecases.ts";
import { DocumentWorkRepository } from "./infrastructure/document_work_repository.ts";
import type { Json } from "./application/document_work_usecases.ts";
import { canonical, failure, response } from "./stock_api.ts";

const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const id = /^[A-Za-z0-9._:-]{1,128}$/;
function object(value: unknown): value is Json { return !!value && typeof value === "object" && !Array.isArray(value); }
function has(value: Json, fields: string[]): boolean { return fields.every((field) => field in value); }
function only(value: Json, fields: string[]): boolean {
  return Object.keys(value).every((field) => field === "clientOperationId" || fields.includes(field));
}
function identifier(value: unknown): value is string { return typeof value === "string" && id.test(value); }
function nullableId(value: unknown): value is string | null { return value === null || identifier(value); }
function lineNo(value: unknown): value is number { return Number.isSafeInteger(value) && (value as number) > 0; }
function quantity(value: unknown): value is string {
  return typeof value === "string" && /^(?:0*[1-9][0-9]*(?:\.[0-9]+)?|0*\.[0-9]*[1-9][0-9]*)$/.test(value);
}
function render(outcome: Outcome): Response {
  return "error" in outcome ? failure(outcome.status, outcome.error) : response(outcome.body, outcome.status);
}
async function command(request: Request, useCases: DocumentWorkUseCases, status: number): Promise<{ body: Json; command: Command } | Response> {
  let raw: unknown;
  try { raw = await request.json(); } catch { return failure(400, "request.invalid_json"); }
  if (!object(raw) || !uuid.test(String(raw.clientOperationId))) return failure(400, "request.invalid");
  const key = request.headers.get("Idempotency-Key");
  if (!key || !uuid.test(key) || key !== raw.clientOperationId) return failure(400, "request.invalid_idempotency_key");
  const prepared = { body: raw, command: { key, fingerprint: canonical({ method: request.method,
    path: new URL(request.url).pathname, body: raw }) } };
  const replay = await useCases.replay(prepared.command, status);
  return replay ? render(replay) : prepared;
}
function page(url: URL): { size: number; cursor: string } | Response {
  const rawSize = url.searchParams.get("pageSize") ?? "50";
  const cursor = url.searchParams.get("cursor") ?? "";
  if (!/^\d+$/.test(rawSize) || +rawSize < 1 || +rawSize > 100 || (cursor && !identifier(cursor)) ||
      [...url.searchParams.keys()].some((key) => key !== "pageSize" && key !== "cursor")) return failure(400, "request.invalid");
  return { size: +rawSize, cursor };
}

/** HTTP routing, authorization, and request validation; use cases own business changes. */
export async function handleDocumentWorkApi(request: Request, database: Kysely<Database>, binding: D1Database,
  permissions: readonly string[] = []): Promise<Response | null> {
  const url = new URL(request.url);
  const path = url.pathname;
  const useCases = new DocumentWorkUseCases(new DocumentWorkRepository(database, binding));
  const canDocument = permissions.includes("document:write");
  const canWork = permissions.includes("work:write");
  const canConfirm = permissions.includes("work:confirm");

  if (path === "/v1/business-documents" || path === "/v1/warehouse-works") {
    const document = path === "/v1/business-documents";
    if (request.method === "GET") {
      const options = page(url);
      return options instanceof Response ? options : render(await useCases.list(document ? "documents" : "works", options.cursor, options.size));
    }
    if (request.method === "POST") {
      if (!(document ? canDocument : canWork)) return failure(403, "permission.denied");
      const input = await command(request, useCases, 201);
      if (input instanceof Response) return input;
      if (document) {
        const { body } = input;
        if (!has(body, ["type", "issuerSiteId", "counterpartySiteId"]) ||
            !only(body, ["type", "issuerSiteId", "counterpartySiteId"]) ||
            (body.type !== "receipt" && body.type !== "shipment") ||
            !nullableId(body.issuerSiteId) || !nullableId(body.counterpartySiteId)) return failure(400, "request.invalid");
        return render(await useCases.createDocument(input.command, { type: body.type,
          issuerSiteId: body.issuerSiteId, counterpartySiteId: body.counterpartySiteId }));
      }
      if (!has(input.body, ["type"]) || !only(input.body, ["type"]) ||
          (input.body.type !== "receipt" && input.body.type !== "shipment" && input.body.type !== "transfer"))
        return failure(400, "request.invalid");
      return render(await useCases.createWork(input.command, { type: input.body.type }));
    }
    return failure(405, "request.method_not_allowed");
  }

  const docMatch = /^\/v1\/business-documents\/([^/]+)(?:\/(lines|issue))?$/.exec(path);
  if (docMatch) {
    const documentId = docMatch[1]!;
    if (!identifier(documentId)) return failure(400, "request.invalid_document_id");
    if (request.method === "GET" && !docMatch[2]) return render(await useCases.getDocument(documentId));
    if (request.method !== "POST" || !docMatch[2]) return failure(405, "request.method_not_allowed");
    if (!canDocument) return failure(403, "permission.denied");
    const input = await command(request, useCases, docMatch[2] === "issue" ? 200 : 201);
    if (input instanceof Response) return input;
    if (docMatch[2] === "issue") {
      if (!only(input.body, [])) return failure(400, "request.invalid");
      return render(await useCases.issueDocument(input.command, documentId));
    }
    const { body } = input;
    if (!has(body, ["lineNo", "ownerPartyId", "productId", "quantity"]) ||
        !only(body, ["lineNo", "ownerPartyId", "productId", "quantity"]) || !lineNo(body.lineNo) ||
        !identifier(body.ownerPartyId) || !identifier(body.productId) || !quantity(body.quantity))
      return failure(400, "request.invalid");
    return render(await useCases.addDocumentLine(input.command, documentId, { lineNo: body.lineNo,
      ownerPartyId: body.ownerPartyId, productId: body.productId, quantity: body.quantity }));
  }

  const workMatch = /^\/v1\/warehouse-works\/([^/]+)(?:\/(release|lines(?:\/[^/]+(?:\/allocations|\/confirm)?)?))?$/.exec(path);
  if (workMatch) {
    const workId = workMatch[1]!;
    if (!identifier(workId)) return failure(400, "request.invalid_work_id");
    const suffix = workMatch[2];
    if (request.method === "GET" && !suffix) return render(await useCases.getWork(workId));
    if (request.method !== "POST") return failure(405, "request.method_not_allowed");
    const action = /^lines\/([^/]+)\/(allocations|confirm)$/.exec(suffix ?? "");
    if (!action && suffix !== "lines" && suffix !== "release") return failure(405, "request.method_not_allowed");
    if (action && !identifier(action[1])) return failure(400, "request.invalid_work_line_id");
    if (!(action?.[2] === "confirm" ? canConfirm : canWork)) return failure(403, "permission.denied");
    const input = await command(request, useCases, suffix === "release" ? 200 : 201);
    if (input instanceof Response) return input;
    const { body } = input;
    if (suffix === "release") {
      if (!only(body, [])) return failure(400, "request.invalid");
      return render(await useCases.releaseWork(input.command, workId));
    }
    if (suffix === "lines") {
      if (!has(body, ["lineNo", "ownerPartyId", "productId", "lotId", "sourceLocationId", "destinationLocationId", "plannedQuantity"]) ||
          !only(body, ["lineNo", "ownerPartyId", "productId", "lotId", "sourceLocationId", "destinationLocationId", "plannedQuantity"]) ||
          !lineNo(body.lineNo) || !identifier(body.ownerPartyId) || !identifier(body.productId) || !nullableId(body.lotId) ||
          !nullableId(body.sourceLocationId) || !nullableId(body.destinationLocationId) || !quantity(body.plannedQuantity))
        return failure(400, "request.invalid");
      return render(await useCases.addWorkLine(input.command, workId, { lineNo: body.lineNo,
        ownerPartyId: body.ownerPartyId, productId: body.productId, lotId: body.lotId,
        sourceLocationId: body.sourceLocationId, destinationLocationId: body.destinationLocationId,
        plannedQuantity: body.plannedQuantity }));
    }
    if (action![2] === "allocations") {
      if (!has(body, ["documentLineId", "allocatedQuantity"]) || !only(body, ["documentLineId", "allocatedQuantity"]) ||
          !identifier(body.documentLineId) || !quantity(body.allocatedQuantity)) return failure(400, "request.invalid");
      return render(await useCases.allocateWorkLine(input.command, workId, action![1]!,
        { documentLineId: body.documentLineId, allocatedQuantity: body.allocatedQuantity }));
    }
    if (!has(body, ["quantity"]) || !only(body, ["quantity"]) || !quantity(body.quantity)) return failure(400, "request.invalid");
    return render(await useCases.confirmWorkLine(input.command, workId, action![1]!, { quantity: body.quantity }));
  }
  return null;
}
