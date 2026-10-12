import type { AuthenticatedTenant } from "./auth.ts";
import { createDatabase } from "./db/client.ts";
import { openApiRoutes } from "./generated/hono_routes.ts";
import { requestBodyValidators } from "./generated/request_validators.ts";
import type { components } from "./generated/openapi.d.ts";
import { updateLogistics } from "./application/logistics_actions.ts";
import type { LogisticsCommand } from "./application/logistics_ports.ts";
import { admitRequest, completeRequestError } from "./infrastructure/request_admission_repository.ts";
import { findLogisticsDetail, findLogisticsWorkOrder, listLogisticsWorkOrders, listLogisticsReservations, listLogisticsCounts, listLogisticsCandidates, listLogisticsStocks, mutateLogistics } from "./infrastructure/logistics_repository.ts";

type Schemas = components["schemas"];
function response(body: unknown, status = 200) { return new Response(JSON.stringify(body), { status, headers: { "Content-Type": "application/json" } }); }
function error(status: number, code: string, retryable = false) { return response({ errorId: crypto.randomUUID(), code, parameters: [], retryable }, status); }
function integer(value: string | null, minimum = 1): number | null {
  if (value === null || !(minimum === 0 ? /^(0|[1-9][0-9]*)$/ : /^[1-9][0-9]*$/).test(value)) return null;
  const number = Number(value); return Number.isSafeInteger(number) && number >= minimum ? number : null;
}

/** Called after the shared authentication, language and idempotency middleware. */
export async function handleLogisticsApi(request: Request, tenant: AuthenticatedTenant): Promise<Response> {
  const url = new URL(request.url);
  const route = openApiRoutes.find((route) => route.tag === "Logistics" && route.method === request.method
    && new RegExp(`^${route.path.replace(/\{[^}]+\}/g, "[^/]+")}$`).test(url.pathname));
  if (!route) return error(404, "route.not_found");
  const database = createDatabase(tenant.database);
  try {
    if (request.method === "GET" && ["/v1/logistics/work-orders", "/v1/stock-reservations", "/v1/inventory-counts"].includes(url.pathname)) {
      const afterId = integer(url.searchParams.get("afterId") ?? "0", 0);
      const limit = integer(url.searchParams.get("limit") ?? "50");
      const balance = url.searchParams.has("stockBalanceId") ? integer(url.searchParams.get("stockBalanceId")) : null;
      const variant = url.searchParams.has("itemVariantId") ? integer(url.searchParams.get("itemVariantId")) : null;
      const voucherType = url.searchParams.get("voucherType");
      if (afterId === null || limit === null || limit > 100 || (url.searchParams.has("stockBalanceId") && balance === null)
        || (url.searchParams.has("itemVariantId") && variant === null) || (voucherType !== null && !["receipt", "shipment", "putaway", "picking"].includes(voucherType))) return error(400, "request.invalid_query");
      if (url.pathname === "/v1/logistics/work-orders") return response(await listLogisticsWorkOrders(database, variant, voucherType, afterId, limit));
      if (url.pathname === "/v1/stock-reservations") return response(await listLogisticsReservations(database, balance, afterId, limit));
      return response(await listLogisticsCounts(database, balance, afterId, limit));
    }
    if (route.operationId === "listLogisticsCandidates" || route.operationId === "listStockBalances") {
      const afterId = integer(url.searchParams.get("afterId") ?? "0", 0);
      const limit = integer(url.searchParams.get("limit") ?? "50");
      const optional = (key: string) => url.searchParams.has(key) ? integer(url.searchParams.get(key)) : null;
      const keys = route.operationId === "listLogisticsCandidates" ? ["partnerOrgId", "officeId", "destinationOfficeId"] : ["itemVariantId", "locationId"];
      if (afterId === null || limit === null || limit > 100 || keys.some((key) => url.searchParams.has(key) && optional(key) === null)) return error(400, "request.invalid_query");
      if (route.operationId === "listLogisticsCandidates") {
        const kind = url.searchParams.get("kind");
        if (!kind || !["receiving", "putaway", "picking", "labeling", "sorting", "container_sorting", "shipping"].includes(kind)) return error(400, "request.invalid_query");
        return response(await listLogisticsCandidates(database, kind, optional("partnerOrgId"), optional("officeId"), optional("destinationOfficeId"), afterId, limit));
      }
      const ownerOrgId = integer(url.searchParams.get("ownerOrgId"));
      if (ownerOrgId === null) return error(400, "request.invalid_query");
      return response(await listLogisticsStocks(database, ownerOrgId, optional("itemVariantId"), optional("locationId"), afterId, limit));
    }
    const idMatch = /\/(work-orders|stock-reservations|inventory-counts)\/([^/]+)/.exec(url.pathname);
    const id = idMatch ? integer(idMatch[2]!) : null;
    if (idMatch && id === null) return error(400, "request.invalid_id");
    if (route.operationId === "getWorkOrder") {
      const order = await findLogisticsWorkOrder(database, id!);
      return order ? response(order) : error(404, "logistics.work_order_not_found");
    }
    let command: LogisticsCommand | { kind: "plan_input"; voucherDetailId: number; sortingMethod?: "labeling_and_sorting" | "container_sorting"; upstreamWorkOrderId?: number };
    if (route.operationId === "releaseStockReservation") {
      const expectedVersion = integer(url.searchParams.get("expectedVersion"));
      if (expectedVersion === null || expectedVersion >= Number.MAX_SAFE_INTEGER) return error(400, "request.invalid_query");
      command = { kind: "release_reservation", reservationId: id!, expectedVersion };
    } else {
      let body: unknown;
      try { body = await request.json(); } catch { return error(400, "request.invalid_body"); }
      const validate = (requestBodyValidators as Record<string, ((input: unknown) => boolean) | undefined>)[route.operationId];
      if (!validate?.(body)) return error(400, "request.invalid_body");
      switch (route.operationId) {
        case "createWorkOrder": {
          const input = body as Schemas["CreateWorkOrderRequest"];
          command = { kind: "plan_input", voucherDetailId: input.voucherDetailId, sortingMethod: input.sortingMethod ?? undefined,
            upstreamWorkOrderId: (input as { upstreamWorkOrderId?: number | null }).upstreamWorkOrderId ?? undefined }; break;
        }
        case "recordWorkResult": {
          const input = body as Schemas["RecordWorkResultRequest"];
          command = { kind: "execute", workOrderId: id!, input: { ...input, sourceLocationId: input.sourceLocationId ?? undefined,
            destinationLocationId: input.destinationLocationId ?? undefined, deliveryToOfficeId: input.deliveryToOfficeId ?? undefined,
            containerCode: input.containerCode ?? undefined, reservationId: input.reservationId ?? undefined } }; break;
        }
        case "createStockReservation": command = { kind: "reserve", ...body as Schemas["CreateStockReservationRequest"] }; break;
        case "updateStockReservation": command = { kind: "change_reservation", reservationId: id!, ...body as Schemas["UpdateStockReservationRequest"] }; break;
        case "createInventoryCount": command = { kind: "start_count", ...body as Schemas["CreateInventoryCountRequest"] }; break;
        case "recordInventoryCount": command = { kind: "record_count", inventoryCountId: id!, ...body as Schemas["RecordInventoryCountRequest"] }; break;
        case "approveInventoryCount": command = { kind: "approve_count", inventoryCountId: id!, ...body as Schemas["ApproveInventoryCountRequest"] }; break;
        default: return error(404, "route.not_found");
      }
    }
    if ("expectedVersion" in command && command.expectedVersion >= Number.MAX_SAFE_INTEGER) return error(400, "request.invalid_body");
    const result = await updateLogistics({
      admit: (key, fingerprint, expiresAt) => admitRequest(database, key, fingerprint, expiresAt),
      fail: (claim, status, code) => completeRequestError(database, claim, status, code),
      findDetail: (detailId) => findLogisticsDetail(database, detailId),
      mutate: (claim, mutation) => mutateLogistics(database, tenant.database, claim, mutation),
    }, tenant.subject, request.headers.get("Idempotency-Key")!, request.method, url.pathname, command);
    return result.status >= 200 && result.status < 300 ? response(result.body, result.status) : error(result.status, (result.body as { code: string }).code, result.retryable);
  } finally { await database.destroy(); }
}
