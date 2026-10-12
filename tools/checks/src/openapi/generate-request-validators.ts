import { readFileSync, writeFileSync } from "node:fs";
import { resolve } from "node:path";
import Ajv2020 from "ajv/dist/2020.js";
import standaloneCode from "ajv/dist/standalone/index.js";
import addFormats from "ajv-formats";
import YAML from "yaml";

type Schema = Record<string, unknown>;
type RequestBody = { content?: Record<string, { schema?: Schema }> };
type ApiResponse = { content?: Record<string, { schema?: Schema }> };
type Operation = {
  operationId?: string;
  requestBody?: RequestBody | { $ref: string };
  responses?: Record<string, ApiResponse | { $ref: string }>;
};
type Contract = {
  paths: Record<string, Record<string, Operation>>;
  components?: {
    schemas?: Record<string, Schema>;
    requestBodies?: Record<string, RequestBody>;
    responses?: Record<string, ApiResponse>;
  };
};

const root = process.argv[2];
const check = process.argv.includes("--check");
if (!root) throw new Error("Usage: generate-request-validators <repository-root> [--check]");
const contract = YAML.parse(readFileSync(resolve(root, "openapi/openapi.yaml"), "utf8")) as Contract;
const components = contract.components?.schemas ?? {};
const methods = new Set(["post", "put", "patch", "delete"]);
const validators: Record<string, string> = {};
const requestNames: string[] = [];
const responseNames: Array<{ key: string; name: string }> = [];
const ajv = new Ajv2020({
  strict: false,
  allErrors: false,
  code: { source: true, esm: true },
  validateFormats: true,
  removeAdditional: false,
  coerceTypes: false,
  useDefaults: false,
});
addFormats(ajv);

function requestBody(value: Operation["requestBody"]): RequestBody | undefined {
  if (!value) return undefined;
  if (!("$ref" in value)) return value;
  const name = value.$ref.replace("#/components/requestBodies/", "");
  const resolved = contract.components?.requestBodies?.[name];
  if (!resolved || value.$ref !== `#/components/requestBodies/${name}`) {
    throw new Error(`Unsupported requestBody ref: ${value.$ref}`);
  }
  return resolved;
}

function apiResponse(value: ApiResponse | { $ref: string }): ApiResponse {
  if (!("$ref" in value)) return value;
  const name = value.$ref.replace("#/components/responses/", "");
  const resolved = contract.components?.responses?.[name];
  if (!resolved || value.$ref !== `#/components/responses/${name}`) {
    throw new Error(`Unsupported response ref: ${value.$ref}`);
  }
  return resolved;
}

function schemaWithDefinitions(schema: Schema): Schema {
  const definitions: Record<string, Schema> = {};
  const visiting = new Set<string>();
  const rewrite = (value: unknown): unknown => {
    if (Array.isArray(value)) return value.map(rewrite);
    if (value === null || typeof value !== "object") return value;
    const object = value as Record<string, unknown>;
    const ref = object.$ref;
    if (typeof ref === "string") {
      const name = ref.replace("#/components/schemas/", "");
      if (ref !== `#/components/schemas/${name}` || !components[name]) {
        throw new Error(`Unsupported schema ref: ${ref}`);
      }
      if (!visiting.has(name) && !definitions[name]) {
        visiting.add(name);
        definitions[name] = rewrite(components[name]) as Schema;
        visiting.delete(name);
      }
      return {
        ...Object.fromEntries(
          Object.entries(object)
            .filter(([key]) => key !== "$ref")
            .map(([key, item]) => [key, rewrite(item)]),
        ),
        $ref: `#/$defs/${name}`,
      };
    }
    return Object.fromEntries(Object.entries(object).map(([key, item]) => [key, rewrite(item)]));
  };
  const rewritten = rewrite(schema) as Schema;
  return { ...rewritten, $defs: definitions };
}

for (const [path, operations] of Object.entries(contract.paths)) {
  for (const [method, operation] of Object.entries(operations)) {
    if (!methods.has(method)) continue;
    const body = requestBody(operation.requestBody);
    if (!body) continue;
    const schema = body.content?.["application/json"]?.schema;
    if (!schema) {
      // Binary CSV is bounded and validated at the streaming upload boundary.
      const csv = body.content?.["text/csv"]?.schema as { type?: string; format?: string } | undefined;
      if (csv?.type === "string" && csv.format === "binary") continue;
      throw new Error(`JSON request schema missing: ${method.toUpperCase()} ${path}`);
    }
    if (!operation.operationId || !/^[A-Za-z_$][A-Za-z0-9_$]*$/.test(operation.operationId)) {
      throw new Error(`Invalid operationId: ${method.toUpperCase()} ${path}`);
    }
    if (validators[operation.operationId]) throw new Error(`Duplicate operationId: ${operation.operationId}`);
    const schemaId = `https://camel.invalid/request/${operation.operationId}`;
    ajv.compile({
      ...schemaWithDefinitions(schema),
      $id: schemaId,
    });
    validators[operation.operationId] = schemaId;
    requestNames.push(operation.operationId);
  }
}

for (const [path, operations] of Object.entries(contract.paths)) {
  for (const [method, operation] of Object.entries(operations)) {
    if (!methods.has(method) && method !== "get") continue;
    if (!operation.operationId) throw new Error(`Missing operationId: ${method.toUpperCase()} ${path}`);
    for (const [status, response] of Object.entries(operation.responses ?? {})) {
      if (!/^2[0-9][0-9]$/.test(status)) continue;
      const schema = apiResponse(response).content?.["application/json"]?.schema;
      if (!schema) continue;
      const name = `${operation.operationId}_${status}`;
      if (validators[name]) throw new Error(`Duplicate response validator: ${name}`);
      const schemaId = `https://camel.invalid/response/${name}`;
      ajv.compile({ ...schemaWithDefinitions(schema), $id: schemaId });
      validators[name] = schemaId;
      responseNames.push({ key: `${operation.operationId}:${status}`, name });
    }
  }
}

const generated = standaloneCode(ajv, validators)
  .replaceAll('require("ajv/dist/runtime/ucs2length").default', "(ucs2lengthRuntime.default ?? ucs2lengthRuntime)")
  .replaceAll('require("ajv/dist/runtime/equal").default', "(equalRuntime.default ?? equalRuntime)")
  .replaceAll('require("ajv-formats/dist/formats").fullFormats', "ajvFormatsRuntime.fullFormats");
if (generated.includes("require("))
  throw new Error(
    `Standalone validator contains unhandled CommonJS dependencies: ${[...new Set(generated.match(/require\("[^"]+"\)(?:\.[A-Za-z.]+)?/g) ?? [])].join(", ")}`,
  );
const source =
  `// Generated from openapi/openapi.yaml by generate-request-validators.ts. Do not edit.\n` +
  `// @ts-nocheck\nimport ucs2lengthRuntime from "ajv/dist/runtime/ucs2length.js";\n` +
  `import equalRuntime from "ajv/dist/runtime/equal.js";\n` +
  `import ajvFormatsRuntime from "ajv-formats/dist/formats.js";\n${generated}\n` +
  `export const requestBodyValidators = {\n${requestNames.map((name) => `  ${JSON.stringify(name)}: ${name},`).join("\n")}\n};\n` +
  `export const responseBodyValidators = {\n${responseNames.map(({ key, name }) => `  ${JSON.stringify(key)}: ${name},`).join("\n")}\n};\n`;
const output = resolve(root, "backend/src/generated/request_validators.ts");
if (check) {
  if (readFileSync(output, "utf8") !== source) throw new Error("Generated request validators are not up-to-date");
} else writeFileSync(output, source);
