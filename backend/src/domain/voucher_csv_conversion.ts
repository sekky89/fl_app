import type { BusinessId } from "./business_identity.ts";
import type { VoucherCsvTargetField } from "./voucher_csv_mapping.ts";
import { validateVoucherOffices, type VoucherOperation } from "./voucher_validation.ts";

export interface CsvImportRecord {
  readonly recordNumber: number;
  readonly voucherType: string;
  readonly values: Readonly<Record<VoucherCsvTargetField, string | null>>;
}
export interface ConvertedCsvDetail {
  readonly importKey: string;
  readonly recordNumber: number;
  readonly itemVariantId: number;
  readonly packageQuantity: number;
  readonly looseQuantity: number;
  readonly unitsPerPackage: number;
  /** Decimal text survives conversion; NUMERIC storage determines persisted precision. */
  readonly unitWeight: string | null;
  readonly transactionLineNumber: number;
  readonly logisticsStockTypeCode: "DC" | "TC1" | "TC2";
}
export interface ConvertedCsvVoucher {
  readonly importKey: string;
  readonly voucherType: VoucherOperation;
  readonly plannedShipmentDate: string | null;
  readonly plannedReceiptDate: string | null;
  readonly plannedWorkDate: string | null;
  readonly deliveryFromOfficeId: number | null;
  readonly deliveryToOfficeId: number | null;
  readonly finalDeliveryToOfficeId: number | null;
  readonly remarks: string | null;
  readonly details: ConvertedCsvDetail[];
}
export interface ConvertedCsvTransaction {
  readonly importKey: string;
  readonly voucherNumber: string;
  readonly vouchers: ConvertedCsvVoucher[];
}
export interface VoucherCsvImportPlan {
  readonly transactions: readonly ConvertedCsvTransaction[];
  readonly recordCount: number;
}
export type VoucherCsvConversionResult = { readonly kind: "accepted"; readonly plan: VoucherCsvImportPlan }
  | { readonly kind: "rejected"; readonly code: string; readonly recordNumber: number | null; readonly field?: string };

class ConversionError extends Error {
  readonly code: string;
  readonly recordNumber: number;
  readonly field: string;
  constructor(code: string, recordNumber: number, field: string) {
    super(code);
    this.code = code;
    this.recordNumber = recordNumber;
    this.field = field;
  }
}
const operations: readonly string[] = ["receipt", "shipment", "putaway", "picking"];

/** Converts exact mapped cells, groups by explicit keys, and rejects contradictory headers or lines. */
export function convertVoucherCsv(records: readonly CsvImportRecord[], ownOfficeId: number | null): VoucherCsvConversionResult {
  if (records.length === 0) return { kind: "rejected", code: "csv.empty_file", recordNumber: null };
  const transactions = new Map<string, ConvertedCsvTransaction>();
  try {
    for (const record of records) {
      const read = (field: VoucherCsvTargetField) => record.values[field];
      const required = (field: VoucherCsvTargetField) => {
        const value = read(field);
        if (value === null || value === "" || !value.trim()) throw new ConversionError("csv.required_field", record.recordNumber, field);
        return value;
      };
      const integer = (field: VoucherCsvTargetField, minimum: number, optional = false): number | null => {
        const value = read(field);
        if (optional && (value === null || value === "")) return null;
        if (value === null || !/^\d+$/.test(value) || !Number.isSafeInteger(Number(value)) || Number(value) < minimum)
          throw new ConversionError("csv.invalid_integer", record.recordNumber, field);
        return Number(value);
      };
      const date = (field: VoucherCsvTargetField) => {
        const value = read(field);
        if (value === null || value === "") return null;
        if (!/^\d{4}-\d{2}-\d{2}$/.test(value) || !Number.isFinite(Date.parse(value)) || new Date(value).toISOString().slice(0, 10) !== value)
          throw new ConversionError("csv.invalid_date", record.recordNumber, field);
        return value;
      };
      if (!operations.includes(record.voucherType)) throw new ConversionError("csv.unsupported_voucher_type", record.recordNumber, "voucherType");
      const voucherType = record.voucherType as VoucherOperation;
      const voucherNumber = required("transaction.voucherNumber");
      const transactionKey = read("transaction.importKey") || voucherNumber;
      const voucherKey = read("voucher.importKey") || voucherType;
      const logisticsCode = required("detail.logisticsStockTypeCode");
      if (!["DC", "TC1", "TC2"].includes(logisticsCode)) throw new ConversionError("csv.invalid_logistics_stock_type", record.recordNumber, "detail.logisticsStockTypeCode");
      const weight = read("detail.unitWeight");
      if (weight !== null && weight !== "" && (!/^\d+(?:\.\d+)?$/.test(weight) || !Number.isFinite(Number(weight))))
        throw new ConversionError("csv.invalid_weight", record.recordNumber, "detail.unitWeight");
      const line = integer("detail.transactionLineNumber", 1)!;
      const detail: ConvertedCsvDetail = { importKey: read("detail.importKey") || String(line), recordNumber: record.recordNumber,
        itemVariantId: integer("detail.itemVariantId", 1)!, packageQuantity: integer("detail.packageQuantity", 0)!,
        looseQuantity: integer("detail.looseQuantity", 0)!, unitsPerPackage: integer("detail.unitsPerPackage", 1)!,
        unitWeight: weight === "" ? null : weight, transactionLineNumber: line, logisticsStockTypeCode: logisticsCode as "DC" | "TC1" | "TC2" };
      if (!Number.isSafeInteger(detail.packageQuantity * detail.unitsPerPackage + detail.looseQuantity)) {
        throw new ConversionError("csv.invalid_integer", record.recordNumber, "detail.packageQuantity");
      }
      const voucher: ConvertedCsvVoucher = { importKey: voucherKey, voucherType,
        plannedShipmentDate: date("voucher.plannedShipmentDate"), plannedReceiptDate: date("voucher.plannedReceiptDate"), plannedWorkDate: date("voucher.plannedWorkDate"),
        deliveryFromOfficeId: integer("voucher.deliveryFromOfficeId", 1, true) ?? (voucherType === "shipment" ? ownOfficeId : null),
        deliveryToOfficeId: integer("voucher.deliveryToOfficeId", 1, true) ?? (voucherType === "receipt" ? ownOfficeId : null),
        finalDeliveryToOfficeId: integer("voucher.finalDeliveryToOfficeId", 1, true), remarks: read("voucher.remarks") || null, details: [] };
      const own = ownOfficeId ?? (voucherType === "receipt" ? voucher.deliveryToOfficeId : voucherType === "shipment" ? voucher.deliveryFromOfficeId : null);
      if (own === null && (voucherType === "receipt" || voucherType === "shipment")) throw new ConversionError("csv.own_office_required", record.recordNumber, "voucherType");
      const issues = validateVoucherOffices({ operation: voucherType,
        ownOfficeId: own as BusinessId<"org_office"> | null, accompaniesReceiptOrShipment: false,
        voucher: {
          deliveryFromOfficeId: voucher.deliveryFromOfficeId as BusinessId<"org_office"> | null,
          deliveryToOfficeId: voucher.deliveryToOfficeId as BusinessId<"org_office"> | null } });
      if (issues[0]) throw new ConversionError("csv.invalid_voucher_offices", record.recordNumber, issues[0]);
      let transaction = transactions.get(transactionKey);
      if (!transaction) { transaction = { importKey: transactionKey, voucherNumber, vouchers: [] }; transactions.set(transactionKey, transaction); }
      else if (transaction.voucherNumber !== voucherNumber) throw new ConversionError("csv.inconsistent_transaction", record.recordNumber, "transaction.voucherNumber");
      const existing = transaction.vouchers.find((candidate) => candidate.importKey === voucherKey);
      if (existing) {
        if (JSON.stringify({ ...existing, details: [] }) !== JSON.stringify(voucher)) throw new ConversionError("csv.inconsistent_voucher", record.recordNumber, "voucher.importKey");
        if (existing.details.some((candidate) => candidate.importKey === detail.importKey || candidate.transactionLineNumber === line))
          throw new ConversionError("csv.duplicate_detail", record.recordNumber, "detail.transactionLineNumber");
        existing.details.push(detail);
      } else { voucher.details.push(detail); transaction.vouchers.push(voucher); }
    }
    return { kind: "accepted", plan: { transactions: [...transactions.values()], recordCount: records.length } };
  } catch (error) {
    if (!(error instanceof ConversionError)) throw error;
    return { kind: "rejected", code: error.code, recordNumber: error.recordNumber, field: error.field };
  }
}
