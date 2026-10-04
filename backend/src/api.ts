import type { components, paths } from "./generated/openapi.d.ts";
import { createDatabase } from "./db/client.ts";
import type { AuthenticatedTenant } from "./auth.ts";

type Schemas = components["schemas"];
type SessionConfiguration = Schemas["SessionConfiguration"];
type Step1ItemPage = Schemas["Step1ItemPage"];
type Step2ItemPage = Schemas["Step2ItemPage"];
type ActionExecutionRequest = Schemas["ActionExecutionRequest"];
type ActionExecutionResult = Schemas["ActionExecutionResult"];
type OperationStatus = Schemas["OperationStatus"];

const sessionPath = "/v1/session/configuration" satisfies keyof paths;
const step1Path = "/v1/workflows/{workflowId}/step-1/items" satisfies keyof paths;
const step2Path = "/v1/workflows/{workflowId}/step-2/items" satisfies keyof paths;
const actionPath = "/v1/workflows/{workflowId}/actions/{actionId}" satisfies keyof paths;
const operationPath = "/v1/operations/{operationId}" satisfies keyof paths;
void [step1Path, step2Path, actionPath, operationPath];

const technicalId = /^[a-z][a-z0-9._-]{0,63}$/;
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

function validPageQuery(url: URL): boolean {
  const pageSize = url.searchParams.get("pageSize");
  const query = url.searchParams.get("query");
  const filter = url.searchParams.get("filterId");
  return (!pageSize || (/^\d+$/.test(pageSize) && +pageSize >= 1 && +pageSize <= 100)) &&
    (!query || query.length <= 200) &&
    (!filter || technicalId.test(filter)) &&
    !url.searchParams.has("cursor");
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

function validActionBody(value: unknown): value is ActionExecutionRequest {
  if (!value || typeof value !== "object") return false;
  const body = value as Record<string, unknown>;
  if (typeof body.clientOperationId !== "string" || !uuid.test(body.clientOperationId) ||
      typeof body.step1ItemId !== "string" || !body.step1ItemId || body.step1ItemId.length > 128 ||
      !Array.isArray(body.targets) || body.targets.length < 1 || body.targets.length > 100) return false;
  return body.targets.every((value) => {
    if (!value || typeof value !== "object") return false;
    const target = value as Record<string, unknown>;
    return typeof target.itemId === "string" && !!target.itemId &&
      typeof target.expectedVersion === "string" && !!target.expectedVersion &&
      Array.isArray(target.inputs) && target.inputs.every((value) => {
        if (!value || typeof value !== "object") return false;
        const input = value as Record<string, unknown>;
        return input.fieldId === "quantity" && Number.isInteger(input.value) &&
          (input.value as number) >= 0 && (input.value as number) <= 999;
      });
  });
}

export async function handleApi(request: Request, tenant: AuthenticatedTenant): Promise<Response> {
  const url = new URL(request.url);
  if (request.headers.get("Accept-Language") !== "ja" && request.headers.get("Accept-Language") !== "en") {
    return error(400, "request.invalid_language");
  }
  const database = createDatabase(tenant.database);
  try {
    if (request.method === "GET" && url.pathname === sessionPath) {
      return json(sessionConfiguration(tenant.subject), 200, { ETag: '"worker-poc-1"' });
    }

    const step1 = /^\/v1\/workflows\/([^/]+)\/step-1\/items$/.exec(url.pathname);
    if (request.method === "GET" && step1) {
      if (!technicalId.test(step1[1]!) || !validPageQuery(url)) return error(400, "request.invalid");
      if (step1[1] !== "inventory") return error(404, "workflow.not_found");
      const rows = await database.selectFrom("probe_records").selectAll().orderBy("id").execute();
      const search = url.searchParams.get("query")?.toLowerCase();
      const items = rows.filter((row) => !search || row.label.toLowerCase().includes(search)).map((row) => ({
        itemId: row.id, version: "v1", title: row.label, status: row.enabled ? "ready" : "pending",
        subtitle: row.note,
        displayValues: [{
          fieldId: "location_count", label: { ja: "件数", en: "Count" }, value: "1",
        }],
      }));
      const body: Step1ItemPage = { items: items.slice(0, +(url.searchParams.get("pageSize") ?? 100)), hasMore: false };
      return json(body);
    }

    const step2 = /^\/v1\/workflows\/([^/]+)\/step-2\/items$/.exec(url.pathname);
    if (request.method === "GET" && step2) {
      if (!technicalId.test(step2[1]!) || !validPageQuery(url)) return error(400, "request.invalid");
      if (step2[1] !== "inventory") return error(404, "workflow.not_found");
      const selectedId = url.searchParams.get("step1ItemId");
      if (!selectedId || selectedId.length > 128) return error(400, "request.invalid");
      const row = await database.selectFrom("probe_records").selectAll().where("id", "=", selectedId).executeTakeFirst();
      if (!row) return error(404, "item.not_found");
      const body: Step2ItemPage = {
        step1Item: { itemId: row.id, version: "v1", title: row.label },
        items: [{
          itemId: `${row.id}-item`, version: "v1", title: row.label, status: "unconfirmed",
          subtitle: row.note, availableActionIds: ["confirm"],
          displayValues: [
            { fieldId: "jan_code", label: { ja: "コード", en: "Code" }, value: row.id },
            { fieldId: "expected_quantity", label: { ja: "予定数量", en: "Expected quantity" }, value: "1" },
            { fieldId: "unit", label: { ja: "単位", en: "Unit" }, value: "個" },
          ],
        }], hasMore: false,
      };
      return json(body);
    }

    const action = /^\/v1\/workflows\/([^/]+)\/actions\/([^/]+)$/.exec(url.pathname);
    if (request.method === "POST" && action) {
      if (action[1] !== "inventory" || action[2] !== "confirm") return error(404, "action.not_found");
      const key = request.headers.get("Idempotency-Key");
      if (!key || !uuid.test(key)) return error(400, "request.invalid_idempotency_key");
      let body: unknown;
      try { body = await request.json(); } catch { return error(400, "request.invalid_json"); }
      if (!validActionBody(body)) return error(400, "request.invalid");
      const selected = await database.selectFrom("probe_records").select("id").where("id", "=", body.step1ItemId).executeTakeFirst();
      if (!selected) return error(404, "item.not_found");
      const fingerprint = JSON.stringify([action[1], action[2], body]);
      let existing = await database.selectFrom("operation_records").selectAll().where("idempotency_key", "=", key).executeTakeFirst();
      if (!existing) {
        const result: ActionExecutionResult = {
          operationId: crypto.randomUUID(), clientOperationId: body.clientOperationId,
          state: "completed", completedAt: new Date().toISOString(),
          itemResults: body.targets.map((target) => ({ itemId: target.itemId, state: "completed", newVersion: "v2" })),
        };
        try {
          await database.insertInto("operation_records").values({
            operation_id: result.operationId, idempotency_key: key,
            client_operation_id: body.clientOperationId, request_fingerprint: fingerprint,
            result_json: JSON.stringify(result),
          }).execute();
        } catch {
          existing = await database.selectFrom("operation_records").selectAll().where("idempotency_key", "=", key).executeTakeFirst();
          if (!existing) return error(503, "service.unavailable", true);
        }
        if (!existing) return json(result);
      }
      if (existing.request_fingerprint !== fingerprint) return error(409, "idempotency.conflict");
      return json(JSON.parse(existing.result_json) as ActionExecutionResult);
    }

    const operation = /^\/v1\/operations\/([^/]+)$/.exec(url.pathname);
    if (request.method === "GET" && operation) {
      if (!uuid.test(operation[1]!)) return error(400, "request.invalid_operation_id");
      const row = await database.selectFrom("operation_records").selectAll()
        .where("operation_id", "=", operation[1]!).executeTakeFirst();
      if (!row) return error(404, "operation.not_found");
      const result = JSON.parse(row.result_json) as ActionExecutionResult;
      const body: OperationStatus = {
        operationId: row.operation_id, clientOperationId: row.client_operation_id,
        state: "completed", updatedAt: result.completedAt, result,
      };
      return json(body);
    }
    return error(404, "route.not_found");
  } finally {
    await database.destroy();
  }
}
