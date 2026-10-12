import type { VoucherCsvRoutingDefinition } from "../domain/voucher_csv_routing.ts";
import type { AcceptedRequest, RequestAdmission } from "./voucher_import_ports.ts";

export interface CsvImportSettingView extends VoucherCsvRoutingDefinition {
  readonly settingId: number;
  readonly orgId: number;
  readonly orgOfficeId: number | null;
  readonly version: number;
  readonly createdAt: string;
  readonly updatedAt: string;
}
export interface CsvSettingMutationResult {
  readonly status: number;
  readonly body: CsvImportSettingView | Readonly<{ code: string }>;
}
export interface CsvImportSettingPorts {
  admit(key: string, fingerprint: string, expiresAt: number): Promise<RequestAdmission>;
  fail(claim: AcceptedRequest, status: number, code: string): Promise<void>;
  releaseUncompleted(claim: AcceptedRequest): Promise<void>;
  validateScope(orgId: number, orgOfficeId: number | null): Promise<boolean>;
  find(id: number): Promise<CsvImportSettingView | null>;
  create(claim: AcceptedRequest, orgId: number, orgOfficeId: number | null, definition: VoucherCsvRoutingDefinition): Promise<CsvSettingMutationResult>;
  update(claim: AcceptedRequest, settingId: number, expectedVersion: number, definition: VoucherCsvRoutingDefinition): Promise<CsvSettingMutationResult>;
}
