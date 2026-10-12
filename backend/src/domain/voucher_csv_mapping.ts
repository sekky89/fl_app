/** Semantic import fields only; table names and arbitrary persisted columns are not accepted. */
export const VOUCHER_CSV_TARGET_FIELDS = [
  "transaction.voucherNumber",
  "voucher.plannedShipmentDate", "voucher.plannedReceiptDate", "voucher.plannedWorkDate",
  "voucher.deliveryFromOfficeId", "voucher.deliveryToOfficeId", "voucher.finalDeliveryToOfficeId",
  "voucher.remarks", "detail.itemVariantId", "detail.packageQuantity", "detail.looseQuantity",
  "detail.unitsPerPackage", "detail.unitWeight", "detail.transactionLineNumber",
  "detail.logisticsStockTypeCode", "transaction.importKey", "voucher.importKey", "detail.importKey",
] as const;

export type VoucherCsvTargetField = typeof VOUCHER_CSV_TARGET_FIELDS[number];
export interface VoucherCsvColumnMapping {
  /** One-based column position in each CSV record. */
  readonly columnNumber: number;
  readonly targetField: VoucherCsvTargetField;
}
export interface VoucherCsvMappingDefinition {
  readonly code: string;
  readonly name: string;
  /** Number of parsed records to skip before mapping; no header interpretation. */
  readonly skipRecords: number;
  readonly columns: readonly VoucherCsvColumnMapping[];
}

export type VoucherCsvMappingIssue =
  | "invalid_definition" | "invalid_code" | "invalid_name" | "invalid_skip_records"
  | "invalid_columns" | "invalid_column_number" | "unsupported_target_field" | "duplicate_target_field";
export type VoucherCsvMappingValidation =
  | Readonly<{ kind: "accepted"; definition: VoucherCsvMappingDefinition }>
  | Readonly<{ kind: "rejected"; code: "csv.invalid_mapping"; issue: VoucherCsvMappingIssue; mappingIndex: number | null }>;

/** Validates persisted or caller-supplied settings and snapshots their agreed fields. */
export class VoucherCsvMappingService {
  validate(input: unknown): VoucherCsvMappingValidation {
    if (!isObject(input)) return reject("invalid_definition");
    if (typeof input.code !== "string" || !input.code.trim()) return reject("invalid_code");
    if (typeof input.name !== "string" || !input.name.trim()) return reject("invalid_name");
    if (!Number.isSafeInteger(input.skipRecords) || (input.skipRecords as number) < 0) return reject("invalid_skip_records");
    if (!Array.isArray(input.columns)) return reject("invalid_columns");
    const columns: VoucherCsvColumnMapping[] = [];
    const targets = new Set<string>();
    for (const [index, column] of input.columns.entries()) {
      if (!isObject(column)) return reject("invalid_columns", index);
      if (!Number.isSafeInteger(column.columnNumber) || (column.columnNumber as number) < 1) return reject("invalid_column_number", index);
      if (typeof column.targetField !== "string" || !allowedTarget(column.targetField)) return reject("unsupported_target_field", index);
      if (targets.has(column.targetField)) return reject("duplicate_target_field", index);
      targets.add(column.targetField);
      columns.push(Object.freeze({ columnNumber: column.columnNumber as number, targetField: column.targetField }));
    }
    return { kind: "accepted", definition: Object.freeze({
      code: input.code, name: input.name, skipRecords: input.skipRecords as number, columns: Object.freeze(columns),
    }) };
  }
}

function isObject(input: unknown): input is Record<string, unknown> {
  return input !== null && typeof input === "object" && !Array.isArray(input);
}
function allowedTarget(value: string): value is VoucherCsvTargetField {
  return VOUCHER_CSV_TARGET_FIELDS.some((field) => field === value);
}
function reject(issue: VoucherCsvMappingIssue, mappingIndex: number | null = null): VoucherCsvMappingValidation {
  return { kind: "rejected", code: "csv.invalid_mapping", issue, mappingIndex };
}
