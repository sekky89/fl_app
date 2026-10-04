import type { Kysely } from "kysely";
import type { Database } from "./db/client.ts";
import { canonicalMasterRequest, listMasters, masterResources, readMaster, validMasterBody, writeMaster, type MasterReply } from "./application/master_usecases.ts";
import { KyselyMasterRepository } from "./infrastructure/master_repository.ts";

const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
function json(body: unknown, status = 200): Response {
  return new Response(JSON.stringify(body), { status, headers: { "Content-Type": "application/json" } });
}
function error(status: number, code: string): Response {
  return json({ errorId: crypto.randomUUID(), code, parameters: [], retryable: false }, status);
}
function response(reply: MasterReply): Response {
  return reply.status >= 400 ? error(reply.status, reply.body as string) : json(reply.body, reply.status);
}

export async function handleMasterApi(
  request: Request, db: Kysely<Database>, _binding: D1Database, canWrite = false,
): Promise<Response | null> {
  const url = new URL(request.url);
  const match = /^\/v1\/([^/]+)(?:\/([^/]+))?$/.exec(url.pathname);
  if (!match) return null;
  const resource = masterResources.find((item) => item.path === match[1]);
  if (!resource) return null;
  const id = match[2] ? decodeURIComponent(match[2]) : null;
  if (id && (id.length > 128 || !resource.idField)) return error(400, "request.invalid");
  const repo = new KyselyMasterRepository(db);
  if (request.method === "GET") {
    if (id) return response(await readMaster(repo, resource, id));
    const pageSizeText = url.searchParams.get("pageSize") ?? "100";
    const cursor = url.searchParams.get("cursor");
    if (!/^\d+$/.test(pageSizeText) || +pageSizeText < 1 || +pageSizeText > 100 ||
        [...url.searchParams.keys()].some((key) => key !== "pageSize" && key !== "cursor")) return error(400, "request.invalid");
    if (resource.table === "package_contents" && cursor) {
      try {
        const decoded: unknown = JSON.parse(atob(cursor));
        if (!Array.isArray(decoded) || decoded.length !== 2 || decoded.some((v) => typeof v !== "string")) throw Error();
      } catch { return error(400, "request.invalid_cursor"); }
    } else if (cursor && cursor.length > 128) return error(400, "request.invalid_cursor");
    return json(await listMasters(repo, resource, cursor, +pageSizeText));
  }
  if (request.method !== "POST" && request.method !== "PATCH") return error(405, "request.method_not_allowed");
  if (!canWrite) return error(403, "master.write_forbidden");
  if ((request.method === "POST" && id) || (request.method === "PATCH" && !id) ||
      (resource.table === "package_contents" && request.method === "PATCH")) return error(405, "request.method_not_allowed");
  const key = request.headers.get("Idempotency-Key");
  if (!key || !uuid.test(key)) return error(400, "request.invalid_idempotency_key");
  let body: unknown;
  try { body = await request.json(); } catch { return error(400, "request.invalid_json"); }
  const create = request.method === "POST";
  if (!validMasterBody(body, resource, create)) return error(400, "request.invalid");
  const fingerprint = canonicalMasterRequest({ method: request.method, path: url.pathname, body });
  return response(await writeMaster(repo, resource, body, id, key, fingerprint, create));
}
