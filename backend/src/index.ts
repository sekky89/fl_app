import { Hono } from "hono";
import { cors } from "hono/cors";
import { authenticate, type AuthenticatedTenant, type WorkerEnv } from "./auth.ts";
import { handleApi } from "./api.ts";
import { cleanupExpiredApiRequests } from "./infrastructure/request_admission_repository.ts";
import { createDatabase } from "./db/client.ts";
import { consumeVoucherImports, dispatchPendingVoucherImports } from "./voucher_import_worker.ts";

const app = new Hono<{ Bindings: WorkerEnv; Variables: { tenant: AuthenticatedTenant } }>();
app.use("*", cors({
  origin: "*",
  allowMethods: ["GET", "POST", "PUT", "PATCH", "DELETE", "OPTIONS"],
  allowHeaders: ["Accept-Language", "Authorization", "Content-Type", "Idempotency-Key", "X-Request-Id", "X-Csv-Encoding"],
}));
app.use("*", async (context, next) => {
  const tenant = await authenticate(context.req.raw, context.env);
  if (tenant instanceof Response) return tenant;
  context.set("tenant", tenant);
  await next();
});
app.all("*", (context) => handleApi(context.req.raw, context.get("tenant"), { bucket: context.env.VOUCHER_IMPORT_FILES, queue: context.env.VOUCHER_IMPORT_QUEUE }));
app.onError(() => new Response("Service Unavailable", { status: 503 }));

export default {
  queue(batch: MessageBatch<unknown>, env: WorkerEnv): Promise<void> {
    return consumeVoucherImports(batch, env);
  },
  fetch(request: Request, env: WorkerEnv, context: ExecutionContext): Response | Promise<Response> {
    return app.fetch(request, env, context);
  },
  async scheduled(_event: ScheduledEvent, env: WorkerEnv): Promise<void> {
    const now = Date.now();
    await Promise.all([env.TENANT_A_DB, env.TENANT_B_DB].map(async (binding) => {
      const database = createDatabase(binding);
      try { await cleanupExpiredApiRequests(database, now); }
      finally { await database.destroy(); }
    }));
    await dispatchPendingVoucherImports(env);
  },
};
