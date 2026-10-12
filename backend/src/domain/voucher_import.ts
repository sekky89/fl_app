/** File format remains opaque until an import adapter is selected. */
export interface VoucherImportInput {
  readonly fileName: string;
  readonly csvSettingId: number;
  readonly voucherType: string;
  readonly sourceFormat: string | null;
}
export type VoucherImportPlan = Readonly<VoucherImportInput & { state: "pending_upload" }>;

export class VoucherImportService {
  plan(input: VoucherImportInput): VoucherImportPlan | null {
    if (!Number.isSafeInteger(input.csvSettingId) || input.csvSettingId < 1 || !input.voucherType.trim()) return null;
    if (!input.fileName.trim() || input.fileName.length > 255 || (input.sourceFormat !== null && (!input.sourceFormat.trim() || input.sourceFormat.length > 64))) return null;
    if (input.sourceFormat !== null && input.sourceFormat !== "csv") return null;
    return { ...input, sourceFormat: "csv", state: "pending_upload" };
  }
}
