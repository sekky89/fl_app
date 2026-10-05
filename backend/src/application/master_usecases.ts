export type MasterTable = "parties" | "party_sites" | "product_families" | "products" |
  "product_identifiers" | "package_contents" | "warehouses" | "locations" | "lots";
export type MasterField = { column: string; kind: "string" | "boolean" | "integer" | "nullableString" | "date" | "roleArray" | "positiveDecimal"; max?: number };
export type MasterResource = {
  path: string; table: MasterTable; idField?: string; columns: Record<string, MasterField>;
  required: string[];
};
export type MasterRow = Record<string, unknown>;
export type MasterReply = { status: number; body: unknown };
export type MasterList = { items: Record<string, unknown>[]; hasMore: boolean; nextCursor?: string };

export interface MasterRepository {
  find(resource: MasterResource, id: string): Promise<MasterRow | null>;
  list(resource: MasterResource, cursor: string | null, limit: number): Promise<MasterRow[]>;
  roles(partyId: string): Promise<string[]>;
  productScale(productId: string): Promise<number | null>;
  replay(key: string): Promise<{ fingerprint: string; reply: MasterReply } | null>;
  save(resource: MasterResource, id: string, input: Record<string, unknown>, values: Record<string, string | number | null>, roles: string[], priorRoles: string[], key: string, fingerprint: string, reply: MasterReply, create: boolean): Promise<void>;
  exists(table: "parties" | "product_families" | "products" | "warehouses", id: string): Promise<boolean>;
  warehouseForParty(partyId: string): Promise<boolean>;
  warehouseForSite(siteId: string): Promise<boolean>;
  site(id: string): Promise<{ party_id: string; active: number } | null>;
  hasOwnOrganizationRole(partyId: string): Promise<boolean>;
  location(id: string): Promise<{ id: string; warehouse_id: string; kind: string; parent_location_id: string | null } | null>;
  hasLocationChild(id: string): Promise<boolean>;
  productIdentity(id: string): Promise<{ family_id: string; quantity_scale: number } | null>;
  packageEdges(): Promise<{ parent_product_id: string; child_product_id: string }[]>;
}

const roleValues = new Set(["own_organization", "stock_owner", "supplier", "customer"]);
const datePattern = /^\d{4}-\d{2}-\d{2}$/;
const field = (column: string, kind: MasterField["kind"], max?: number): MasterField => ({ column, kind, max });
export const masterResources: MasterResource[] = [
  { path: "parties", table: "parties", idField: "partyId", required: ["code", "name", "roles", "active"], columns: {
    code: field("code", "string", 128), name: field("name", "string", 200), roles: field("", "roleArray"), active: field("active", "boolean"),
  } },
  { path: "sites", table: "party_sites", idField: "siteId", required: ["partyId", "code", "name", "active"], columns: {
    partyId: field("party_id", "string", 128), code: field("code", "string", 128), name: field("name", "string", 200), active: field("active", "boolean"),
  } },
  { path: "product-families", table: "product_families", idField: "productFamilyId", required: ["code", "name", "active"], columns: {
    code: field("code", "string", 128), name: field("name", "string", 200), active: field("active", "boolean"),
  } },
  { path: "products", table: "products", idField: "productId", required: ["productFamilyId", "code", "name", "packageKind", "unitLabel", "quantityScale", "active"], columns: {
    productFamilyId: field("family_id", "string", 128), code: field("code", "string", 128), name: field("name", "string", 200),
    packageKind: field("package_kind", "string", 128), unitLabel: field("unit_label", "string", 128),
    quantityScale: field("quantity_scale", "integer"), active: field("active", "boolean"),
  } },
  { path: "product-identifiers", table: "product_identifiers", idField: "productIdentifierId", required: ["productId", "scheme", "code"], columns: {
    productId: field("product_id", "string", 128), scheme: field("scheme", "string", 64),
    code: field("code", "string", 256), scopePartyId: field("scope_party_id", "nullableString", 128),
  } },
  { path: "package-contents", table: "package_contents", required: ["parentProductId", "childProductId", "quantity"], columns: {
    parentProductId: field("parent_product_id", "string", 128), childProductId: field("child_product_id", "string", 128),
    quantity: field("contained_quantity_atoms", "positiveDecimal"),
  } },
  { path: "warehouses", table: "warehouses", idField: "warehouseId", required: ["operatorSiteId", "code", "name", "active"], columns: {
    operatorSiteId: field("operator_site_id", "string", 128), code: field("code", "string", 128), name: field("name", "string", 200), active: field("active", "boolean"),
  } },
  { path: "locations", table: "locations", idField: "locationId", required: ["warehouseId", "parentLocationId", "code", "name", "kind", "active"], columns: {
    warehouseId: field("warehouse_id", "string", 128), parentLocationId: field("parent_location_id", "nullableString", 128),
    code: field("code", "string", 128), name: field("name", "string", 200), kind: field("kind", "string", 16), active: field("active", "boolean"),
  } },
  { path: "lots", table: "lots", idField: "lotId", required: ["productFamilyId", "code", "expiresOn", "active"], columns: {
    productFamilyId: field("product_family_id", "string", 128), code: field("code", "string", 128),
    expiresOn: field("expires_on", "date"), active: field("active", "boolean"),
  } },
];

export function newMasterId(): string {
  const bytes = crypto.getRandomValues(new Uint8Array(16));
  let ms = Date.now();
  for (let i = 5; i >= 0; i--) { bytes[i] = ms & 255; ms = Math.floor(ms / 256); }
  bytes[6] = (bytes[6]! & 15) | 0x70;
  bytes[8] = (bytes[8]! & 63) | 0x80;
  const hex = [...bytes].map((b) => b.toString(16).padStart(2, "0")).join("");
  return `${hex.slice(0, 8)}-${hex.slice(8, 12)}-${hex.slice(12, 16)}-${hex.slice(16, 20)}-${hex.slice(20)}`;
}

function validValue(value: unknown, f: MasterField): boolean {
  switch (f.kind) {
    case "string": return typeof value === "string" && value.length > 0 && value.length <= (f.max ?? 128);
    case "nullableString": return value === null || (typeof value === "string" && value.length > 0 && value.length <= (f.max ?? 128));
    case "boolean": return typeof value === "boolean";
    case "integer": return Number.isInteger(value) && (value as number) >= 0 && (value as number) <= 6;
    case "date": return value === null || (typeof value === "string" && datePattern.test(value) && !Number.isNaN(Date.parse(value)));
    case "roleArray": return Array.isArray(value) && value.every((x) => typeof x === "string" && roleValues.has(x)) && new Set(value).size === value.length;
    case "positiveDecimal": return typeof value === "string" && /^(?:0*[1-9][0-9]*(?:\.[0-9]+)?|0+\.[0-9]*[1-9][0-9]*)$/.test(value) && Number.isFinite(Number(value)) && Number(value) > 0;
  }
}

export function validMasterBody(value: unknown, resource: MasterResource, create: boolean): value is Record<string, unknown> {
  if (!value || typeof value !== "object" || Array.isArray(value)) return false;
  const obj = value as Record<string, unknown>;
  const keys = Object.keys(obj);
  if (keys.length === 0 || keys.some((key) => !(key in resource.columns) || !validValue(obj[key], resource.columns[key]!))) return false;
  return !create || resource.required.every((key) => key in obj);
}

export function canonicalMasterRequest(value: unknown): string {
  if (Array.isArray(value)) return `[${value.map(canonicalMasterRequest).join(",")}]`;
  if (value && typeof value === "object") return `{${Object.entries(value).sort(([a], [b]) => a.localeCompare(b)).map(([k, v]) => `${JSON.stringify(k)}:${canonicalMasterRequest(v)}`).join(",")}}`;
  return JSON.stringify(value);
}

function dbValue(value: unknown, f: MasterField): string | number | null {
  if (f.kind === "boolean") return value ? 1 : 0;
  if (f.kind === "positiveDecimal") return Number(value);
  return value as string | number | null;
}

export function renderMaster(resource: MasterResource, row: MasterRow, roles: string[] = [], packageScale?: number): Record<string, unknown> {
  const result: Record<string, unknown> = {};
  if (resource.idField) result[resource.idField] = row.id;
  for (const [name, spec] of Object.entries(resource.columns)) {
    if (spec.kind === "roleArray") result[name] = roles;
    else if (spec.kind === "boolean") result[name] = row[spec.column] === 1;
    else if (spec.kind === "positiveDecimal") {
      const atoms = Number(row[spec.column]);
      result[name] = packageScale ? (atoms / 10 ** packageScale).toFixed(packageScale).replace(/\.?0+$/, "") : String(atoms);
    } else result[name] = row[spec.column] ?? null;
  }
  return result;
}

export async function readMaster(repo: MasterRepository, resource: MasterResource, id: string): Promise<MasterReply> {
  const row = await repo.find(resource, id);
  if (!row) return { status: 404, body: "master.not_found" };
  return { status: 200, body: renderMaster(resource, row, resource.table === "parties" ? await repo.roles(id) : []) };
}

export async function listMasters(repo: MasterRepository, resource: MasterResource, cursor: string | null, pageSize: number): Promise<MasterList> {
  let decodedCursor: string | [string, string] = cursor ?? "";
  if (resource.table === "package_contents" && cursor) decodedCursor = JSON.parse(atob(cursor)) as [string, string];
  const rows = await repo.list(resource, typeof decodedCursor === "string" ? decodedCursor : JSON.stringify(decodedCursor), pageSize + 1);
  const hasMore = rows.length > pageSize;
  const selected = rows.slice(0, pageSize);
  const items = await Promise.all(selected.map(async (row) => renderMaster(resource, row,
    resource.table === "parties" ? await repo.roles(row.id as string) : [],
    resource.table === "package_contents" ? await repo.productScale(row.child_product_id as string) ?? undefined : undefined)));
  const last = selected.at(-1);
  const nextCursor = hasMore && last
    ? resource.table === "package_contents" ? btoa(JSON.stringify([last.parent_product_id, last.child_product_id])) : last.id as string
    : undefined;
  return { items, hasMore, ...(nextCursor ? { nextCursor } : {}) };
}

async function validateRelations(repo: MasterRepository, resource: MasterResource, body: Record<string, unknown>, current?: MasterRow): Promise<string | null> {
  const merged = { ...(current ? renderMaster(resource, current) : {}), ...body };
  if (resource.table === "parties" && current && "roles" in body && !(body.roles as string[]).includes("own_organization")) {
    if (await repo.warehouseForParty(current.id as string)) return "master.operator_role_in_use";
  }
  if (resource.table === "party_sites") {
    if (!await repo.exists("parties", merged.partyId as string)) return "master.party_not_found";
    if (current && merged.partyId !== current.party_id && await repo.warehouseForSite(current.id as string) &&
        !await repo.hasOwnOrganizationRole(merged.partyId as string)) return "master.operator_site_invalid";
  }
  if (resource.table === "warehouses") {
    const site = await repo.site(merged.operatorSiteId as string);
    if (!site || !site.active || !await repo.hasOwnOrganizationRole(site.party_id)) return "master.operator_site_invalid";
  }
  if (resource.table === "products") {
    if (!await repo.exists("product_families", merged.productFamilyId as string)) return "master.family_not_found";
    if (current && (merged.productFamilyId !== current.family_id || merged.quantityScale !== current.quantity_scale)) return "master.product_identity_immutable";
  }
  if (resource.table === "product_identifiers") {
    if (!await repo.exists("products", merged.productId as string)) return "master.product_not_found";
    if (merged.scopePartyId && !await repo.exists("parties", merged.scopePartyId as string)) return "master.party_not_found";
  }
  if (resource.table === "lots") {
    if (!await repo.exists("product_families", merged.productFamilyId as string)) return "master.family_not_found";
    if (current && merged.productFamilyId !== current.product_family_id) return "master.lot_family_immutable";
  }
  if (resource.table === "locations") {
    if (merged.kind !== "group" && merged.kind !== "stock") return "master.location_kind_invalid";
    if (current && merged.warehouseId !== current.warehouse_id) return "master.location_warehouse_immutable";
    if (!await repo.exists("warehouses", merged.warehouseId as string)) return "master.warehouse_not_found";
    const parentId = merged.parentLocationId as string | null;
    if (parentId) {
      const parent = await repo.location(parentId);
      if (!parent || parent.warehouse_id !== merged.warehouseId || parent.kind !== "group") return "master.location_parent_invalid";
      if (current) {
        let ancestor: string | null = parentId;
        const visited = new Set<string>();
        while (ancestor) {
          if (ancestor === current.id || visited.has(ancestor)) return "master.location_cycle";
          visited.add(ancestor);
          ancestor = (await repo.location(ancestor))?.parent_location_id ?? null;
        }
      }
    }
    if (current && merged.kind === "stock" && await repo.hasLocationChild(current.id as string)) return "master.location_has_children";
  }
  if (resource.table === "package_contents") {
    const parentId = merged.parentProductId as string;
    const childId = merged.childProductId as string;
    if (parentId === childId) return "master.package_cycle";
    const [parent, child] = await Promise.all([repo.productIdentity(parentId), repo.productIdentity(childId)]);
    if (!parent || !child || parent.family_id !== child.family_id) return "master.package_family_invalid";
    const atoms = Number(merged.quantity) * 10 ** child.quantity_scale;
    if (!Number.isSafeInteger(atoms) || atoms <= 0) return "master.package_quantity_invalid";
    const edges = await repo.packageEdges();
    const stack = [childId];
    const visited = new Set<string>();
    while (stack.length) {
      const id = stack.pop()!;
      if (id === parentId) return "master.package_cycle";
      if (visited.has(id)) continue;
      visited.add(id);
      stack.push(...edges.filter((edge) => edge.parent_product_id === id).map((edge) => edge.child_product_id));
    }
  }
  return null;
}

export async function writeMaster(repo: MasterRepository, resource: MasterResource, input: Record<string, unknown>,
  id: string | null, key: string, fingerprint: string, create: boolean): Promise<MasterReply> {
  const previous = await repo.replay(key);
  if (previous) return previous.fingerprint === fingerprint ? previous.reply : { status: 409, body: "idempotency.conflict" };
  const current = id ? await repo.find(resource, id) : null;
  if (!create && !current) return { status: 404, body: "master.not_found" };
  const violation = await validateRelations(repo, resource, input, current ?? undefined);
  if (violation) return { status: 422, body: violation };
  const recordId = create ? newMasterId() : id!;
  const values: Record<string, string | number | null> = {};
  for (const [name, value] of Object.entries(input)) if (name !== "roles") values[resource.columns[name]!.column] = dbValue(value, resource.columns[name]!);
  let packageScale: number | undefined;
  if (resource.table === "package_contents") {
    packageScale = (await repo.productScale(input.childProductId as string))!;
    values.contained_quantity_atoms = Number(input.quantity) * 10 ** packageScale;
  }
  const merged: MasterRow = current ? { ...current } : { id: recordId };
  Object.assign(merged, values);
  const priorRoles = resource.table === "parties" && current ? await repo.roles(id!) : [];
  const roles = resource.table === "parties" ? (input.roles as string[] | undefined) ?? priorRoles : [];
  const reply = { status: create ? 201 : 200, body: renderMaster(resource, merged, roles, packageScale) };
  try { await repo.save(resource, recordId, input, values, roles, priorRoles, key, fingerprint, reply, create); }
  catch (cause) {
    const raced = await repo.replay(key);
    if (raced) return raced.fingerprint === fingerprint ? raced.reply : { status: 409, body: "idempotency.conflict" };
    return { status: cause instanceof Error && /unique|constraint/i.test(cause.message) ? 409 : 503,
      body: cause instanceof Error && /unique|constraint/i.test(cause.message) ? "master.conflict" : "service.unavailable" };
  }
  return reply;
}
