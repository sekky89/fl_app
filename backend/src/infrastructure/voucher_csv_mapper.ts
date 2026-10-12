import {
  VOUCHER_CSV_TARGET_FIELDS, VoucherCsvMappingService,
  type VoucherCsvMappingValidation, type VoucherCsvTargetField,
} from "../domain/voucher_csv_mapping.ts";
import { readVoucherCsv, type VoucherCsvReadResult, type VoucherCsvRecord } from "./voucher_csv_reader.ts";

export interface MappedVoucherCsvRecord {
  /** Original parsed record number, including skipped records. */
  readonly recordNumber: number;
  /** Unmapped fields are null; configured cells retain exact raw text, including empty strings. */
  readonly values: Readonly<Record<VoucherCsvTargetField, string | null>>;
}
export type VoucherCsvMappingResult =
  | Readonly<{ kind: "accepted"; records: readonly MappedVoucherCsvRecord[] }>
  | Extract<VoucherCsvMappingValidation, { kind: "rejected" }>
  | Extract<VoucherCsvReadResult, { kind: "rejected" }>
  | Readonly<{
    kind: "rejected"; code: "csv.missing_column"; recordNumber: number;
    columnNumber: number; targetField: VoucherCsvTargetField;
  }>;

/** Applies column settings only; decoding, grouping, ID resolution and value conversion are separate. */
export function mapVoucherCsv(decodedText: string, definition: unknown, maxRecordSize: number): VoucherCsvMappingResult {
  const validated = new VoucherCsvMappingService().validate(definition);
  if (validated.kind === "rejected") return validated;
  const read = readVoucherCsv(decodedText, maxRecordSize);
  if (read.kind === "rejected") return read;
  return mapVoucherCsvRecords(read.records.slice(validated.definition.skipRecords), validated.definition);
}

/** Maps already parsed data records without parsing or applying the header skip again. */
export function mapVoucherCsvRecords(recordsToMap: readonly VoucherCsvRecord[], definition: unknown): VoucherCsvMappingResult {
  const validated = new VoucherCsvMappingService().validate(definition);
  if (validated.kind === "rejected") return validated;
  const records: MappedVoucherCsvRecord[] = [];
  for (const record of recordsToMap) {
    const values = Object.fromEntries(VOUCHER_CSV_TARGET_FIELDS.map((field) => [field, null])) as Record<VoucherCsvTargetField, string | null>;
    for (const column of validated.definition.columns) {
      const cell = record.cells[column.columnNumber - 1];
      if (cell === undefined) {
        return { kind: "rejected", code: "csv.missing_column", recordNumber: record.recordNumber,
          columnNumber: column.columnNumber, targetField: column.targetField };
      }
      values[column.targetField] = cell;
    }
    records.push(Object.freeze({ recordNumber: record.recordNumber, values: Object.freeze(values) }));
  }
  return { kind: "accepted", records: Object.freeze(records) };
}
