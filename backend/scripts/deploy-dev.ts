import { spawnSync } from "node:child_process";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const backendDir = join(dirname(fileURLToPath(import.meta.url)), "..");
const cf = join(backendDir, "node_modules", ".bin", "cf");
const required = ["CLOUDFLARE_ACCOUNT_ID", "CLOUDFLARE_API_TOKEN", "WORKER_NAME",
  "TENANT_A_DB_ID", "TENANT_B_DB_ID", "TENANT_A_DB_NAME", "TENANT_B_DB_NAME",
  "AUTH0_DOMAIN", "AUTH0_AUDIENCE", "TENANT_A_ORG_ID", "TENANT_B_ORG_ID",
  "VOUCHER_IMPORT_BUCKET_NAME", "VOUCHER_IMPORT_QUEUE_NAME", "VOUCHER_IMPORT_DLQ_NAME"];
for (const key of required) {
  if (!process.env[key]?.trim()) throw new Error(`${key} is required`);
}
for (const key of ["TENANT_A_DB_ID", "TENANT_B_DB_ID"]) {
  const id = process.env[key]!;
  if (!/^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/.test(id)
    || id.startsWith("00000000-")) throw new Error(`${key} must identify a real dev D1 database`);
}
if (process.env.WORKER_NAME !== "fl-app-backend-dev") throw new Error("Unexpected dev Worker name");
function run(args: string[]): void {
  const result = spawnSync(cf, args, { cwd: backendDir, env: process.env, stdio: "inherit" });
  if (result.error) throw result.error;
  if (result.status !== 0) process.exit(result.status ?? 1);
}
run(["deploy", "--mode", "dev", "--dry-run"]);
if (process.argv[2] === "plan") process.exit(0);
if (process.argv[2] !== "apply") throw new Error("Expected plan or apply");
for (const key of ["TENANT_A_DB_ID", "TENANT_B_DB_ID"]) {
  run(["d1", "migrations", "apply", process.env[key]!, "--dir", "drizzle"]);
}
run(["deploy", "--mode", "dev"]);
