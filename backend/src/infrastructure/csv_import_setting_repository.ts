import type { Kysely } from "kysely";
import type { Database } from "../db/client.ts";
import type { SelectedCsvSetting } from "../application/voucher_import_ports.ts";
import { VoucherCsvRoutingService } from "../domain/voucher_csv_routing.ts";

/** One joined read snapshots the setting and every mapping consistently. */
export async function findCsvImportSetting(database: Kysely<Database>, id: number): Promise<SelectedCsvSetting | null> {
  const rows = await database.selectFrom("s_csv_import_settings as s")
    .leftJoin("s_csv_import_mappings as m", "m.setting_id", "s.id")
    .leftJoin("s_csv_import_mapping_columns as c", "c.mapping_id", "m.id")
    .select(["s.id", "s.org_id", "s.org_office_id", "s.code", "s.name", "s.skip_records", "m.id as mapping_id", "m.voucher_type", "c.column_number", "c.target_field"])
    .where("s.id", "=", id).orderBy("m.id").orderBy("c.id").execute();
  const first = rows[0];
  if (!first) return null;
  const mappings = new Map<number, { voucherType: string; columns: { columnNumber: number; targetField: string }[] }>();
  for (const row of rows) {
    if (row.mapping_id === null || row.voucher_type === null) continue;
    let mapping = mappings.get(row.mapping_id);
    if (!mapping) { mapping = { voucherType: row.voucher_type, columns: [] }; mappings.set(row.mapping_id, mapping); }
    if (row.column_number !== null && row.target_field !== null) mapping.columns.push({ columnNumber: row.column_number, targetField: row.target_field });
  }
  const validated = new VoucherCsvRoutingService().validate({ code: first.code, name: first.name, skipRecords: first.skip_records, mappings: [...mappings.values()] });
  if (validated.kind !== "accepted") throw Error("Stored CSV setting is invalid");
  return { id: first.id, orgId: first.org_id, orgOfficeId: first.org_office_id, definition: validated.definition };
}
