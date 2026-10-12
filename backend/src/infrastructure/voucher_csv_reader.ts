import { CsvError, parse } from "csv-parse/browser/esm/sync";

/** Raw CSV records; header names and voucher mapping belong to the format adapter. */
export interface VoucherCsvRecord {
  readonly recordNumber: number;
  readonly cells: readonly string[];
}

export type VoucherCsvReadResult =
  | Readonly<{ kind: "accepted"; records: readonly VoucherCsvRecord[] }>
  | Readonly<{ kind: "rejected"; code: "csv.invalid_syntax"; parserCode: string; recordNumber: number | null }>;

/** Reads decoded text without assuming external column names or byte encoding. */
export function readVoucherCsv(text: string, maxRecordSize: number): VoucherCsvReadResult {
  if (!Number.isSafeInteger(maxRecordSize) || maxRecordSize < 1) {
    throw new RangeError("CSV record size limit must be a positive safe integer");
  }
  const records: VoucherCsvRecord[] = [];
  try {
    parse(text, {
      bom: true, columns: false, cast: false, trim: false,
      skip_empty_lines: true, relax_column_count: false,
      max_record_size: maxRecordSize,
      on_record(cells) {
        records.push(Object.freeze({
          recordNumber: records.length + 1,
          cells: Object.freeze([...cells]),
        }));
        return cells;
      },
    });
    return { kind: "accepted", records: Object.freeze(records) };
  } catch (error) {
    if (!(error instanceof CsvError)) throw error;
    return { kind: "rejected", code: "csv.invalid_syntax", parserCode: error.code,
      recordNumber: typeof error.records === "number" ? error.records + 1 : null };
  }
}
