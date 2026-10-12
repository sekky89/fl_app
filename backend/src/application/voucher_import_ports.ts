import type { VoucherCsvRoutingDefinition } from "../domain/voucher_csv_routing.ts";
import type { VoucherImportPlan } from "../domain/voucher_import.ts";

export interface AcceptedRequest {
  readonly kind: "accepted";
  readonly id: number;
  readonly key: string;
  readonly fingerprint: string;
  readonly ownerToken: string;
}
export type RequestAdmission = AcceptedRequest
  | Readonly<{ kind: "processing" }>
  | Readonly<{ kind: "conflict" }>
  | Readonly<{ kind: "expired" }>
  | Readonly<{ kind: "completed"; status: number; body: unknown }>;

export interface SelectedCsvSetting {
  readonly id: number;
  readonly orgId: number;
  readonly orgOfficeId: number | null;
  readonly definition: VoucherCsvRoutingDefinition;
}

/** Persistence implementations keep admission and atomic commit outside application. */
export interface VoucherImportPorts {
  admit(key: string, fingerprint: string, expiresAt: number): Promise<RequestAdmission>;
  loadCsvSetting(id: number): Promise<SelectedCsvSetting | null>;
  fail(claim: AcceptedRequest, status: number, code: string): Promise<void>;
  create(claim: AcceptedRequest, plan: VoucherImportPlan, objectKey: string, setting: SelectedCsvSetting): Promise<unknown>;
}
