import { formatQuantity, postingLines, quantityAtoms, validLocationShape, withinPlan, type DocumentType, type WorkType } from "../domain/document_work.ts";

export type Json = Record<string, unknown>;
export type Write =
  | { kind: "createDocument"; id: string; type: DocumentType; issuerSiteId: string | null; counterpartySiteId: string | null }
  | { kind: "addDocumentLine"; id: string; documentId: string; lineNo: number; ownerPartyId: string; productId: string; atoms: number }
  | { kind: "issueDocument"; documentId: string }
  | { kind: "createWork"; id: string; type: WorkType }
  | { kind: "addWorkLine"; id: string; workId: string; lineNo: number; ownerPartyId: string; productId: string;
      lotId: string | null; sourceLocationId: string | null; destinationLocationId: string | null; atoms: number }
  | { kind: "allocateWorkLine"; documentLineId: string; workLineId: string; atoms: number }
  | { kind: "releaseWork"; workId: string }
  | { kind: "confirmWorkLine"; resultId: string; postingId: string; workId: string; workLineId: string;
      postingType: WorkType; ownerPartyId: string; productId: string; lotId: string | null;
      sourceLocationId: string | null; destinationLocationId: string | null; atoms: number; performedAt: string };

/** Application-owned port; the D1/Kysely adapter implements it structurally. */
export interface DocumentWorkPort {
  operation(key: string): Promise<{ request_fingerprint: string; result_json: string } | undefined>;
  commit(key: string, fingerprint: string, result: Json, writes: Write[]): Promise<"ok" | "conflict" | "unavailable">;
  siteActive(id: string): Promise<boolean>;
  product(id: string): Promise<{ quantity_scale: number; family_id: string; active: number } | undefined>;
  stockOwner(id: string): Promise<boolean>;
  locationValid(id: string): Promise<boolean>;
  lot(id: string): Promise<{ product_family_id: string; active: number } | undefined>;
  document(id: string): Promise<{ status: string } | undefined>;
  work(id: string): Promise<{ type: string; status: string } | undefined>;
  workLine(workId: string, id: string): Promise<{ owner_party_id: string; product_id: string; lot_id: string | null;
    source_location_id: string | null; destination_location_id: string | null } | undefined>;
  documentLine(id: string): Promise<{ owner_party_id: string; product_id: string; type: string; status: string } | undefined>;
  workTotals(workId: string): Promise<Array<{ id: string; planned_quantity_atoms: number; confirmed: number }>>;
  allocation(id: string): Promise<{ allocated_quantity_atoms: number } | undefined>;
  documentView(id: string): Promise<Json | null>;
  workView(id: string): Promise<Json | null>;
  listIds(resource: "documents" | "works", cursor: string, limit: number): Promise<string[]>;
}

export type Command = { key: string; fingerprint: string };
export type Outcome = { status: number; body: Json } | { status: number; error: string };
const ok = (status: number, body: Json): Outcome => ({ status, body });
const err = (status: number, error: string): Outcome => ({ status, error });

function newId(): string {
  const bytes = crypto.getRandomValues(new Uint8Array(16));
  let ms = Date.now();
  for (let i = 5; i >= 0; i--) { bytes[i] = ms & 255; ms = Math.floor(ms / 256); }
  bytes[6] = (bytes[6]! & 15) | 0x70;
  bytes[8] = (bytes[8]! & 63) | 0x80;
  const hex = [...bytes].map((byte) => byte.toString(16).padStart(2, "0")).join("");
  return `${hex.slice(0, 8)}-${hex.slice(8, 12)}-${hex.slice(12, 16)}-${hex.slice(16, 20)}-${hex.slice(20)}`;
}

/** One command records its idempotency result and all business effects in one D1 batch. */
export class DocumentWorkUseCases {
  private readonly repository: DocumentWorkPort;
  constructor(repository: DocumentWorkPort) { this.repository = repository; }

  async replay(command: Command, status: number): Promise<Outcome | null> {
    const old = await this.repository.operation(command.key);
    if (!old) return null;
    return old.request_fingerprint === command.fingerprint
      ? ok(status, JSON.parse(old.result_json) as Json) : err(409, "idempotency.conflict");
  }

  private async execute(command: Command, status: number,
    action: () => Promise<{ result: Json; writes: Write[] } | Outcome>): Promise<Outcome> {
    const replay = await this.replay(command, status);
    if (replay) return replay;
    const prepared = await action();
    if ("status" in prepared) return prepared;
    const committed = await this.repository.commit(command.key, command.fingerprint, prepared.result, prepared.writes);
    if (committed === "ok") return ok(status, prepared.result);
    const raced = await this.repository.operation(command.key);
    if (raced) return raced.request_fingerprint === command.fingerprint
      ? ok(status, JSON.parse(raced.result_json) as Json) : err(409, "idempotency.conflict");
    return committed === "conflict" ? err(409, "work.conflict") : err(503, "service.unavailable");
  }

  async list(resource: "documents" | "works", cursor: string, size: number): Promise<Outcome> {
    const ids = await this.repository.listIds(resource, cursor, size + 1);
    const hasMore = ids.length > size;
    const selected = ids.slice(0, size);
    const items = await Promise.all(selected.map((id) => resource === "documents"
      ? this.repository.documentView(id) : this.repository.workView(id)));
    return ok(200, { items, hasMore, nextCursor: hasMore ? selected.at(-1)! : null });
  }

  async getDocument(documentId: string): Promise<Outcome> {
    const view = await this.repository.documentView(documentId);
    return view ? ok(200, view) : err(404, "document.not_found");
  }

  async getWork(workId: string): Promise<Outcome> {
    const view = await this.repository.workView(workId);
    return view ? ok(200, view) : err(404, "work.not_found");
  }

  createDocument(command: Command, input: { type: DocumentType; issuerSiteId: string | null; counterpartySiteId: string | null }): Promise<Outcome> {
    return this.execute(command, 201, async () => {
      for (const siteId of [input.issuerSiteId, input.counterpartySiteId]) {
        if (siteId && !await this.repository.siteActive(siteId)) return err(422, "document.site_invalid");
      }
      const documentId = newId();
      return { result: { documentId, type: input.type, status: "draft", issuerSiteId: input.issuerSiteId,
        counterpartySiteId: input.counterpartySiteId, lines: [] }, writes: [
        { kind: "createDocument", id: documentId, type: input.type,
          issuerSiteId: input.issuerSiteId, counterpartySiteId: input.counterpartySiteId },
      ] };
    });
  }

  addDocumentLine(command: Command, documentId: string,
    input: { lineNo: number; ownerPartyId: string; productId: string; quantity: string }): Promise<Outcome> {
    return this.execute(command, 201, async () => {
      const document = await this.repository.document(documentId);
      if (!document) return err(404, "document.not_found");
      if (document.status !== "draft") return err(409, "document.not_draft");
      const product = await this.repository.product(input.productId);
      const atoms = product?.active === 1 ? quantityAtoms(input.quantity, product.quantity_scale) : null;
      if (atoms === null || !await this.repository.stockOwner(input.ownerPartyId)) return err(422, "document.line_invalid");
      const documentLineId = newId();
      return { result: { documentLineId, lineNo: input.lineNo, ownerPartyId: input.ownerPartyId,
        productId: input.productId, quantity: formatQuantity(atoms, product!.quantity_scale) }, writes: [
        { kind: "addDocumentLine", id: documentLineId, documentId, lineNo: input.lineNo,
          ownerPartyId: input.ownerPartyId, productId: input.productId, atoms },
      ] };
    });
  }

  issueDocument(command: Command, documentId: string): Promise<Outcome> {
    return this.execute(command, 200, async () => {
      const view = await this.repository.documentView(documentId);
      if (!view) return err(404, "document.not_found");
      if (view.status !== "draft") return err(409, "document.not_draft");
      if (!(view.lines as unknown[]).length) return err(422, "document.lines_required");
      return { result: { documentId, status: "issued" }, writes: [
        { kind: "issueDocument", documentId },
      ] };
    });
  }

  createWork(command: Command, input: { type: WorkType }): Promise<Outcome> {
    return this.execute(command, 201, async () => {
      const workId = newId();
      return { result: { workId, type: input.type, status: "draft", lines: [] }, writes: [
        { kind: "createWork", id: workId, type: input.type },
      ] };
    });
  }

  addWorkLine(command: Command, workId: string, input: { lineNo: number; ownerPartyId: string; productId: string;
    lotId: string | null; sourceLocationId: string | null; destinationLocationId: string | null; plannedQuantity: string }): Promise<Outcome> {
    return this.execute(command, 201, async () => {
      const work = await this.repository.work(workId);
      if (!work) return err(404, "work.not_found");
      if (work.status !== "draft") return err(409, "work.not_draft");
      if (!validLocationShape(work.type as WorkType, input.sourceLocationId, input.destinationLocationId))
        return err(422, "work.location_shape_invalid");
      if ((input.sourceLocationId && !await this.repository.locationValid(input.sourceLocationId)) ||
          (input.destinationLocationId && !await this.repository.locationValid(input.destinationLocationId)))
        return err(422, "work.location_invalid");
      const product = await this.repository.product(input.productId);
      const atoms = product ? quantityAtoms(input.plannedQuantity, product.quantity_scale) : null;
      if (!product || product.active !== 1 || atoms === null || !await this.repository.stockOwner(input.ownerPartyId))
        return err(422, "work.line_invalid");
      if (input.lotId) {
        const lot = await this.repository.lot(input.lotId);
        if (!lot || lot.active !== 1 || lot.product_family_id !== product.family_id) return err(422, "work.lot_invalid");
      }
      const workLineId = newId();
      return { result: { workLineId, lineNo: input.lineNo, ownerPartyId: input.ownerPartyId,
        productId: input.productId, lotId: input.lotId, sourceLocationId: input.sourceLocationId,
        destinationLocationId: input.destinationLocationId, plannedQuantity: formatQuantity(atoms, product.quantity_scale),
        confirmedQuantity: "0", allocations: [], results: [] }, writes: [
        { kind: "addWorkLine", id: workLineId, workId, lineNo: input.lineNo,
          ownerPartyId: input.ownerPartyId, productId: input.productId, lotId: input.lotId,
          sourceLocationId: input.sourceLocationId, destinationLocationId: input.destinationLocationId, atoms },
      ] };
    });
  }

  allocateWorkLine(command: Command, workId: string, workLineId: string,
    input: { documentLineId: string; allocatedQuantity: string }): Promise<Outcome> {
    return this.execute(command, 201, async () => {
      const [work, line] = await Promise.all([this.repository.work(workId), this.repository.workLine(workId, workLineId)]);
      if (!work || !line) return err(404, "work.not_found");
      if (work.status !== "draft") return err(409, "work.not_draft");
      if (work.type === "transfer") return err(422, "work.allocation_invalid");
      const docLine = await this.repository.documentLine(input.documentLineId);
      if (!docLine || docLine.status !== "issued" || docLine.type !== work.type ||
          docLine.owner_party_id !== line.owner_party_id || docLine.product_id !== line.product_id)
        return err(422, "work.document_line_invalid");
      const product = await this.repository.product(line.product_id);
      const atoms = product?.active === 1 ? quantityAtoms(input.allocatedQuantity, product.quantity_scale) : null;
      if (atoms === null) return err(422, "work.allocation_quantity_invalid");
      return { result: { documentLineId: input.documentLineId, workLineId,
        allocatedQuantity: formatQuantity(atoms, product!.quantity_scale) }, writes: [
        { kind: "allocateWorkLine", documentLineId: input.documentLineId, workLineId, atoms },
      ] };
    });
  }

  releaseWork(command: Command, workId: string): Promise<Outcome> {
    return this.execute(command, 200, async () => {
      const view = await this.repository.workView(workId);
      if (!view) return err(404, "work.not_found");
      if (view.status !== "draft") return err(409, "work.not_draft");
      if (!(view.lines as unknown[]).length) return err(422, "work.lines_required");
      return { result: { workId, status: "released" }, writes: [
        { kind: "releaseWork", workId },
      ] };
    });
  }

  confirmWorkLine(command: Command, workId: string, workLineId: string, input: { quantity: string }): Promise<Outcome> {
    return this.execute(command, 201, async () => {
      const [work, line] = await Promise.all([this.repository.work(workId), this.repository.workLine(workId, workLineId)]);
      if (!work || !line) return err(404, "work.not_found");
      if (work.status !== "released") return err(409, "work.not_released");
      const product = await this.repository.product(line.product_id);
      const atoms = product?.active === 1 ? quantityAtoms(input.quantity, product.quantity_scale) : null;
      if (atoms === null) return err(422, "work.quantity_invalid");
      const totals = await this.repository.workTotals(workId);
      const own = totals.find((item) => item.id === workLineId);
      const allocation = await this.repository.allocation(workLineId);
      if (!own || !withinPlan(own.confirmed, atoms, own.planned_quantity_atoms, null))
        return err(409, "work.planned_quantity_exceeded");
      if (allocation && !withinPlan(own.confirmed, atoms, own.planned_quantity_atoms, allocation.allocated_quantity_atoms))
        return err(409, "work.allocated_quantity_exceeded");
      const resultId = newId();
      const postingId = newId();
      const now = new Date().toISOString();
      const result = { resultId, workLineId, quantity: formatQuantity(atoms, product!.quantity_scale), performedAt: now, postingId };
      postingLines(work.type as WorkType, line.source_location_id, line.destination_location_id, atoms);
      return { result, writes: [{ kind: "confirmWorkLine", resultId, postingId, workId, workLineId,
        postingType: work.type as WorkType, ownerPartyId: line.owner_party_id, productId: line.product_id,
        lotId: line.lot_id, sourceLocationId: line.source_location_id,
        destinationLocationId: line.destination_location_id, atoms, performedAt: now }] };
    });
  }
}
