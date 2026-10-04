import { sql } from "drizzle-orm";
import { check, foreignKey, index, integer, primaryKey, sqliteTable, text, uniqueIndex } from "drizzle-orm/sqlite-core";

// A tenant has its own D1 database. IDs below are tenant-local; an Auth0
// organization ID is not a party, site, stock owner, or warehouse ID.
export const parties = sqliteTable("parties", {
  id: text("id").primaryKey(),
  code: text("code").notNull().unique(),
  name: text("name").notNull(),
  active: integer("active").notNull().default(1),
}, (t) => [check("parties_active_check", sql`${t.active} in (0, 1)`)]);

export const partyRoles = sqliteTable("party_roles", {
  partyId: text("party_id").notNull().references(() => parties.id),
  role: text("role").notNull(),
}, (t) => [
  primaryKey({ columns: [t.partyId, t.role] }),
  check("party_roles_role_check", sql`${t.role} in ('own_organization', 'stock_owner', 'supplier', 'customer')`),
]);

export const partySites = sqliteTable("party_sites", {
  id: text("id").primaryKey(),
  partyId: text("party_id").notNull().references(() => parties.id),
  code: text("code").notNull(),
  name: text("name").notNull(),
  active: integer("active").notNull().default(1),
}, (t) => [
  uniqueIndex("party_sites_party_code_unique").on(t.partyId, t.code),
  check("party_sites_active_check", sql`${t.active} in (0, 1)`),
]);

export const warehouses = sqliteTable("warehouses", {
  id: text("id").primaryKey(),
  operatorSiteId: text("operator_site_id").notNull().references(() => partySites.id),
  code: text("code").notNull().unique(),
  name: text("name").notNull(),
  active: integer("active").notNull().default(1),
}, (t) => [
  index("warehouses_operator_site_idx").on(t.operatorSiteId),
  check("warehouses_active_check", sql`${t.active} in (0, 1)`),
]);

export const locations = sqliteTable("locations", {
  id: text("id").primaryKey(),
  warehouseId: text("warehouse_id").notNull().references(() => warehouses.id),
  parentLocationId: text("parent_location_id"),
  code: text("code").notNull(),
  name: text("name").notNull(),
  kind: text("kind").notNull(),
  active: integer("active").notNull().default(1),
}, (t) => [
  uniqueIndex("locations_warehouse_code_unique").on(t.warehouseId, t.code),
  index("locations_parent_idx").on(t.parentLocationId),
  foreignKey({ columns: [t.parentLocationId], foreignColumns: [t.id] }),
  check("locations_kind_check", sql`${t.kind} in ('group', 'stock')`),
  check("locations_active_check", sql`${t.active} in (0, 1)`),
  check("locations_not_self_parent_check", sql`${t.parentLocationId} is null or ${t.parentLocationId} <> ${t.id}`),
]);

export const productFamilies = sqliteTable("product_families", {
  id: text("id").primaryKey(),
  code: text("code").notNull().unique(),
  name: text("name").notNull(),
  active: integer("active").notNull().default(1),
}, (t) => [check("product_families_active_check", sql`${t.active} in (0, 1)`)]);

// Each independently countable package or finer variant has a product ID.
// quantity_scale is the decimal precision of its integer quantity_atoms.
export const products = sqliteTable("products", {
  id: text("id").primaryKey(),
  familyId: text("family_id").notNull().references(() => productFamilies.id),
  code: text("code").notNull().unique(),
  name: text("name").notNull(),
  packageKind: text("package_kind").notNull(),
  unitLabel: text("unit_label").notNull(),
  quantityScale: integer("quantity_scale").notNull().default(0),
  active: integer("active").notNull().default(1),
}, (t) => [
  index("products_family_idx").on(t.familyId),
  check("products_scale_check", sql`${t.quantityScale} between 0 and 6`),
  check("products_active_check", sql`${t.active} in (0, 1)`),
]);

export const productIdentifiers = sqliteTable("product_identifiers", {
  id: text("id").primaryKey(),
  productId: text("product_id").notNull().references(() => products.id),
  scheme: text("scheme").notNull(),
  code: text("code").notNull(),
  scopePartyId: text("scope_party_id").references(() => parties.id),
}, (t) => [
  index("product_identifiers_product_idx").on(t.productId),
  uniqueIndex("product_identifiers_global_unique").on(t.scheme, t.code).where(sql`${t.scopePartyId} is null`),
  uniqueIndex("product_identifiers_scoped_unique").on(t.scheme, t.code, t.scopePartyId).where(sql`${t.scopePartyId} is not null`),
]);

export const packageContents = sqliteTable("package_contents", {
  parentProductId: text("parent_product_id").notNull().references(() => products.id),
  childProductId: text("child_product_id").notNull().references(() => products.id),
  // Child atoms contained by one parent unit. Historical conversions record
  // the ratio used, so later master changes never reinterpret past postings.
  containedQuantityAtoms: integer("contained_quantity_atoms").notNull(),
}, (t) => [
  primaryKey({ columns: [t.parentProductId, t.childProductId] }),
  check("package_contents_positive_check", sql`${t.containedQuantityAtoms} > 0`),
  check("package_contents_not_self_check", sql`${t.parentProductId} <> ${t.childProductId}`),
]);

export const lots = sqliteTable("lots", {
  id: text("id").primaryKey(),
  productFamilyId: text("product_family_id").notNull().references(() => productFamilies.id),
  code: text("code").notNull(),
  expiresOn: text("expires_on"),
  active: integer("active").notNull().default(1),
}, (t) => [
  uniqueIndex("lots_family_code_unique").on(t.productFamilyId, t.code),
  check("lots_active_check", sql`${t.active} in (0, 1)`),
]);

export const businessDocuments = sqliteTable("business_documents", {
  id: text("id").primaryKey(),
  type: text("type").notNull(),
  issuerSiteId: text("issuer_site_id").references(() => partySites.id),
  counterpartySiteId: text("counterparty_site_id").references(() => partySites.id),
  status: text("status").notNull(),
}, (t) => [
  check("business_documents_type_check", sql`${t.type} in ('receipt', 'shipment')`),
  check("business_documents_status_check", sql`${t.status} in ('draft', 'issued')`),
]);

export const businessDocumentLines = sqliteTable("business_document_lines", {
  id: text("id").primaryKey(),
  documentId: text("document_id").notNull().references(() => businessDocuments.id),
  lineNo: integer("line_no").notNull(),
  ownerPartyId: text("owner_party_id").notNull().references(() => parties.id),
  productId: text("product_id").notNull().references(() => products.id),
  quantityAtoms: integer("quantity_atoms").notNull(),
}, (t) => [
  uniqueIndex("business_document_lines_number_unique").on(t.documentId, t.lineNo),
  check("business_document_lines_number_check", sql`${t.lineNo} > 0`),
  check("business_document_lines_quantity_check", sql`${t.quantityAtoms} > 0`),
]);

export const warehouseWorks = sqliteTable("warehouse_works", {
  id: text("id").primaryKey(),
  type: text("type").notNull(),
  status: text("status").notNull(),
}, (t) => [
  check("warehouse_works_type_check", sql`${t.type} in ('receipt', 'shipment', 'transfer')`),
  check("warehouse_works_status_check", sql`${t.status} in ('draft', 'released', 'completed')`),
]);

export const warehouseWorkLines = sqliteTable("warehouse_work_lines", {
  id: text("id").primaryKey(),
  workId: text("work_id").notNull().references(() => warehouseWorks.id),
  lineNo: integer("line_no").notNull(),
  ownerPartyId: text("owner_party_id").notNull().references(() => parties.id),
  productId: text("product_id").notNull().references(() => products.id),
  lotId: text("lot_id").references(() => lots.id),
  sourceLocationId: text("source_location_id").references(() => locations.id),
  destinationLocationId: text("destination_location_id").references(() => locations.id),
  plannedQuantityAtoms: integer("planned_quantity_atoms").notNull(),
}, (t) => [
  uniqueIndex("warehouse_work_lines_number_unique").on(t.workId, t.lineNo),
  check("warehouse_work_lines_number_check", sql`${t.lineNo} > 0`),
  check("warehouse_work_lines_quantity_check", sql`${t.plannedQuantityAtoms} > 0`),
]);

export const workAllocations = sqliteTable("work_allocations", {
  documentLineId: text("document_line_id").notNull().references(() => businessDocumentLines.id),
  workLineId: text("work_line_id").notNull().references(() => warehouseWorkLines.id),
  allocatedQuantityAtoms: integer("allocated_quantity_atoms").notNull(),
}, (t) => [
  primaryKey({ columns: [t.documentLineId, t.workLineId] }),
  uniqueIndex("work_allocations_work_line_unique").on(t.workLineId),
  check("work_allocations_quantity_check", sql`${t.allocatedQuantityAtoms} > 0`),
]);

export const workResults = sqliteTable("work_results", {
  id: text("id").primaryKey(),
  workLineId: text("work_line_id").notNull().references(() => warehouseWorkLines.id),
  quantityAtoms: integer("quantity_atoms").notNull(),
  performedAt: text("performed_at").notNull(),
}, (t) => [
  index("work_results_work_line_idx").on(t.workLineId),
  check("work_results_quantity_check", sql`${t.quantityAtoms} > 0`),
]);

export const inventoryCounts = sqliteTable("inventory_counts", {
  id: text("id").primaryKey(),
  warehouseId: text("warehouse_id").notNull().references(() => warehouses.id),
  scopeLocationId: text("scope_location_id").references(() => locations.id),
  status: text("status").notNull(),
  openedAt: text("opened_at").notNull(),
  approvedAt: text("approved_at"),
}, (t) => [index("inventory_counts_warehouse_idx").on(t.warehouseId)]);

export const inventoryCountLines = sqliteTable("inventory_count_lines", {
  id: text("id").primaryKey(),
  countId: text("count_id").notNull().references(() => inventoryCounts.id),
  ownerPartyId: text("owner_party_id").notNull().references(() => parties.id),
  productId: text("product_id").notNull().references(() => products.id),
  lotId: text("lot_id").references(() => lots.id),
  locationId: text("location_id").notNull().references(() => locations.id),
  // NULL is uncounted; zero is an explicit count of zero.
  countedQuantityAtoms: integer("counted_quantity_atoms"),
  baselinePostingSequence: integer("baseline_posting_sequence").notNull(),
  baselineQuantityAtoms: integer("baseline_quantity_atoms").notNull(),
  version: integer("version").notNull().default(1),
}, (t) => [
  index("inventory_count_lines_count_idx").on(t.countId),
  uniqueIndex("inventory_count_lines_unlotted_stock_key_unique")
    .on(t.countId, t.ownerPartyId, t.productId, t.locationId)
    .where(sql`${t.lotId} is null`),
  uniqueIndex("inventory_count_lines_lotted_stock_key_unique")
    .on(t.countId, t.ownerPartyId, t.productId, t.locationId, t.lotId)
    .where(sql`${t.lotId} is not null`),
  check("inventory_count_lines_quantity_check", sql`${t.countedQuantityAtoms} is null or ${t.countedQuantityAtoms} >= 0`),
  check("inventory_count_lines_version_check", sql`${t.version} > 0`),
  check("inventory_count_lines_baseline_check", sql`${t.baselinePostingSequence} >= 0`),
]);

// A posting is append-only. Its sequence is the authoritative local ordering.
// A source result/count session can lead to at most one posting, independent of
// the transport-level idempotency key.
export const stockPostings = sqliteTable("stock_postings", {
  postingSequence: integer("posting_sequence").primaryKey({ autoIncrement: true }),
  id: text("id").notNull().unique(),
  postingType: text("posting_type").notNull(),
  // The operation result is retained for one day; the posting audit ID persists.
  operationId: text("operation_id").notNull(),
  clientOperationId: text("client_operation_id").notNull(),
  conversionParentProductId: text("conversion_parent_product_id"),
  conversionChildProductId: text("conversion_child_product_id"),
  conversionChildAtomsPerParentUnit: integer("conversion_child_atoms_per_parent_unit"),
  conversionParentQuantityScale: integer("conversion_parent_quantity_scale"),
  sourceWorkResultId: text("source_work_result_id").references(() => workResults.id),
  sourceCountId: text("source_count_id").references(() => inventoryCounts.id),
  reversesPostingId: text("reverses_posting_id"),
  postedAt: text("posted_at").notNull(),
}, (t) => [
  uniqueIndex("stock_postings_operation_unique").on(t.operationId),
  uniqueIndex("stock_postings_work_result_unique").on(t.sourceWorkResultId),
  uniqueIndex("stock_postings_count_unique").on(t.sourceCountId),
  uniqueIndex("stock_postings_reversal_unique").on(t.reversesPostingId),
  check("stock_postings_conversion_snapshot_check", sql`
    (${t.postingType} = 'package_conversion'
      AND ${t.conversionParentProductId} IS NOT NULL
      AND ${t.conversionChildProductId} IS NOT NULL
      AND ${t.conversionParentProductId} <> ${t.conversionChildProductId}
      AND ${t.conversionChildAtomsPerParentUnit} IS NOT NULL
      AND ${t.conversionChildAtomsPerParentUnit} > 0
      AND ${t.conversionParentQuantityScale} IS NOT NULL
      AND ${t.conversionParentQuantityScale} BETWEEN 0 AND 6)
    OR (${t.postingType} <> 'package_conversion'
      AND ${t.conversionParentProductId} IS NULL
      AND ${t.conversionChildProductId} IS NULL
      AND ${t.conversionChildAtomsPerParentUnit} IS NULL
      AND ${t.conversionParentQuantityScale} IS NULL)
  `),
  foreignKey({ columns: [t.reversesPostingId], foreignColumns: [t.id] }),
]);

export const stockPostingLines = sqliteTable("stock_posting_lines", {
  postingId: text("posting_id").notNull().references(() => stockPostings.id),
  lineNo: integer("line_no").notNull(),
  accountKind: text("account_kind").notNull(),
  ownerPartyId: text("owner_party_id").notNull().references(() => parties.id),
  productId: text("product_id").notNull().references(() => products.id),
  lotId: text("lot_id").references(() => lots.id),
  locationId: text("location_id").references(() => locations.id),
  quantityAtoms: integer("quantity_atoms").notNull(),
}, (t) => [
  primaryKey({ columns: [t.postingId, t.lineNo] }),
  index("stock_posting_lines_stock_key_idx").on(t.accountKind, t.ownerPartyId, t.productId, t.locationId, t.lotId),
  check("stock_posting_lines_account_check", sql`(${t.accountKind} = 'location' and ${t.locationId} is not null) or (${t.accountKind} in ('external', 'adjustment') and ${t.locationId} is null)`),
  check("stock_posting_lines_nonzero_check", sql`${t.quantityAtoms} <> 0`),
]);

// Neutral fixture for checking schema-to-query types and D1 value conversion.
export const probeRecords = sqliteTable("probe_records", {
  id: text("id").primaryKey(),
  label: text("label").notNull(),
  enabled: integer("enabled").notNull(),
  note: text("note"),
});

// A completed action is retained so retries with the same key return one result.
export const operationRecords = sqliteTable("operation_records", {
  operationId: text("operation_id").primaryKey(),
  idempotencyKey: text("idempotency_key").notNull().unique(),
  clientOperationId: text("client_operation_id").notNull().unique(),
  requestFingerprint: text("request_fingerprint").notNull(),
  resultJson: text("result_json").notNull(),
  // Insert trigger stamps this for every repository without duplicating clock logic.
  createdAt: integer("created_at").notNull().default(0),
}, (t) => [index("operation_records_created_at_idx").on(t.createdAt)]);
