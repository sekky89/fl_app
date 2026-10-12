import { planLogisticsWork, planLogisticsStockEffects, validateLogisticsResult } from "../domain/logistics_execution.ts";
import type { LogisticsPorts, LogisticsCommand, LogisticsActionResult } from "./logistics_ports.ts";
import { IDEMPOTENCY_WINDOW_MS, idempotencyKeyError, issuedAtFromKey } from "./idempotency_window.ts";
import type { Tc2SortingMethod } from "../domain/logistics_flow.ts";

function canonical(input: unknown): unknown {
  if (Array.isArray(input)) return input.map(canonical);
  if (input && typeof input === "object") return Object.fromEntries(Object.entries(input).sort(([a], [b]) => a.localeCompare(b)).map(([key, value]) => [key, canonical(value)]));
  return input;
}
export async function updateLogistics(ports: LogisticsPorts, subject: string, key: string, method: string, path: string,
  input: LogisticsCommand | { readonly kind: "plan_input"; readonly voucherDetailId: number; readonly sortingMethod?: Tc2SortingMethod; readonly upstreamWorkOrderId?: number }): Promise<LogisticsActionResult> {
  const keyError = idempotencyKeyError(key);
  if (keyError) return { status: keyError === "request.expired_idempotency_key" ? 410 : 400, body: { code: keyError } };
  const digest = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(JSON.stringify([subject, method, path, canonical(input)])));
  const fingerprint = Array.from(new Uint8Array(digest), (byte) => byte.toString(16).padStart(2, "0")).join("");
  const claim = await ports.admit(key, fingerprint, issuedAtFromKey(key)! + IDEMPOTENCY_WINDOW_MS);
  if (claim.kind === "completed") return { status: claim.status, body: claim.body };
  if (claim.kind === "expired") return { status: 410, body: { code: "request.expired_idempotency_key" } };
  if (claim.kind !== "accepted") return { status: 409, body: { code: claim.kind === "processing" ? "request.in_progress" : "request.idempotency_conflict" }, retryable: claim.kind === "processing" };
  const reject = async (status: number, code: string) => { await ports.fail(claim, status, code); return { status, body: { code } }; };
  let command: LogisticsCommand;
  if (input.kind === "plan_input") {
    const detail = await ports.findDetail(input.voucherDetailId);
    if (!detail) return reject(404, "logistics.detail_not_found");
    const plan = planLogisticsWork(detail, input.sortingMethod, input.upstreamWorkOrderId);
    if (!plan) return reject(400, "logistics.invalid_plan");
    command = { kind: "plan", plan };
  } else command = input;
  if (command.kind === "execute") {
    const code = validateLogisticsResult(command.input);
    if (code) return reject(400, code);
    return ports.mutate(claim, { ...command, effects: planLogisticsStockEffects(command.input) });
  }
  if ((command.kind === "reserve" || command.kind === "change_reservation" || command.kind === "record_count")
    && (!Number.isSafeInteger(command.quantity) || command.quantity < (command.kind === "record_count" ? 0 : 1))) return reject(400, "logistics.invalid_quantity");
  return ports.mutate(claim, command);
}
