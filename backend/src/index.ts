import { Hono } from "hono";
import { cors } from "hono/cors";
import { authenticate, type AuthenticatedTenant, type WorkerEnv } from "./auth.ts";
import { handleApi } from "./api.ts";
import { expiredKeyUpperBound, IDEMPOTENCY_WINDOW_MS } from "./application/idempotency_window.ts";
import { cleanupExpiredOperationResults } from "./infrastructure/operation_retention_repository.ts";

const app = new Hono<{ Bindings: WorkerEnv; Variables: { tenant: AuthenticatedTenant } }>();
app.use("*", cors({
  origin: "*",
  allowMethods: ["GET", "POST", "PATCH", "OPTIONS"],
  allowHeaders: ["Accept-Language", "Authorization", "Content-Type", "Idempotency-Key", "X-Request-Id"],
}));
app.use("*", async (context, next) => {
  const tenant = await authenticate(context.req.raw, context.env);
  if (tenant instanceof Response) return tenant;
  context.set("tenant", tenant);
  await next();
});
app.all("*", (context) => handleApi(context.req.raw, context.get("tenant")));
app.onError(() => new Response("Service Unavailable", { status: 503 }));

export default {
  fetch(request: Request, env: WorkerEnv, context: ExecutionContext): Response | Promise<Response> {
    return app.fetch(request, env, context);
  },
  async scheduled(_event: ScheduledEvent, env: WorkerEnv): Promise<void> {
    const now = Date.now();
    const upperBound = expiredKeyUpperBound(now);
    const legacyCutoff = now - IDEMPOTENCY_WINDOW_MS;
    await Promise.all([
      cleanupExpiredOperationResults(env.TENANT_A_DB, upperBound, legacyCutoff),
      cleanupExpiredOperationResults(env.TENANT_B_DB, upperBound, legacyCutoff),
    ]);
  },
};
