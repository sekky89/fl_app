import {
  VoucherCsvMappingService, type VoucherCsvColumnMapping, type VoucherCsvMappingIssue,
} from "./voucher_csv_mapping.ts";

export interface VoucherCsvTypeMapping {
  /** Voucher type selected for the whole file; never read from a CSV cell. */
  readonly voucherType: string;
  readonly columns: readonly VoucherCsvColumnMapping[];
}
export interface VoucherCsvRoutingDefinition {
  readonly code: string;
  readonly name: string;
  readonly skipRecords: number;
  readonly mappings: readonly VoucherCsvTypeMapping[];
}
export type VoucherCsvRoutingIssue =
  | "invalid_definition" | "invalid_mappings" | "invalid_voucher_type"
  | "duplicate_voucher_type" | "invalid_mapping";
export type VoucherCsvRoutingValidation =
  | Readonly<{ kind: "accepted"; definition: VoucherCsvRoutingDefinition }>
  | Readonly<{
    kind: "rejected"; code: "csv.invalid_routing"; issue: VoucherCsvRoutingIssue;
    mappingIndex: number | null; mappingIssue?: VoucherCsvMappingIssue;
  }>;

/** Validates a selected organization's/office's setting; scope selection belongs to the caller. */
export class VoucherCsvRoutingService {
  validate(input: unknown): VoucherCsvRoutingValidation {
    if (!isObject(input)) return reject("invalid_definition");
    const service = new VoucherCsvMappingService();
    const header = service.validate({ code: input.code, name: input.name, skipRecords: input.skipRecords, columns: [] });
    if (header.kind === "rejected") return { ...reject("invalid_mapping"), mappingIssue: header.issue };
    if (!Array.isArray(input.mappings)) return reject("invalid_mappings");
    const mappings: VoucherCsvTypeMapping[] = [];
    const types = new Set<string>();
    for (const [index, mapping] of input.mappings.entries()) {
      if (!isObject(mapping)) return reject("invalid_mapping", index);
      if (typeof mapping.voucherType !== "string" || !mapping.voucherType.trim()) return reject("invalid_voucher_type", index);
      if (types.has(mapping.voucherType)) return reject("duplicate_voucher_type", index);
      types.add(mapping.voucherType);
      const validated = service.validate({ ...header.definition, columns: mapping.columns });
      if (validated.kind === "rejected") return { ...reject("invalid_mapping", index), mappingIssue: validated.issue };
      mappings.push(Object.freeze({ voucherType: mapping.voucherType, columns: validated.definition.columns }));
    }
    return { kind: "accepted", definition: Object.freeze({ code: header.definition.code, name: header.definition.name,
      skipRecords: header.definition.skipRecords, mappings: Object.freeze(mappings) }) };
  }
}

function isObject(value: unknown): value is Record<string, unknown> {
  return value !== null && typeof value === "object" && !Array.isArray(value);
}
function reject(issue: VoucherCsvRoutingIssue, mappingIndex: number | null = null): Extract<VoucherCsvRoutingValidation, { kind: "rejected" }> {
  return { kind: "rejected", code: "csv.invalid_routing", issue, mappingIndex };
}
