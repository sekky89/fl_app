import { VoucherCsvRoutingService, type VoucherCsvRoutingValidation } from "../domain/voucher_csv_routing.ts";
import { mapVoucherCsvRecords, type MappedVoucherCsvRecord, type VoucherCsvMappingResult } from "./voucher_csv_mapper.ts";
import { readVoucherCsv, type VoucherCsvReadResult } from "./voucher_csv_reader.ts";

export interface RoutedVoucherCsvRecord extends MappedVoucherCsvRecord {
  readonly voucherType: string;
}
export type VoucherCsvRoutingResult =
  | Readonly<{ kind: "accepted"; records: readonly RoutedVoucherCsvRecord[] }>
  | Extract<VoucherCsvRoutingValidation, { kind: "rejected" }>
  | Extract<VoucherCsvMappingResult, { kind: "rejected" }>
  | Extract<VoucherCsvReadResult, { kind: "rejected" }>
  | Readonly<{ kind: "rejected"; code: "csv.mapping_not_found"; voucherType: string }>;

/** Selects the whole file's mapping, parses once, and skips the setting's leading records once. */
export function routeVoucherCsv(
  decodedText: string, definition: unknown, voucherType: string, maxRecordSize: number,
): VoucherCsvRoutingResult {
  const validated = new VoucherCsvRoutingService().validate(definition);
  if (validated.kind === "rejected") return validated;
  const mapping = validated.definition.mappings.find((candidate) => candidate.voucherType === voucherType);
  if (!mapping) return { kind: "rejected", code: "csv.mapping_not_found", voucherType };
  const read = readVoucherCsv(decodedText, maxRecordSize);
  if (read.kind === "rejected") return read;
  const mapped = mapVoucherCsvRecords(read.records.slice(validated.definition.skipRecords), {
    code: validated.definition.code, name: validated.definition.name, skipRecords: 0, columns: mapping.columns,
  });
  if (mapped.kind === "rejected") return mapped;
  return { kind: "accepted", records: Object.freeze(mapped.records.map((record) =>
    Object.freeze({ ...record, voucherType: mapping.voucherType }))) };
}
