import { sql, type CompiledQuery, type Kysely } from "kysely";
import type { Database } from "../db/client.ts";
import { formatQuantity, postingLines } from "../domain/document_work.ts";
import type { DocumentWorkPort, Json, Write } from "../application/document_work_usecases.ts";
import { executeInventoryBatch } from "./inventory_batch.ts";

/** Tenant-local reads and atomic writes for document/work use cases. */
export class DocumentWorkRepository implements DocumentWorkPort {
  private readonly database: Kysely<Database>;
  private readonly binding: D1Database;
  constructor(database: Kysely<Database>, binding: D1Database) {
    this.database = database;
    this.binding = binding;
  }

  async operation(key: string) {
    return this.database.selectFrom("operation_records").selectAll().where("idempotency_key", "=", key).executeTakeFirst();
  }

  async commit(key: string, fingerprint: string, result: Json, writes: Write[]): Promise<"ok" | "conflict" | "unavailable"> {
    try {
      await executeInventoryBatch(this.binding, [
        this.database.insertInto("operation_records").values({
          operation_id: key, idempotency_key: key, client_operation_id: key,
          request_fingerprint: fingerprint, result_json: JSON.stringify(result),
        }).compile(),
        ...writes.flatMap((write) => this.statements(key, write)),
      ]);
      return "ok";
    } catch (error) {
      return /SQLITE_CONSTRAINT|constraint failed/i.test(String(error)) ? "conflict" : "unavailable";
    }
  }

  private statements(key: string, write: Write): CompiledQuery[] {
    switch (write.kind) {
      case "createDocument": return [this.database.insertInto("business_documents").values({
        id: write.id, type: write.type, issuer_site_id: write.issuerSiteId,
        counterparty_site_id: write.counterpartySiteId, status: "draft",
      }).compile()];
      case "addDocumentLine": return [this.database.insertInto("business_document_lines").values({
        id: write.id, document_id: write.documentId, line_no: write.lineNo,
        owner_party_id: write.ownerPartyId, product_id: write.productId, quantity_atoms: write.atoms,
      }).compile()];
      case "issueDocument": return [this.database.updateTable("business_documents").set({ status: "issued" })
        .where("id", "=", write.documentId).compile()];
      case "createWork": return [this.database.insertInto("warehouse_works").values({
        id: write.id, type: write.type, status: "draft",
      }).compile()];
      case "addWorkLine": return [this.database.insertInto("warehouse_work_lines").values({
        id: write.id, work_id: write.workId, line_no: write.lineNo, owner_party_id: write.ownerPartyId,
        product_id: write.productId, lot_id: write.lotId, source_location_id: write.sourceLocationId,
        destination_location_id: write.destinationLocationId, planned_quantity_atoms: write.atoms,
      }).compile()];
      case "allocateWorkLine": return [this.database.insertInto("work_allocations").values({
        document_line_id: write.documentLineId, work_line_id: write.workLineId,
        allocated_quantity_atoms: write.atoms,
      }).compile()];
      case "releaseWork": return [this.database.updateTable("warehouse_works").set({ status: "released" })
        .where("id", "=", write.workId).compile()];
      case "confirmWorkLine": {
        const lines = postingLines(write.postingType, write.sourceLocationId, write.destinationLocationId, write.atoms);
        return [
          this.database.insertInto("work_results").values({
            id: write.resultId, work_line_id: write.workLineId,
            quantity_atoms: write.atoms, performed_at: write.performedAt,
          }).compile(),
          this.database.insertInto("stock_postings").values({
            id: write.postingId, posting_type: write.postingType, operation_id: key,
            client_operation_id: key, source_work_result_id: write.resultId,
            source_count_id: null, reverses_posting_id: null, posted_at: write.performedAt,
          }).compile(),
          ...lines.map((line) => this.database.insertInto("stock_posting_lines").values({
            posting_id: write.postingId, line_no: line.lineNo, account_kind: line.accountKind,
            owner_party_id: write.ownerPartyId, product_id: write.productId, lot_id: write.lotId,
            location_id: line.locationId, quantity_atoms: line.quantityAtoms,
          }).compile()),
          this.database.updateTable("warehouse_works").set({ status: "completed" })
            .where("id", "=", write.workId).where("status", "=", "released")
            .where(sql<boolean>`not exists (select 1 from warehouse_work_lines line where line.work_id = ${write.workId}
              and coalesce((select sum(result.quantity_atoms) from work_results result where result.work_line_id = line.id), 0) <> line.planned_quantity_atoms)`)
            .compile(),
        ];
      }
    }
  }

  async siteActive(siteId: string): Promise<boolean> {
    const site = await this.database.selectFrom("party_sites").select("active").where("id", "=", siteId).executeTakeFirst();
    return site?.active === 1;
  }

  async product(productId: string) {
    return this.database.selectFrom("products").select(["quantity_scale", "family_id", "active"])
      .where("id", "=", productId).executeTakeFirst();
  }

  async stockOwner(partyId: string): Promise<boolean> {
    const owner = await this.database.selectFrom("parties").innerJoin("party_roles", "party_roles.party_id", "parties.id")
      .select("parties.id").where("parties.id", "=", partyId).where("parties.active", "=", 1)
      .where("party_roles.role", "=", "stock_owner").executeTakeFirst();
    return !!owner;
  }

  async locationValid(locationId: string): Promise<boolean> {
    const row = await this.database.selectFrom("locations").select(["kind", "active"]).where("id", "=", locationId).executeTakeFirst();
    return row?.kind === "stock" && row.active === 1;
  }

  async lot(lotId: string) {
    return this.database.selectFrom("lots").select(["product_family_id", "active"]).where("id", "=", lotId).executeTakeFirst();
  }

  async document(documentId: string) {
    return this.database.selectFrom("business_documents").selectAll().where("id", "=", documentId).executeTakeFirst();
  }

  async work(workId: string) {
    return this.database.selectFrom("warehouse_works").selectAll().where("id", "=", workId).executeTakeFirst();
  }

  async workLine(workId: string, workLineId: string) {
    return this.database.selectFrom("warehouse_work_lines").selectAll()
      .where("id", "=", workLineId).where("work_id", "=", workId).executeTakeFirst();
  }

  async documentLine(documentLineId: string) {
    return this.database.selectFrom("business_document_lines as line")
      .innerJoin("business_documents as document", "document.id", "line.document_id")
      .select(["line.owner_party_id", "line.product_id", "document.type", "document.status"])
      .where("line.id", "=", documentLineId).executeTakeFirst();
  }

  async workTotals(workId: string) {
    return this.database.selectFrom("warehouse_work_lines as line")
      .leftJoin("work_results as result", "result.work_line_id", "line.id")
      .select(["line.id", "line.planned_quantity_atoms", sql<number>`coalesce(sum(result.quantity_atoms), 0)`.as("confirmed")])
      .where("line.work_id", "=", workId).groupBy("line.id").execute();
  }

  async allocation(workLineId: string) {
    return this.database.selectFrom("work_allocations").select("allocated_quantity_atoms")
      .where("work_line_id", "=", workLineId).executeTakeFirst();
  }

  async documentView(documentId: string): Promise<Json | null> {
    const doc = await this.document(documentId);
    if (!doc) return null;
    const lines = await this.database.selectFrom("business_document_lines as line")
      .innerJoin("products as product", "product.id", "line.product_id")
      .select(["line.id", "line.line_no", "line.owner_party_id", "line.product_id", "line.quantity_atoms", "product.quantity_scale"])
      .where("line.document_id", "=", documentId).orderBy("line.line_no").execute();
    return { documentId: doc.id, type: doc.type, status: doc.status,
      issuerSiteId: doc.issuer_site_id, counterpartySiteId: doc.counterparty_site_id,
      lines: lines.map((line) => ({ documentLineId: line.id, lineNo: line.line_no,
        ownerPartyId: line.owner_party_id, productId: line.product_id,
        quantity: formatQuantity(line.quantity_atoms, line.quantity_scale) })) };
  }

  async workView(workId: string): Promise<Json | null> {
    const work = await this.work(workId);
    if (!work) return null;
    const lines = await this.database.selectFrom("warehouse_work_lines as line")
      .innerJoin("products as product", "product.id", "line.product_id")
      .select(["line.id", "line.line_no", "line.owner_party_id", "line.product_id", "line.lot_id",
        "line.source_location_id", "line.destination_location_id", "line.planned_quantity_atoms", "product.quantity_scale"])
      .where("line.work_id", "=", workId).orderBy("line.line_no").execute();
    const items = [];
    for (const line of lines) {
      const [allocations, results] = await Promise.all([
        this.database.selectFrom("work_allocations").selectAll().where("work_line_id", "=", line.id).execute(),
        this.database.selectFrom("work_results as result").leftJoin("stock_postings as posting", "posting.source_work_result_id", "result.id")
          .select(["result.id", "result.quantity_atoms", "result.performed_at", "posting.id as posting_id"])
          .where("result.work_line_id", "=", line.id).orderBy("result.performed_at").execute(),
      ]);
      const confirmed = results.reduce((sum, result) => sum + result.quantity_atoms, 0);
      items.push({ workLineId: line.id, lineNo: line.line_no, ownerPartyId: line.owner_party_id,
        productId: line.product_id, lotId: line.lot_id, sourceLocationId: line.source_location_id,
        destinationLocationId: line.destination_location_id,
        plannedQuantity: formatQuantity(line.planned_quantity_atoms, line.quantity_scale),
        confirmedQuantity: formatQuantity(confirmed, line.quantity_scale),
        allocations: allocations.map((item) => ({ documentLineId: item.document_line_id, workLineId: line.id,
          allocatedQuantity: formatQuantity(item.allocated_quantity_atoms, line.quantity_scale) })),
        results: results.map((result) => ({ resultId: result.id, workLineId: line.id,
          quantity: formatQuantity(result.quantity_atoms, line.quantity_scale),
          performedAt: result.performed_at, postingId: result.posting_id })) });
    }
    return { workId: work.id, type: work.type, status: work.status, lines: items };
  }

  async listIds(resource: "documents" | "works", cursor: string, limit: number): Promise<string[]> {
    const rows = resource === "documents"
      ? await this.database.selectFrom("business_documents").select("id").where("id", ">", cursor).orderBy("id").limit(limit).execute()
      : await this.database.selectFrom("warehouse_works").select("id").where("id", ">", cursor).orderBy("id").limit(limit).execute();
    return rows.map((row) => row.id);
  }
}
