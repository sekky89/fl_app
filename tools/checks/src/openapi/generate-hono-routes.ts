import { readFileSync, writeFileSync } from "node:fs";
import { resolve } from "node:path";
import YAML from "yaml";

const root = process.argv[2];
const check = process.argv.includes("--check");
if (!root) throw new Error("Usage: generate-hono-routes <repository-root> [--check]");
const contract = YAML.parse(readFileSync(resolve(root, "openapi/openapi.yaml"), "utf8")) as {
  paths: Record<string, Record<string, { tags?: string[]; operationId?: string }>>;
};
const methods = new Set(["get", "post", "put", "patch", "delete"]);
const routes = Object.entries(contract.paths).flatMap(([path, operations]) =>
  Object.entries(operations)
    .filter(([method]) => methods.has(method))
    .map(([method, operation]) => {
      if (!operation.operationId || operation.tags?.length !== 1) {
        throw new Error(`OpenAPI operation requires one tag and operationId: ${method.toUpperCase()} ${path}`);
      }
      return { method: method.toUpperCase(), path, operationId: operation.operationId, tag: operation.tags[0] };
    }),
);
const duplicateIds = routes.filter(
  (route, index) => routes.findIndex((other) => other.operationId === route.operationId) !== index,
);
if (duplicateIds.length)
  throw new Error(`Duplicate operationIds: ${duplicateIds.map((route) => route.operationId).join(", ")}`);
const source = `// Generated from openapi/openapi.yaml. Do not edit by hand.\nexport const openApiRoutes = ${JSON.stringify(routes, null, 2)} as const;\n`;
const output = resolve(root, "backend/src/generated/hono_routes.ts");
if (check) {
  if (readFileSync(output, "utf8") !== source) throw new Error("Generated Hono routes are not up-to-date");
} else writeFileSync(output, source);
