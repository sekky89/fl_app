import { spawnSync } from "node:child_process";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const backendDir = join(dirname(fileURLToPath(import.meta.url)), "..");
const wranglerPath = join(backendDir, "node_modules", "wrangler", "bin", "wrangler.js");
const examples = [
  ["TENANT_A_DB", "record-a", "Tenant A record"],
  ["TENANT_B_DB", "record-b", "Tenant B record"],
] as const;

for (const [binding, id, label] of examples) {
  const sql = `INSERT OR IGNORE INTO probe_records (id, label, enabled, note) VALUES ('${id}', '${label}', 1, NULL)`;
  const child = spawnSync(
    "node",
    [wranglerPath, "d1", "execute", binding, "--local", "--command", sql],
    { cwd: backendDir, env: process.env, stdio: "inherit" },
  );
  if (child.status !== 0) throw new Error(`Could not seed ${binding}`);
}
