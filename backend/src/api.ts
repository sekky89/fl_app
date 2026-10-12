import { Hono } from "hono";
import type { Kysely } from "kysely";
import type { components } from "./generated/openapi.d.ts";
import { openApiRoutes } from "./generated/hono_routes.ts";
import { requestBodyValidators } from "./generated/request_validators.ts";
import { startVoucherImport } from "./application/voucher_import_actions.ts";
import { uploadVoucherCsv } from "./application/voucher_upload_actions.ts";
import { commitVoucherUpload, putImmutableVoucherFile } from "./infrastructure/voucher_upload_repository.ts";
import { loadLogisticsMasters } from "./infrastructure/logistics_master_repository.ts";
import { createLot } from "./application/lot_actions.ts";
import { saveLot } from "./infrastructure/lot_repository.ts";
import { handleLogisticsApi } from "./logistics_api.ts";
import { createCsvImportSetting, updateCsvImportSetting } from "./application/csv_import_setting_actions.ts";
import { createManagedCsvSetting, updateManagedCsvSetting, findManagedCsvSetting, listCsvImportSettings, validateCsvSettingScope, releaseUncompletedCsvSettingRequest } from "./infrastructure/csv_import_setting_management_repository.ts";
import { findCsvImportSetting } from "./infrastructure/csv_import_setting_repository.ts";
import { admitRequest, completeRequestError } from "./infrastructure/request_admission_repository.ts";
import { createVoucherImportJob, findVoucherImportJob } from "./infrastructure/voucher_import_repository.ts";
import type { Database } from "./db/client.ts";
import { createDatabase } from "./db/client.ts";
import type { AuthenticatedTenant } from "./auth.ts";
import { idempotencyKeyError } from "./application/idempotency_window.ts";

type Schemas = components["schemas"];
type SessionConfiguration = Schemas["SessionConfiguration"];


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

type StageDefinition = readonly [stepId: string, ja: string, en: string, path: string, parentStepId: string | null];
const workflowStages: readonly { workflow: string; label: readonly [string, string]; stages: readonly StageDefinition[] }[] = [
  {
    "workflow": "receiving",
    "label": [
      "入荷",
      "Receiving"
    ],
    "stages": [
      [
        "partner",
        "取引先選択",
        "Select partner",
        "/receiving",
        null
      ],
      [
        "item",
        "商品選択",
        "Select items",
        "/receiving/items",
        "partner"
      ],
      [
        "work",
        "入荷実績",
        "Receiving result",
        "/receiving/items/work",
        "item"
      ]
    ]
  },
  {
    "workflow": "putaway",
    "label": [
      "入庫",
      "Putaway"
    ],
    "stages": [
      [
        "item",
        "商品選択",
        "Select items",
        "/putaway",
        null
      ],
      [
        "location",
        "保管場所選択",
        "Select location",
        "/putaway/location",
        "item"
      ],
      [
        "work",
        "入庫実績",
        "Putaway result",
        "/putaway/location/work",
        "location"
      ]
    ]
  },
  {
    "workflow": "picking",
    "label": [
      "出庫",
      "Picking"
    ],
    "stages": [
      [
        "partner",
        "取引先選択",
        "Select partner",
        "/picking",
        null
      ],
      [
        "office",
        "事業所選択",
        "Select office",
        "/picking/office",
        "partner"
      ],
      [
        "item",
        "商品選択",
        "Select items",
        "/picking/office/items",
        "office"
      ],
      [
        "work",
        "出庫実績",
        "Picking result",
        "/picking/office/items/work",
        "item"
      ]
    ]
  },
  {
    "workflow": "labeling",
    "label": [
      "仕分ラベル作成",
      "Sorting labels"
    ],
    "stages": [
      [
        "partner",
        "取引先選択",
        "Select partner",
        "/labeling",
        null
      ],
      [
        "item",
        "商品選択",
        "Select items",
        "/labeling/items",
        "partner"
      ],
      [
        "print",
        "ラベル印刷",
        "Print labels",
        "/labeling/items/print",
        "item"
      ]
    ]
  },
  {
    "workflow": "sorting",
    "label": [
      "仕分",
      "Sorting"
    ],
    "stages": [
      [
        "partner",
        "取引先選択",
        "Select partner",
        "/sorting",
        null
      ],
      [
        "item",
        "商品選択",
        "Select items",
        "/sorting/items",
        "partner"
      ],
      [
        "destination",
        "配送先選択",
        "Select destination",
        "/sorting/items/destination",
        "item"
      ],
      [
        "work",
        "仕分実績",
        "Sorting result",
        "/sorting/items/destination/work",
        "destination"
      ]
    ]
  },
  {
    "workflow": "shipping",
    "label": [
      "出荷",
      "Shipping"
    ],
    "stages": [
      [
        "partner",
        "取引先選択",
        "Select partner",
        "/shipping",
        null
      ],
      [
        "destination",
        "配送先選択",
        "Select destination",
        "/shipping/destination",
        "partner"
      ],
      [
        "inspection",
        "商品確認・出荷実績",
        "Inspect and ship",
        "/shipping/destination/inspection",
        "destination"
      ]
    ]
  },
  {
    "workflow": "stock",
    "label": [
      "在庫・引当・棚卸",
      "Stock, reservations and counts"
    ],
    "stages": [
      [
        "overview",
        "在庫一覧",
        "Stock overview",
        "/stock",
        null
      ],
      [
        "edit",
        "在庫操作",
        "Stock operations",
        "/stock/edit",
        "overview"
      ],
      [
        "reservations",
        "引当管理",
        "Reservations",
        "/stock/reservations",
        "overview"
      ],
      [
        "counts",
        "棚卸",
        "Inventory counts",
        "/stock/counts",
        "overview"
      ]
    ]
  },
  {
    "workflow": "imports",
    "label": [
      "伝票取り込み",
      "Voucher imports"
    ],
    "stages": [
      [
        "scope",
        "組織・事業所選択",
        "Select scope",
        "/imports",
        null
      ],
      [
        "settings",
        "CSV設定",
        "CSV settings",
        "/imports/settings",
        "scope"
      ],
      [
        "upload",
        "CSV取り込み",
        "Upload CSV",
        "/imports/settings/upload",
        "settings"
      ]
    ]
  }
];

function sessionConfiguration(subject: string): SessionConfiguration {
  return {
    schemaVersion: 2,
    configurationVersion: "logistics-stages-2",
    generatedAt: new Date().toISOString(),
    currentUser: { userId: subject, displayName: subject },
    workflows: workflowStages.map(({ workflow, label, stages }, menuOrder) => ({
      workflowId: workflow, menuOrder, menuLabel: { ja: label[0], en: label[1] }, iconKey: "inventory",
      rootRouteId: `${workflow}_${stages[0]![0]}`,
      steps: stages.map(([stepId, ja, en]) => ({
        stepId, screenId: `${workflow}_${stepId}`, routeId: `${workflow}_${stepId}`, title: { ja, en },
      })),
    })),
    routes: workflowStages.flatMap(({ workflow, stages }) => stages.map(([stepId, _ja, _en, path, parent]) => ({
      routeId: `${workflow}_${stepId}`, screenId: `${workflow}_${stepId}`, path, presentation: "page" as const,
      scope: parent === null ? "business_flow" as const : "page" as const,
      parentRouteId: parent === null ? null : `${workflow}_${parent}`,
    }))),
  };
}


export interface ImportResources { bucket: R2Bucket; queue: Queue; }
type ApiBindings = { tenant: AuthenticatedTenant; imports?: ImportResources };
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
      return json(sessionConfiguration(context.env.tenant.subject), 200, { ETag: '"logistics-stages-2"' });
    }
    if (route.operationId === "getLogisticsMasters") return json(await loadLogisticsMasters(context.get("database")));
    if (route.tag === "Logistics") return handleLogisticsApi(context.req.raw, context.env.tenant);
    if (route.tag === "Lots") {
      let body: unknown;
      try { body = await context.req.json(); } catch { return error(400, "request.invalid_body"); }
      const validate = (requestBodyValidators as Record<string, ((input: unknown) => boolean) | undefined>)[route.operationId];
      if (!validate?.(body)) return error(400, "request.invalid_body");
      const database = context.get("database");
      const result = await createLot({
        admit: (key, fingerprint, expiresAt) => admitRequest(database, key, fingerprint, expiresAt),
        create: (claim, name) => saveLot(database, context.env.tenant.database, claim, name),
      }, context.env.tenant.subject, context.req.header("Idempotency-Key")!, (body as { name?: string | null }).name ?? null);
      return result.status === 201 ? json(result.body, 201) : error(result.status, (result.body as { code: string }).code, result.retryable);
    }
    if (route.tag === "VoucherUploads") {
      const resources = context.env.imports;
      if (!resources) return error(503, "import_job.storage_unavailable", true);
      const value = context.req.param("jobId")!;
      const jobId = Number(value);
      if (!/^[1-9][0-9]*$/.test(value) || !Number.isSafeInteger(jobId)) return error(400, "request.invalid_job_id");
      const encoding = context.req.header("X-Csv-Encoding") ?? "utf-8";
      if ((encoding !== "utf-8" && encoding !== "shift_jis") || context.req.header("Content-Type")?.split(";")[0]?.trim() !== "text/csv") return error(415, "csv.unsupported_encoding_or_media_type");
      const reader = context.req.raw.body?.getReader();
      if (!reader) return error(400, "request.invalid_body");
      const chunks: Uint8Array[] = [];
      let length = 0;
      try {
        while (true) {
          const next = await reader.read();
          if (next.done) break;
          length += next.value.byteLength;
          if (length > 2 * 1024 * 1024) { await reader.cancel(); return error(413, "csv.file_too_large"); }
          chunks.push(next.value);
        }
      } finally { reader.releaseLock(); }
      if (!length) return error(400, "csv.empty_file");
      const bytes = new Uint8Array(length);
      let offset = 0;
      for (const chunk of chunks) { bytes.set(chunk, offset); offset += chunk.byteLength; }
      const database = context.get("database");
      const result = await uploadVoucherCsv({
        admit: (key, fingerprint, expiresAt) => admitRequest(database, key, fingerprint, expiresAt),
        find: async (id) => {
          const row = await database.selectFrom("t_voucher_import_jobs").select("object_key").where("id", "=", id).executeTakeFirst();
          return row ? { objectKey: row.object_key } : null;
        },
        put: (objectKey, contents, digest, charset) => putImmutableVoucherFile(resources.bucket, objectKey, contents, digest, charset),
        commit: (claim, id, digest, charset) => commitVoucherUpload(database, context.env.tenant.database, claim, id, digest, charset),
        fail: (claim, status, code) => completeRequestError(database, claim, status, code),
        enqueue: async (id, objectKey) => { await resources.queue.send({ organizationId: context.env.tenant.organizationId, jobId: id, objectKey }); },
      }, context.env.tenant.subject, context.req.header("Idempotency-Key")!, jobId, bytes, encoding);
      return result.status === 202 ? json(result.body, 202) : error(result.status, (result.body as { code: string }).code, result.retryable);
    }
    if (route.tag === "CsvImportSettings") {
      const database = context.get("database");
      const parseId = (value: string | undefined, allowZero = false): number | null => {
        if (value === undefined || !(allowZero ? /^(0|[1-9][0-9]*)$/ : /^[1-9][0-9]*$/).test(value)) return null;
        const id = Number(value);
        return Number.isSafeInteger(id) ? id : null;
      };
      const settingId = context.req.param("settingId");
      const id = settingId === undefined ? null : parseId(settingId);
      if (settingId !== undefined && id === null) return error(400, "request.invalid_setting_id");
      if (route.method === "GET") {
        if (id !== null) {
          const setting = await findManagedCsvSetting(database, id);
          return setting ? json(setting) : error(404, "csv.setting_not_found");
        }
        const orgId = parseId(context.req.query("orgId"));
        const officeQuery = context.req.query("orgOfficeId");
        const officeId = officeQuery === undefined ? null : parseId(officeQuery);
        const afterId = parseId(context.req.query("afterId") ?? "0", true);
        const limit = parseId(context.req.query("limit") ?? "50");
        if (orgId === null || (officeQuery !== undefined && officeId === null) || afterId === null || limit === null || limit > 100) return error(400, "request.invalid_query");
        return json(await listCsvImportSettings(database, orgId, officeId, afterId, limit));
      }
      let body: unknown;
      try { body = await context.req.json(); } catch { return error(400, "request.invalid_body"); }
      const validate = (requestBodyValidators as Record<string, ((input: unknown) => boolean) | undefined>)[route.operationId];
      if (!validate?.(body)) return error(400, "request.invalid_body");
      const ports = {
        admit: (key: string, fingerprint: string, expiresAt: number) => admitRequest(database, key, fingerprint, expiresAt),
        fail: (claim: Parameters<typeof completeRequestError>[1], status: number, code: string) => completeRequestError(database, claim, status, code),
        releaseUncompleted: (claim: Parameters<typeof releaseUncompletedCsvSettingRequest>[1]) => releaseUncompletedCsvSettingRequest(database, claim),
        validateScope: (orgId: number, officeId: number | null) => validateCsvSettingScope(database, orgId, officeId),
        find: (settingId: number) => findManagedCsvSetting(database, settingId),
        create: (claim: Parameters<typeof createManagedCsvSetting>[2], orgId: number, officeId: number | null, definition: Parameters<typeof createManagedCsvSetting>[5]) => createManagedCsvSetting(database, context.env.tenant.database, claim, orgId, officeId, definition),
        update: (claim: Parameters<typeof updateManagedCsvSetting>[2], settingId: number, version: number, definition: Parameters<typeof updateManagedCsvSetting>[5]) => updateManagedCsvSetting(database, context.env.tenant.database, claim, settingId, version, definition),
      };
      const key = context.req.header("Idempotency-Key")!;
      const result = route.method === "POST"
        ? await createCsvImportSetting(ports, context.env.tenant.subject, key, (body as Schemas["CreateCsvImportSettingRequest"]).orgId, (body as Schemas["CreateCsvImportSettingRequest"]).orgOfficeId ?? null, body)
        : await updateCsvImportSetting(ports, context.env.tenant.subject, key, id!, (body as Schemas["UpdateCsvImportSettingRequest"]).expectedVersion, body);
      return result.status === 200 || result.status === 201 ? json(result.body, result.status)
        : error(result.status, (result.body as { code: string }).code, result.retryable);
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
    return error(503, "route.unconfigured", true);
  });
}
for (const path of knownPaths) api.all(path, () => error(405, "request.method_not_allowed"));
api.notFound(() => error(404, "route.not_found"));
api.onError(() => error(503, "server.unavailable", true));

/** Direct authenticated entry point retained for Worker integration tests. */
export async function handleApi(request: Request, tenant: AuthenticatedTenant, imports?: ImportResources): Promise<Response> {
  return api.fetch(request, { tenant, imports });
}
