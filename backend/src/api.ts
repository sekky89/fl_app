import { Hono } from "hono";
import type { Kysely } from "kysely";
import type { components } from "./generated/openapi.d.ts";
import { openApiRoutes } from "./generated/hono_routes.ts";
import { requestBodyValidators } from "./generated/request_validators.ts";
import { startVoucherImport } from "./application/voucher_import_actions.ts";
import { findCsvImportSetting } from "./infrastructure/csv_import_setting_repository.ts";
import { admitRequest, completeRequestError } from "./infrastructure/request_admission_repository.ts";
import { createVoucherImportJob, findVoucherImportJob } from "./infrastructure/voucher_import_repository.ts";
import type { Database } from "./db/client.ts";
import { createDatabase } from "./db/client.ts";
import type { AuthenticatedTenant } from "./auth.ts";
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
    configurationVersion: "worker-business-reset-1",
    generatedAt: new Date().toISOString(),
    currentUser: { userId: subject, displayName: subject },
    workflows: [],
    routes: [],
  };
}


type ApiBindings = { tenant: AuthenticatedTenant };
type ApiVariables = { database: Kysely<Database> };
const api = new Hono<{ Bindings: ApiBindings; Variables: ApiVariables }>();
api.use("*", async (context, next) => {
  if (context.req.header("Accept-Language") !== "ja" && context.req.header("Accept-Language") !== "en") {
    return error(400, "request.invalid_language");
  }
  if (["POST", "PUT", "PATCH", "DELETE"].includes(context.req.method)) {
    const keyError = idempotencyKeyError(context.req.header("Idempotency-Key") ?? null);
    if (keyError) return error(keyError === "request.expired_idempotency_key" ? 410 : 400, keyError);
  }
  const database = createDatabase(context.env.tenant.database);
  context.set("database", database);
  try { await next(); }
  finally { await database.destroy(); }
});

const knownPaths = new Set<string>();
for (const route of openApiRoutes) {
  const honoPath = route.path.replace(/\{([^}]+)\}/g, ":$1");
  knownPaths.add(honoPath);
  api.on(route.method, honoPath, async (context) => {
    if (route.tag === "Session") {
      return json(sessionConfiguration(context.env.tenant.subject), 200, { ETag: '"worker-business-reset-1"' });
    }
    if (route.tag === "VoucherImports") {
      if (route.method === "POST") {
        let body: unknown;
        try { body = await context.req.json(); } catch { return error(400, "request.invalid_body"); }
        const validate = (requestBodyValidators as Record<string, ((input: unknown) => boolean) | undefined>)[route.operationId];
        if (!validate?.(body)) return error(400, "request.invalid_body");
        const input = body as Schemas["CreateVoucherImportJobRequest"];
        const database = context.get("database");
        const result = await startVoucherImport({
          admit: (key, fingerprint, expiresAt) => admitRequest(database, key, fingerprint, expiresAt),
          loadCsvSetting: (id) => findCsvImportSetting(database, id),
          fail: (claim, status, code) => completeRequestError(database, claim, status, code),
          create: (claim, plan, objectKey, setting) => createVoucherImportJob(database, context.env.tenant.database, claim, plan, objectKey, setting),
        }, context.env.tenant.subject, context.env.tenant.organizationId,
          context.req.header("Idempotency-Key")!, { fileName: input.fileName, sourceFormat: input.sourceFormat ?? null, csvSettingId: input.csvSettingId, voucherType: context.req.param("voucherType")! });
        if (result.status !== 201) {
          return error(result.status, (result.body as { code: string }).code, result.retryable);
        }
        return json(result.body, result.status);
      }
      const value = context.req.param("jobId");
      const id = Number(value);
      if (!value || !/^[1-9][0-9]*$/.test(value) || !Number.isSafeInteger(id)) return error(400, "request.invalid_job_id");
      const job = await findVoucherImportJob(context.get("database"), id);
      return job ? json(job) : error(404, "import_job.not_found");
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
    return error(503, "route.unconfigured", true);
  });
}
for (const path of knownPaths) api.all(path, () => error(405, "request.method_not_allowed"));
api.notFound(() => error(404, "route.not_found"));
api.onError(() => error(503, "server.unavailable", true));

/** Direct authenticated entry point retained for Worker integration tests. */
export async function handleApi(request: Request, tenant: AuthenticatedTenant): Promise<Response> {
  return api.fetch(request, { tenant });
}
