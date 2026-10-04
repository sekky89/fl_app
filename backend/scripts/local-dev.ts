import { spawn } from "node:child_process";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

function localPort(value: string | undefined): number {
  if (!value) throw new Error("API_BASE_URL is required");
  const url = new URL(value);
  if (
    url.protocol !== "http:" ||
    !["localhost", "127.0.0.1"].includes(url.hostname) ||
    !url.port ||
    url.pathname !== "/" ||
    url.username ||
    url.password ||
    url.search ||
    url.hash
  ) {
    throw new Error("API_BASE_URL must be an http://localhost:<port> origin");
  }
  const port = Number(url.port);
  if (!Number.isInteger(port) || port < 1 || port > 65535) {
    throw new Error("API_BASE_URL has an invalid port");
  }
  return port;
}

const backendDir = join(dirname(fileURLToPath(import.meta.url)), "..");
const cfPath = join(backendDir, "node_modules", ".bin", "cf");
const port = localPort(process.env.API_BASE_URL);
const required = ["AUTH0_DOMAIN", "AUTH0_AUDIENCE", "TENANT_A_ORG_ID", "TENANT_B_ORG_ID"] as const;
for (const name of required) {
  if (!process.env[name]?.trim()) throw new Error(`${name} is required`);
}
const child = spawn(
  cfPath,
  [
    "dev", "--port", String(port),
  ],
  { cwd: backendDir, env: process.env, stdio: "inherit" },
);

for (const signal of ["SIGINT", "SIGTERM"] as const) {
  process.on(signal, () => child.kill(signal));
}
child.on("error", (error) => {
  console.error(`Could not start Cloudflare CLI: ${error.message}`);
  process.exitCode = 1;
});
child.on("exit", (code, signal) => {
  process.exitCode = signal ? 128 : (code ?? 1);
});
