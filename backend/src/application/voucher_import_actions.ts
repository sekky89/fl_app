import { VoucherImportService, type VoucherImportInput } from "../domain/voucher_import.ts";
import { IDEMPOTENCY_WINDOW_MS, idempotencyKeyError, issuedAtFromKey } from "./idempotency_window.ts";
import type { VoucherImportPorts } from "./voucher_import_ports.ts";

export async function startVoucherImport(
  ports: VoucherImportPorts, subject: string, organizationId: string,
  key: string, input: VoucherImportInput,
): Promise<{ status: number; body: unknown; retryable?: boolean }> {
  const keyError = idempotencyKeyError(key);
  if (keyError) return { status: keyError === "request.expired_idempotency_key" ? 410 : 400, body: { code: keyError } };
  const expiresAt = issuedAtFromKey(key)! + IDEMPOTENCY_WINDOW_MS;
  const plan = new VoucherImportService().plan(input);
  if (!plan) return { status: 400, body: { code: "request.invalid_import_metadata" } };
  const canonical = JSON.stringify([subject, "POST", "/v1/voucher-imports/jobs", plan.fileName, plan.sourceFormat, plan.csvSettingId, plan.voucherType]);
  const digest = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(canonical));
  const fingerprint = Array.from(new Uint8Array(digest), (byte) => byte.toString(16).padStart(2, "0")).join("");
  const claim = await ports.admit(key, fingerprint, expiresAt);
  if (claim.kind === "completed") return { status: claim.status, body: claim.body };
  if (claim.kind === "expired") return { status: 410, body: { code: "request.expired_idempotency_key" } };
  if (claim.kind === "conflict") return { status: 409, body: { code: "request.idempotency_conflict" } };
  if (claim.kind === "processing") return { status: 409, body: { code: "request.in_progress" }, retryable: true };
  const setting = await ports.loadCsvSetting(input.csvSettingId);
  const code = !setting ? "csv.setting_not_found"
    : !setting.definition.mappings.some((mapping) => mapping.voucherType === input.voucherType) ? "csv.mapping_not_found" : null;
  if (code || !setting) {
    const status = code === "csv.setting_not_found" ? 404 : 400;
    await ports.fail(claim, status, code!);
    return { status, body: { code } };
  }
  const objectKey = `voucher-imports/${encodeURIComponent(organizationId)}/org-${setting.orgId}/${setting.orgOfficeId === null ? "common" : `office-${setting.orgOfficeId}`}/${encodeURIComponent(input.voucherType)}/${key}.csv`;
  const body = await ports.create(claim, plan, objectKey, setting);
  return { status: 201, body };
}
