import { spawnSync } from "node:child_process";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const backendDir = join(dirname(fileURLToPath(import.meta.url)), "..");
const wranglerPath = join(backendDir, "node_modules", "wrangler", "bin", "wrangler.js");
const examples = [
  ["TENANT_A_DB", "record-a", "Tenant A record"],
  ["TENANT_B_DB", "record-b", "Tenant B record"],
] as const;

type SeedRow = Readonly<Record<string, string | number | null>> & { readonly id: number };
type MasterSeed = { readonly table: string; readonly rows: readonly SeedRow[] };

// Explicit IDs belong only to these local fixtures; normal writes use DB-generated IDs.
// ID-only masters intentionally receive no invented business attributes.
const masters: readonly MasterSeed[] = [
  { table: "m_orgs", rows: [{ id: 1, code: "SEED_ORG", name: "検証用組織" }] },
  { table: "m_org_offices", rows: [{ id: 1, org_id: 1, code: "SEED_OFFICE", name: "検証用事業所" }] },
  { table: "m_users", rows: [{ id: 1, org_id: 1 }] },
  { table: "m_user_org_relations", rows: [{ id: 1, org_id: 1, user_id: 1 }] },
  { table: "m_code_types", rows: [
    { id: 1, code: "SEED_ROOT", name: "検証用親区分", parent_code_type_id: null },
    { id: 2, code: "SEED_CHILD", name: "検証用子区分", parent_code_type_id: 1 },
  ] },
  { table: "m_codes", rows: [{ id: 1, code_type_id: 2, code: "SEED_CODE", name: "検証用コード" }] },
  { table: "m_quantity_units", rows: [
    { id: 1, code: "SEED_PIECE", name: "個" },
    { id: 2, code: "SEED_CASE", name: "ケース" },
  ] },
  { table: "m_item_categories", rows: [{ id: 1 }] },
  { table: "m_items", rows: [
    { id: 1, code: "SEED_FIXED_ITEM", item_category_id: 1, weight_type: "fixed" },
    { id: 2, code: "SEED_VARIABLE_ITEM", item_category_id: 1, weight_type: "variable" },
  ] },
  { table: "m_item_packages", rows: [
    { id: 1, item_id: 1, package_unit_id: 2, package_quantity: 10, content_unit_id: 1,
      jan_code: null, itf_code: null, gtin: null },
    { id: 2, item_id: 2, package_unit_id: 1, package_quantity: 1, content_unit_id: 1,
      jan_code: null, itf_code: null, gtin: null },
  ] },
  { table: "m_item_variants", rows: [
    { id: 1, item_package_id: 1, origin: "検証用産地", specification: "検証用規格" },
    { id: 2, item_package_id: 2, origin: null, specification: null },
  ] },
  { table: "m_location_groups", rows: [{ id: 1 }] },
  { table: "m_locations", rows: [
    { id: 1, name: "検証用ロケーション", parent_location_id: null },
    { id: 2, name: null, parent_location_id: 1 },
  ] },
  { table: "m_stock_statuses", rows: [{ id: 1 }] },
  { table: "m_logistics_stock_types", rows: [
    { id: 1, code: "TC1", name: "TC1" },
    { id: 2, code: "TC2", name: "TC2" },
    { id: 3, code: "DC", name: "DC" },
  ] },
];

function literal(value: string | number | null): string {
  if (value === null) return "NULL";
  return typeof value === "number" ? String(value) : "'" + value.replaceAll("'", "''") + "'";
}

function execute(binding: string, sql: string): Record<string, unknown>[] {
  const child = spawnSync("node",
    [wranglerPath, "d1", "execute", binding, "--local", "--json", "--command", sql],
    { cwd: backendDir, env: process.env, encoding: "utf8" },
  );
  if (child.error || child.status !== 0) {
    throw new Error(`D1 command failed for ${binding}: ${child.error?.message ?? (child.stderr || child.stdout)}`);
  }
  const batches = JSON.parse(child.stdout) as { success: boolean; results: Record<string, unknown>[] }[];
  if (!Array.isArray(batches) || batches.some((batch) => batch.success !== true)) {
    throw new Error(`D1 returned an unsuccessful result for ${binding}`);
  }
  return batches.flatMap((batch) => batch.results);
}

const readSql = masters.map(({ table, rows }) => {
  const keys = Object.keys(rows[0]!).concat("deleted_at");
  const jsonFields = keys.flatMap((key) => [literal(key), key]).join(", ");
  const codes = rows.filter((row) => typeof row.code === "string").map((row) => literal(row.code!));
  const codeFilter = codes.length ? ` OR code IN (${codes.join(", ")})` : "";
  return `SELECT ${literal(table)} AS table_name, id, json_object(${jsonFields}) AS data FROM ${table} WHERE id IN (${rows.map((row) => row.id).join(", ")})${codeFilter}`;
}).join("; ");

function verify(binding: string, complete: boolean): void {
  const records = execute(binding, readSql);
  for (const record of records) {
    const seed = masters.find((master) => master.table === record.table_name)?.rows.find((row) => row.id === record.id);
    const actual = JSON.parse(String(record.data)) as Record<string, unknown>;
    if (!seed || actual.deleted_at !== null || Object.entries(seed).some(([key, value]) => actual[key] !== value)) {
      throw new Error(`Seed collision in ${binding}/${record.table_name}/${record.id}; existing data was not overwritten`);
    }
  }
  const expected = masters.reduce((count, master) => count + master.rows.length, 0);
  if (complete && records.length !== expected) throw new Error(`Incomplete master seed in ${binding}`);
}

// Check both databases before writing either one.
for (const [binding] of examples) verify(binding, false);

for (const [binding, id, label] of examples) {
  const statements = masters.flatMap(({ table, rows }) => rows.map((row) => {
    const values = { ...row, deleted_at: null };
    return `INSERT INTO ${table} (${Object.keys(values).join(", ")}) SELECT ${Object.values(values).map(literal).join(", ")} WHERE NOT EXISTS (SELECT 1 FROM ${table} WHERE id = ${row.id})`;
  }));
  statements.push(`INSERT OR IGNORE INTO probe_records (id, label, enabled, note) VALUES (${literal(id)}, ${literal(label)}, 1, NULL)`);
  execute(binding, statements.join("; "));
  verify(binding, true);
  console.log(`${binding}: verified ${masters.length} master tables; transaction tables were not seeded`);
}
