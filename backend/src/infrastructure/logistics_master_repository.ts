import type { Kysely } from "kysely";
import type { Database } from "../db/client.ts";

/** Display choices remain tenant-local and exclude logically deleted master rows. */
export async function loadLogisticsMasters(database: Kysely<Database>) {
  const [organizations, offices, itemVariants, locations, lots, stockStatuses] = await Promise.all([
    database.selectFrom("m_orgs").select(["id", "code", "name"]).where("deleted_at", "is", null).orderBy("id").execute(),
    database.selectFrom("m_org_offices").innerJoin("m_orgs", "m_orgs.id", "m_org_offices.org_id")
      .select(["m_org_offices.id", "m_org_offices.org_id as orgId", "m_org_offices.code", "m_org_offices.name"])
      .where("m_org_offices.deleted_at", "is", null).where("m_orgs.deleted_at", "is", null).orderBy("m_org_offices.id").execute(),
    database.selectFrom("m_item_variants as variant").innerJoin("m_item_packages as package", "package.id", "variant.item_package_id")
      .innerJoin("m_items as item", "item.id", "package.item_id")
      .select(["variant.id", "item.code as itemCode", "variant.origin", "variant.specification", "package.package_quantity as packageQuantity"])
      .where("variant.deleted_at", "is", null).where("package.deleted_at", "is", null).where("item.deleted_at", "is", null).orderBy("variant.id").execute(),
    database.selectFrom("m_locations").select(["id", "name"]).where("deleted_at", "is", null).orderBy("id").execute(),
    database.selectFrom("t_lots").select(["id", "name"]).orderBy("id").execute(),
    database.selectFrom("m_stock_statuses").select("id").where("deleted_at", "is", null).orderBy("id").execute(),
  ]);
  return { organizations, offices, itemVariants, locations, lots, stockStatuses };
}
