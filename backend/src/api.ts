import { Hono } from "hono";
import type { Kysely } from "kysely";
import type { components } from "./generated/openapi.d.ts";
import { openApiRoutes } from "./generated/hono_routes.ts";
import { requestBodyValidators } from "./generated/request_validators.ts";
import type { Database } from "./db/client.ts";
import { createDatabase } from "./db/client.ts";
import type { AuthenticatedTenant } from "./auth.ts";
import { handleMasterApi } from "./master_api.ts";
import { handleStockApi } from "./stock_api.ts";
import { handleCountApi } from "./count_api.ts";
import { handleInventoryWorkflow } from "./workflow_inventory.ts";
import { handleDocumentWorkApi } from "./document_work_api.ts";
import { expiredOperation, idempotencyKeyError } from "./application/idempotency_window.ts";

type Schemas = components["schemas"];
type SessionConfiguration = Schemas["SessionConfiguration"];
type ActionExecutionResult = Schemas["ActionExecutionResult"];
type OperationStatus = Schemas["OperationStatus"];

const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

function json(body: unknown, status = 200, headers: HeadersInit = {}): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "Content-Type": "application/json", ...headers },
  });
}

function error(status: number, code: string, retryable = false): Response {
  const body: Schemas["ErrorResponse"] = {
    errorId: crypto.randomUUID(), code, parameters: [], retryable,
  };
  return json(body, status);
}

function sessionConfiguration(subject: string): SessionConfiguration {
  return {
    schemaVersion: 1,
    configurationVersion: "worker-poc-1",
    generatedAt: new Date().toISOString(),
    currentUser: { userId: subject, displayName: subject },
    workflows: [{
      workflowId: "inventory",
      menuOrder: 0,
      menuLabel: { ja: "記録", en: "Records" },
      iconKey: "inventory",
      rootRouteId: "inventory.step1",
      step1: {
        stepId: "step1", screenId: "workflow.step1.list", routeId: "inventory.step1",
        title: { ja: "対象を選択", en: "Select record" }, filterIds: ["all", "ready"],
      },
      step2: {
        stepId: "step2", screenId: "workflow.step2.list", routeId: "inventory.step2",
        title: { ja: "明細を確認", en: "Review details" }, filterIds: ["all", "ready"],
      },
      actions: [{
        actionId: "confirm", label: { ja: "確定", en: "Confirm" }, target: "selected_items",
        requiresConfirmation: true,
        inputFields: [{
          fieldId: "quantity", label: { ja: "数量", en: "Quantity" }, valueType: "integer",
          required: true, minimum: 0, maximum: 999,
        }],
      }],
    }],
    routes: [
      {
        routeId: "inventory.step1", screenId: "workflow.step1.list",
        path: "/workflows/:workflowId/step-1", presentation: "page", scope: "business_flow",
      },
      {
        routeId: "inventory.step2", screenId: "workflow.step2.list",
        path: "/workflows/:workflowId/step-2/:step1ItemId", parentRouteId: "inventory.step1",
        presentation: "page", scope: "page",
      },
    ],
  };
}


type ApiBindings = { tenant: AuthenticatedTenant };
type ApiVariables = { database: Kysely<Database> };
type ApiOwner = "master" | "stock" | "count" | "documentWork" | "inventoryWorkflow";
const api = new Hono<{ Bindings: ApiBindings; Variables: ApiVariables }>();
api.use("*", async (context, next) => {
  if (context.req.header("Accept-Language") !== "ja" && context.req.header("Accept-Language") !== "en") {
    return error(400, "request.invalid_language");
  }
  if (context.req.method === "POST" || context.req.method === "PATCH") {
    const keyError = idempotencyKeyError(context.req.header("Idempotency-Key") ?? null);
    if (keyError) return error(keyError === "request.expired_idempotency_key" ? 410 : 400, keyError);
  }
  const database = createDatabase(context.env.tenant.database);
  context.set("database", database);
  try { await next(); }
  finally { await database.destroy(); }
});

async function delegate(owner: ApiOwner, request: Request, database: Kysely<Database>, tenant: AuthenticatedTenant): Promise<Response | null> {
  switch (owner) {
    case "master":
      return handleMasterApi(request, database, tenant.database, tenant.permissions?.includes("master:write") ?? false);
    case "stock":
      return handleStockApi(request, database, tenant.database, tenant.permissions?.includes("stock:write") ?? false);
    case "count":
      return handleCountApi(request, database, tenant.database,
        tenant.permissions?.includes("count:write") ?? false,
        tenant.permissions?.includes("count:approve") ?? false);
    case "documentWork":
      return handleDocumentWorkApi(request, database, tenant.database, tenant.permissions);
    case "inventoryWorkflow":
      return handleInventoryWorkflow(request, database, tenant.database,
        (tenant.permissions?.includes("count:write") ?? false) &&
        (tenant.permissions?.includes("count:approve") ?? false));
  }
}

type DelegatedTag = Exclude<(typeof openApiRoutes)[number]["tag"], "Session" | "Operations">;
const owners: Record<DelegatedTag, ApiOwner> = {
  Workflows: "inventoryWorkflow", Masters: "master", Inventory: "stock",
  BusinessDocuments: "documentWork", WarehouseWorks: "documentWork",
};
const knownPaths = new Set<string>();
for (const route of openApiRoutes) {
  const honoPath = route.path.replace(/\{([^}]+)\}/g, ":$1");
  knownPaths.add(honoPath);
  const validateBody = (requestBodyValidators as Record<string, ((body: unknown) => boolean) | undefined>)[route.operationId];
  if ((route.method === "POST" || route.method === "PATCH") && !validateBody) {
    throw new Error(`OpenAPI request validator missing: ${route.operationId}`);
  }
  api.on(route.method, honoPath, async (context) => {
    if (validateBody) {
      let body: unknown;
      try { body = await context.req.raw.clone().json(); }
      catch { return error(400, "request.invalid_json"); }
      if (!validateBody(body)) return error(400, "request.invalid");
    }
    if (route.tag === "Session") {
      return json(sessionConfiguration(context.env.tenant.subject), 200, { ETag: '"worker-poc-1"' });
    }
    if (route.tag === "Operations") {
      const operationId = context.req.param("operationId");
      if (!operationId || !uuid.test(operationId)) return error(400, "request.invalid_operation_id");
      const row = await context.get("database").selectFrom("operation_records").selectAll()
        .where("operation_id", "=", operationId).executeTakeFirst();
      if (!row || expiredOperation(row.idempotency_key, row.created_at)) return error(404, "operation.not_found");
      const result = JSON.parse(row.result_json) as ActionExecutionResult;
      if (result.clientOperationId !== row.client_operation_id || !Array.isArray(result.itemResults)) {
        return error(404, "operation.not_found");
      }
      const body: OperationStatus = {
        operationId: row.operation_id, clientOperationId: row.client_operation_id,
        state: "completed", updatedAt: result.completedAt, result,
      };
      return json(body);
    }
    const owner = route.tag === "Inventory" && route.path.startsWith("/v1/inventory-counts")
      ? "count" : owners[route.tag];
    if (!owner) return error(503, "route.unconfigured", true);
    const result = await delegate(owner, context.req.raw, context.get("database"), context.env.tenant);
    return result ?? error(404, "route.not_found");
  });
}
for (const path of knownPaths) api.all(path, () => error(405, "request.method_not_allowed"));
api.notFound(() => error(404, "route.not_found"));
api.onError(() => new Response("Service Unavailable", { status: 503 }));

/** Direct authenticated entry point retained for Worker integration tests. */
export async function handleApi(request: Request, tenant: AuthenticatedTenant): Promise<Response> {
  return api.fetch(request, { tenant });
}
