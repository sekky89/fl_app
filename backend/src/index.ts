import { authenticate, type WorkerEnv } from "./auth.ts";
import { handleApi } from "./api.ts";

function withCors(response: Response): Response {
  const headers = new Headers(response.headers);
  headers.set("Access-Control-Allow-Origin", "*");
  headers.set("Access-Control-Allow-Methods", "GET, POST, OPTIONS");
  headers.set("Access-Control-Allow-Headers", "Accept-Language, Authorization, Content-Type, Idempotency-Key, X-Request-Id");
  return new Response(response.body, { status: response.status, headers });
}

export default {
  async fetch(request: Request, env: WorkerEnv): Promise<Response> {
    if (request.method === "OPTIONS") return withCors(new Response(null, { status: 204 }));
    const tenant = await authenticate(request, env);
    if (tenant instanceof Response) return withCors(tenant);
    try {
      return withCors(await handleApi(request, tenant));
    } catch {
      return withCors(new Response("Service Unavailable", { status: 503 }));
    }
  },
} satisfies ExportedHandler<WorkerEnv>;
