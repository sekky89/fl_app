import { VoucherCsvRoutingService, type VoucherCsvRoutingDefinition } from "../domain/voucher_csv_routing.ts";
import { IDEMPOTENCY_WINDOW_MS, idempotencyKeyError, issuedAtFromKey } from "./idempotency_window.ts";
import type { CsvImportSettingPorts } from "./csv_import_setting_ports.ts";
import type { AcceptedRequest } from "./voucher_import_ports.ts";

export interface CsvSettingActionResult { readonly status: number; readonly body: unknown; readonly retryable?: boolean; }

function canonicalDefinition(definition: VoucherCsvRoutingDefinition): unknown {
  return { code: definition.code, name: definition.name, skipRecords: definition.skipRecords,
    mappings: [...definition.mappings].sort((a, b) => a.voucherType < b.voucherType ? -1 : a.voucherType > b.voucherType ? 1 : 0)
      .map((mapping) => ({ voucherType: mapping.voucherType, columns: [...mapping.columns].sort((a, b) => a.targetField < b.targetField ? -1 : a.targetField > b.targetField ? 1 : 0) })) };
}
async function admit(
  ports: CsvImportSettingPorts, subject: string, key: string, method: string, path: string, input: unknown,
): Promise<AcceptedRequest | CsvSettingActionResult> {
  const keyError = idempotencyKeyError(key);
  if (keyError) return { status: keyError === "request.expired_idempotency_key" ? 410 : 400, body: { code: keyError } };
  const digest = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(JSON.stringify([subject, method, path, input])));
  const fingerprint = Array.from(new Uint8Array(digest), (byte) => byte.toString(16).padStart(2, "0")).join("");
  const receipt = await ports.admit(key, fingerprint, issuedAtFromKey(key)! + IDEMPOTENCY_WINDOW_MS);
  if (receipt.kind === "accepted") return receipt;
  if (receipt.kind === "completed") return { status: receipt.status, body: receipt.body };
  if (receipt.kind === "expired") return { status: 410, body: { code: "request.expired_idempotency_key" } };
  return { status: 409, body: { code: receipt.kind === "processing" ? "request.in_progress" : "request.idempotency_conflict" }, retryable: receipt.kind === "processing" };
}

export async function createCsvImportSetting(
  ports: CsvImportSettingPorts, subject: string, key: string, orgId: number, orgOfficeId: number | null, input: unknown,
): Promise<CsvSettingActionResult> {
  const validated = new VoucherCsvRoutingService().validate(input);
  if (validated.kind !== "accepted") return { status: 400, body: { code: "csv.invalid_setting" } };
  const receipt = await admit(ports, subject, key, "POST", "/v1/csv-import-settings", [orgId, orgOfficeId, canonicalDefinition(validated.definition)]);
  if ("status" in receipt) return receipt;
  try {
    if (!await ports.validateScope(orgId, orgOfficeId)) {
      await ports.fail(receipt, 400, "csv.setting_scope_invalid");
      return { status: 400, body: { code: "csv.setting_scope_invalid" } };
    }
    return await ports.create(receipt, orgId, orgOfficeId, validated.definition);
  } catch (error) {
    await ports.releaseUncompleted(receipt);
    throw error;
  }
}

export async function updateCsvImportSetting(
  ports: CsvImportSettingPorts, subject: string, key: string, settingId: number, expectedVersion: number, input: unknown,
): Promise<CsvSettingActionResult> {
  const validated = new VoucherCsvRoutingService().validate(input);
  if (validated.kind !== "accepted") return { status: 400, body: { code: "csv.invalid_setting" } };
  const receipt = await admit(ports, subject, key, "PUT", `/v1/csv-import-settings/${settingId}`, [expectedVersion, canonicalDefinition(validated.definition)]);
  if ("status" in receipt) return receipt;
  try {
    if (!await ports.find(settingId)) {
      await ports.fail(receipt, 404, "csv.setting_not_found");
      return { status: 404, body: { code: "csv.setting_not_found" } };
    }
    return await ports.update(receipt, settingId, expectedVersion, validated.definition);
  } catch (error) {
    await ports.releaseUncompleted(receipt);
    throw error;
  }
}
