import { D1Dialect } from "@notsplol/kysely-d1";
import type { Kyselify } from "drizzle-orm/kysely";
import { Kysely } from "kysely";
import {
  businessDocumentLines, businessDocuments, inventoryCountLines, inventoryCounts,
  locations, lots, operationRecords, packageContents, parties, partyRoles,
  partySites, probeRecords, productFamilies, productIdentifiers, products,
  stockPostingLines, stockPostings, warehouseWorkLines, warehouseWorks,
  warehouses, workAllocations, workResults,
} from "./schema.ts";

const tables = {
  parties, party_roles: partyRoles, party_sites: partySites, warehouses, locations,
  product_families: productFamilies, products, product_identifiers: productIdentifiers,
  package_contents: packageContents, lots, business_documents: businessDocuments,
  business_document_lines: businessDocumentLines, warehouse_works: warehouseWorks,
  warehouse_work_lines: warehouseWorkLines, work_allocations: workAllocations,
  work_results: workResults, inventory_counts: inventoryCounts,
  inventory_count_lines: inventoryCountLines, stock_postings: stockPostings,
  stock_posting_lines: stockPostingLines, probe_records: probeRecords,
  operation_records: operationRecords,
} as const;

// A table key must match the actual Drizzle SQL table name at compile time.
type NamesMatch<T extends { [K in keyof T]: { _: { name: K } } }> = T;
export type CheckedTables = NamesMatch<typeof tables>;
export type Database = { [Name in keyof CheckedTables]: Kyselify<CheckedTables[Name]> };

export function createDatabase(binding: D1Database): Kysely<Database> {
  return new Kysely<Database>({ dialect: new D1Dialect({ database: binding }) });
}
