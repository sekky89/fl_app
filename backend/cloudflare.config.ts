import { bindings, defineConfig, triggers } from "cf/config";

function required(name: string): string {
  const value = process.env[name]?.trim();
  if (!value) throw new Error(`${name} is required for the Worker configuration`);
  return value;
}

export default defineConfig(({ mode }) => {
  if (mode && !["dev", "local", "development"].includes(mode)) {
    throw new Error(`Unsupported Worker mode: ${mode}`);
  }
  const remote = mode === "dev";
  const queue = remote ? required("VOUCHER_IMPORT_QUEUE_NAME") : "fl-app-voucher-imports";
  return {
    ...(remote ? { accountId: required("CLOUDFLARE_ACCOUNT_ID") } : {}),
    worker: {
      name: remote ? required("WORKER_NAME") : "fl-app-backend-poc",
      ...(remote ? { workersDev: true } : {}),
      compatibilityDate: "2026-10-04",
      entrypoint: "src/index.ts",
      triggers: [
        triggers.scheduled({ schedule: "*/5 * * * *" }),
        triggers.queue({ name: queue, maxBatchSize: 5, maxBatchTimeout: 5, maxRetries: 5,
          deadLetterQueue: remote ? required("VOUCHER_IMPORT_DLQ_NAME") : "fl-app-voucher-imports-dlq" }),
      ],
      env: {
        AUTH0_DOMAIN: bindings.text(required("AUTH0_DOMAIN")),
        AUTH0_AUDIENCE: bindings.text(required("AUTH0_AUDIENCE")),
        TENANT_A_ORG_ID: bindings.text(required("TENANT_A_ORG_ID")),
        TENANT_B_ORG_ID: bindings.text(required("TENANT_B_ORG_ID")),
        TENANT_A_DB: bindings.d1({
          name: remote ? required("TENANT_A_DB_NAME") : "tenant-a-local",
          id: remote ? required("TENANT_A_DB_ID") : "00000000-0000-4000-8000-000000000001",
        }),
        TENANT_B_DB: bindings.d1({
          name: remote ? required("TENANT_B_DB_NAME") : "tenant-b-local",
          id: remote ? required("TENANT_B_DB_ID") : "00000000-0000-4000-8000-000000000002",
        }),
        VOUCHER_IMPORT_FILES: bindings.r2({
          name: remote ? required("VOUCHER_IMPORT_BUCKET_NAME") : "fl-app-voucher-imports",
        }),
        VOUCHER_IMPORT_QUEUE: bindings.queue({ name: queue }),
      },
    },
  };
});
