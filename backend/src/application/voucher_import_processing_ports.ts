import type { CsvImportRecord, VoucherCsvImportPlan } from "../domain/voucher_csv_conversion.ts";

export interface VoucherImportProcessingClaim {
  readonly id: number;
  readonly ownerToken: string;
  readonly orgId: number;
  readonly orgOfficeId: number | null;
  readonly voucherType: string;
}
export type VoucherImportProcessingAdmission = { readonly kind: "claimed"; readonly job: VoucherImportProcessingClaim }
  | { readonly kind: "busy" | "ignored" } | { readonly kind: "rejected"; readonly code: string };
export interface VoucherImportProcessingPorts {
  claim(jobId: number, objectKey: string, ownerToken: string, now: number, leaseExpiresAt: number): Promise<VoucherImportProcessingAdmission>;
  map(jobId: number, objectKey: string, decodedText: string): Promise<{ readonly kind: "accepted"; readonly records: readonly CsvImportRecord[] }
    | { readonly kind: "rejected"; readonly code: string }>;
  validateReferences(plan: VoucherCsvImportPlan, orgId: number, orgOfficeId: number | null): Promise<string | null>;
  commit(job: VoucherImportProcessingClaim, plan: VoucherCsvImportPlan): Promise<boolean>;
  fail(job: VoucherImportProcessingClaim, code: string): Promise<boolean>;
}
