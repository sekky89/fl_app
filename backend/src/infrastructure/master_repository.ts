import type { Kysely } from "kysely";
import type { Database } from "../db/client.ts";
import type { MasterReply, MasterRepository, MasterResource, MasterRow } from "../application/master_usecases.ts";

type IdTable = Exclude<MasterResource["table"], "package_contents">;

export class KyselyMasterRepository implements MasterRepository {
  private readonly db: Kysely<Database>;
  constructor(db: Kysely<Database>) { this.db = db; }

  async find(resource: MasterResource, id: string): Promise<MasterRow | null> {
    if (resource.table === "package_contents") return null;
    const row = await this.db.selectFrom(resource.table as IdTable).selectAll().where("id", "=", id).executeTakeFirst();
    return row ?? null;
  }

  async list(resource: MasterResource, cursor: string | null, limit: number): Promise<MasterRow[]> {
    if (resource.table === "package_contents") {
      const [parent, child] = JSON.parse(cursor || '["",""]') as [string, string];
      return await this.db.selectFrom("package_contents").selectAll()
        .where((eb) => eb.or([
          eb("parent_product_id", ">", parent),
          eb.and([eb("parent_product_id", "=", parent), eb("child_product_id", ">", child)]),
        ])).orderBy("parent_product_id").orderBy("child_product_id").limit(limit).execute();
    }
    return await this.db.selectFrom(resource.table as IdTable).selectAll().where("id", ">", cursor ?? "")
      .orderBy("id").limit(limit).execute();
  }

  async roles(partyId: string): Promise<string[]> {
    return (await this.db.selectFrom("party_roles").select("role").where("party_id", "=", partyId).orderBy("role").execute()).map((row) => row.role);
  }

  async productScale(productId: string): Promise<number | null> {
    return (await this.db.selectFrom("products").select("quantity_scale").where("id", "=", productId).executeTakeFirst())?.quantity_scale ?? null;
  }

  async replay(key: string): Promise<{ fingerprint: string; reply: MasterReply } | null> {
    const row = await this.db.selectFrom("operation_records").select(["request_fingerprint", "result_json"])
      .where("idempotency_key", "=", key).executeTakeFirst();
    return row ? { fingerprint: row.request_fingerprint, reply: JSON.parse(row.result_json) as MasterReply } : null;
  }

  async exists(table: "parties" | "product_families" | "products" | "warehouses", id: string): Promise<boolean> {
    return !!await this.db.selectFrom(table).select("id").where("id", "=", id).executeTakeFirst();
  }

  async warehouseForParty(partyId: string): Promise<boolean> {
    return !!await this.db.selectFrom("warehouses").innerJoin("party_sites", "party_sites.id", "warehouses.operator_site_id")
      .select("warehouses.id").where("party_sites.party_id", "=", partyId).executeTakeFirst();
  }

  async warehouseForSite(siteId: string): Promise<boolean> {
    return !!await this.db.selectFrom("warehouses").select("id").where("operator_site_id", "=", siteId).executeTakeFirst();
  }

  async site(id: string): Promise<{ party_id: string; active: number } | null> {
    return await this.db.selectFrom("party_sites").select(["party_id", "active"]).where("id", "=", id).executeTakeFirst() ?? null;
  }

  async hasOwnOrganizationRole(partyId: string): Promise<boolean> {
    return !!await this.db.selectFrom("party_roles").select("role")
      .where("party_id", "=", partyId).where("role", "=", "own_organization").executeTakeFirst();
  }

  async location(id: string): Promise<{ id: string; warehouse_id: string; kind: string; parent_location_id: string | null } | null> {
    return await this.db.selectFrom("locations").select(["id", "warehouse_id", "kind", "parent_location_id"])
      .where("id", "=", id).executeTakeFirst() ?? null;
  }

  async hasLocationChild(id: string): Promise<boolean> {
    return !!await this.db.selectFrom("locations").select("id").where("parent_location_id", "=", id).executeTakeFirst();
  }

  async productIdentity(id: string): Promise<{ family_id: string; quantity_scale: number } | null> {
    return await this.db.selectFrom("products").select(["family_id", "quantity_scale"]).where("id", "=", id).executeTakeFirst() ?? null;
  }

  async packageEdges(): Promise<{ parent_product_id: string; child_product_id: string }[]> {
    return await this.db.selectFrom("package_contents").select(["parent_product_id", "child_product_id"]).execute();
  }

  async save(resource: MasterResource, id: string, input: Record<string, unknown>, values: Record<string, string | number | null>,
    roles: string[], priorRoles: string[], key: string, fingerprint: string, reply: MasterReply, create: boolean): Promise<void> {
    await this.db.transaction().execute(async (tx) => {
      await tx.insertInto("operation_records").values({
        operation_id: crypto.randomUUID(), idempotency_key: key, client_operation_id: key,
        request_fingerprint: fingerprint, result_json: JSON.stringify(reply),
      }).execute();
      const string = (name: string) => values[name] as string;
      const nullable = (name: string) => (values[name] ?? null) as string | null;
      const integer = (name: string) => values[name] as number;
      if (create) {
        switch (resource.table) {
          case "parties": await tx.insertInto("parties").values({ id, code: string("code"), name: string("name"), active: integer("active") }).execute(); break;
          case "party_sites": await tx.insertInto("party_sites").values({ id, party_id: string("party_id"), code: string("code"), name: string("name"), active: integer("active") }).execute(); break;
          case "product_families": await tx.insertInto("product_families").values({ id, code: string("code"), name: string("name"), active: integer("active") }).execute(); break;
          case "products": await tx.insertInto("products").values({ id, family_id: string("family_id"), code: string("code"), name: string("name"), package_kind: string("package_kind"), unit_label: string("unit_label"), quantity_scale: integer("quantity_scale"), active: integer("active") }).execute(); break;
          case "product_identifiers": await tx.insertInto("product_identifiers").values({ id, product_id: string("product_id"), scheme: string("scheme"), code: string("code"), scope_party_id: nullable("scope_party_id") }).execute(); break;
          case "package_contents": await tx.insertInto("package_contents").values({ parent_product_id: string("parent_product_id"), child_product_id: string("child_product_id"), contained_quantity_atoms: integer("contained_quantity_atoms") }).execute(); break;
          case "warehouses": await tx.insertInto("warehouses").values({ id, operator_site_id: string("operator_site_id"), code: string("code"), name: string("name"), active: integer("active") }).execute(); break;
          case "locations": await tx.insertInto("locations").values({ id, warehouse_id: string("warehouse_id"), parent_location_id: nullable("parent_location_id"), code: string("code"), name: string("name"), kind: string("kind"), active: integer("active") }).execute(); break;
          case "lots": await tx.insertInto("lots").values({ id, product_family_id: string("product_family_id"), code: string("code"), expires_on: nullable("expires_on"), active: integer("active") }).execute(); break;
        }
      } else if (Object.keys(values).length > 0) {
        switch (resource.table) {
          case "parties": await tx.updateTable("parties").set({ ...(values.code !== undefined ? { code: string("code") } : {}), ...(values.name !== undefined ? { name: string("name") } : {}), ...(values.active !== undefined ? { active: integer("active") } : {}) }).where("id", "=", id).execute(); break;
          case "party_sites": await tx.updateTable("party_sites").set({ ...(values.party_id !== undefined ? { party_id: string("party_id") } : {}), ...(values.code !== undefined ? { code: string("code") } : {}), ...(values.name !== undefined ? { name: string("name") } : {}), ...(values.active !== undefined ? { active: integer("active") } : {}) }).where("id", "=", id).execute(); break;
          case "product_families": await tx.updateTable("product_families").set({ ...(values.code !== undefined ? { code: string("code") } : {}), ...(values.name !== undefined ? { name: string("name") } : {}), ...(values.active !== undefined ? { active: integer("active") } : {}) }).where("id", "=", id).execute(); break;
          case "products": await tx.updateTable("products").set({ ...(values.family_id !== undefined ? { family_id: string("family_id") } : {}), ...(values.code !== undefined ? { code: string("code") } : {}), ...(values.name !== undefined ? { name: string("name") } : {}), ...(values.package_kind !== undefined ? { package_kind: string("package_kind") } : {}), ...(values.unit_label !== undefined ? { unit_label: string("unit_label") } : {}), ...(values.quantity_scale !== undefined ? { quantity_scale: integer("quantity_scale") } : {}), ...(values.active !== undefined ? { active: integer("active") } : {}) }).where("id", "=", id).execute(); break;
          case "product_identifiers": await tx.updateTable("product_identifiers").set({ ...(values.product_id !== undefined ? { product_id: string("product_id") } : {}), ...(values.scheme !== undefined ? { scheme: string("scheme") } : {}), ...(values.code !== undefined ? { code: string("code") } : {}), ...(values.scope_party_id !== undefined ? { scope_party_id: nullable("scope_party_id") } : {}) }).where("id", "=", id).execute(); break;
          case "package_contents": throw Error("package_contents is immutable");
          case "warehouses": await tx.updateTable("warehouses").set({ ...(values.operator_site_id !== undefined ? { operator_site_id: string("operator_site_id") } : {}), ...(values.code !== undefined ? { code: string("code") } : {}), ...(values.name !== undefined ? { name: string("name") } : {}), ...(values.active !== undefined ? { active: integer("active") } : {}) }).where("id", "=", id).execute(); break;
          case "locations": await tx.updateTable("locations").set({ ...(values.warehouse_id !== undefined ? { warehouse_id: string("warehouse_id") } : {}), ...(values.parent_location_id !== undefined ? { parent_location_id: nullable("parent_location_id") } : {}), ...(values.code !== undefined ? { code: string("code") } : {}), ...(values.name !== undefined ? { name: string("name") } : {}), ...(values.kind !== undefined ? { kind: string("kind") } : {}), ...(values.active !== undefined ? { active: integer("active") } : {}) }).where("id", "=", id).execute(); break;
          case "lots": await tx.updateTable("lots").set({ ...(values.product_family_id !== undefined ? { product_family_id: string("product_family_id") } : {}), ...(values.code !== undefined ? { code: string("code") } : {}), ...(values.expires_on !== undefined ? { expires_on: nullable("expires_on") } : {}), ...(values.active !== undefined ? { active: integer("active") } : {}) }).where("id", "=", id).execute(); break;
        }
      }
      if (resource.table === "parties" && "roles" in input) {
        for (const role of priorRoles.filter((role) => !roles.includes(role)))
          await tx.deleteFrom("party_roles").where("party_id", "=", id).where("role", "=", role).execute();
        for (const role of roles.filter((role) => !priorRoles.includes(role)))
          await tx.insertInto("party_roles").values({ party_id: id, role }).execute();
      }
    });
  }
}
