import assert from "node:assert/strict";
import test from "node:test";
import app from "../src/index.ts";
import type { WorkerEnv } from "../src/auth.ts";

test("Hono answers a write preflight before authentication", async () => {
  const request = new Request("http://localhost/v1/session/configuration", {
    method: "OPTIONS",
    headers: {
      Origin: "https://example.com",
      "Access-Control-Request-Method": "POST",
      "Access-Control-Request-Headers": "idempotency-key,content-type",
    },
  });
  const response = await app.fetch(request, {} as WorkerEnv, {} as ExecutionContext);
  assert.equal(response.status, 204);
  assert.equal(response.headers.get("Access-Control-Allow-Origin"), "*");
  assert.match(response.headers.get("Access-Control-Allow-Methods") ?? "", /POST/);
  assert.match(response.headers.get("Access-Control-Allow-Headers") ?? "", /Idempotency-Key/);
});
