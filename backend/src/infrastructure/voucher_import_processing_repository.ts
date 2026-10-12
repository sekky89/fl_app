import { sql, type Kysely, type RawBuilder } from "kysely";
import type { Database } from "../db/client.ts";
import type { VoucherCsvImportPlan } from "../domain/voucher_csv_conversion.ts";
import type { VoucherImportProcessingAdmission, VoucherImportProcessingClaim } from "../application/voucher_import_processing_ports.ts";

export async function claimVoucherImportProcessing(database: Kysely<Database>, jobId: number, objectKey: string,
  ownerToken: string, now: number, leaseExpiresAt: number): Promise<VoucherImportProcessingAdmission> {
  const result = await sql<{ state: string; object_key: string; voucher_type: string | null; csv_mapping_snapshot_json: string | null }>`
    SELECT state, object_key, voucher_type, csv_mapping_snapshot_json FROM t_voucher_import_jobs WHERE id = ${jobId}`.execute(database);
  const row = result.rows[0];
  if (!row) return { kind: "rejected", code: "csv.job_not_found" };
  if (row.object_key !== objectKey) return { kind: "rejected", code: "csv.object_key_mismatch" };
  if (row.state === "completed" || row.state === "failed") return { kind: "ignored" };
  const snapshot: unknown = row.csv_mapping_snapshot_json ? JSON.parse(row.csv_mapping_snapshot_json) : null;
  if (!snapshot || typeof snapshot !== "object" || !("orgId" in snapshot) || !Number.isSafeInteger(snapshot.orgId)
    || !("orgOfficeId" in snapshot) || (snapshot.orgOfficeId !== null && !Number.isSafeInteger(snapshot.orgOfficeId)) || !row.voucher_type)
    return { kind: "rejected", code: "csv.job_setting_missing" };
  const claimed = await sql<{ id: number }>`UPDATE t_voucher_import_jobs SET state = 'processing', owner_token = ${ownerToken},
    lease_expires_at = ${leaseExpiresAt}, error_code = NULL
    WHERE id = ${jobId} AND object_key = ${objectKey} AND (state = 'queued'
      OR (state = 'processing' AND (lease_expires_at IS NULL OR lease_expires_at <= ${now}))) RETURNING id`.execute(database);
  if (!claimed.rows.length) return { kind: "busy" };
  return { kind: "claimed", job: { id: jobId, ownerToken, orgId: snapshot.orgId as number,
    orgOfficeId: snapshot.orgOfficeId as number | null, voucherType: row.voucher_type } };
}

export async function validateVoucherImportReferences(database: Kysely<Database>, plan: VoucherCsvImportPlan,
  orgId: number, orgOfficeId: number | null): Promise<string | null> {
  const org = await database.selectFrom("m_orgs").select("id").where("id", "=", orgId).where("deleted_at", "is", null).executeTakeFirst();
  if (!org) return "csv.invalid_org";
  const vouchers = plan.transactions.flatMap((transaction) => transaction.vouchers);
  const offices = new Set(vouchers.flatMap((voucher) => [voucher.deliveryFromOfficeId, voucher.deliveryToOfficeId, voucher.finalDeliveryToOfficeId]).filter((id): id is number => id !== null));
  if (orgOfficeId !== null) offices.add(orgOfficeId);
  const officeOrgs = new Map<number, number>();
  const officeIds = [...offices];
  for (let start = 0; start < officeIds.length; start += 80) {
    const rows = await database.selectFrom("m_org_offices as office").innerJoin("m_orgs as org", "org.id", "office.org_id")
      .select(["office.id", "office.org_id"]).where("office.id", "in", officeIds.slice(start, start + 80))
      .where("office.deleted_at", "is", null).where("org.deleted_at", "is", null).execute();
    for (const row of rows) officeOrgs.set(row.id, row.org_id);
  }
  if (officeOrgs.size !== offices.size) return "csv.office_not_found";
  if (orgOfficeId !== null && officeOrgs.get(orgOfficeId) !== orgId) return "csv.office_scope_mismatch";
  for (const voucher of vouchers) {
    const own = voucher.voucherType === "receipt" ? voucher.deliveryToOfficeId : voucher.voucherType === "shipment" ? voucher.deliveryFromOfficeId : orgOfficeId;
    if (own !== null && officeOrgs.get(own) !== orgId) return "csv.office_scope_mismatch";
  }
  const variants = [...new Set(vouchers.flatMap((voucher) => voucher.details.map((detail) => detail.itemVariantId)))];
  let found = 0;
  for (let start = 0; start < variants.length; start += 80) {
    const rows = await database.selectFrom("m_item_variants as variant").innerJoin("m_item_packages as package", "package.id", "variant.item_package_id")
      .innerJoin("m_items as item", "item.id", "package.item_id").select("variant.id")
      .where("variant.id", "in", variants.slice(start, start + 80)).where("variant.deleted_at", "is", null)
      .where("package.deleted_at", "is", null).where("item.deleted_at", "is", null).execute();
    found += rows.length;
  }
  if (found !== variants.length) return "csv.item_variant_not_found";
  const codes = [...new Set(vouchers.flatMap((voucher) => voucher.details.map((detail) => detail.logisticsStockTypeCode)))];
  const types = await database.selectFrom("m_logistics_stock_types").select("code").where("code", "in", codes).where("deleted_at", "is", null).execute();
  return types.length === codes.length ? null : "csv.logistics_stock_type_not_found";
}

function ownership(job: VoucherImportProcessingClaim, now = Date.now()) {
  return sql`EXISTS (SELECT 1 FROM t_voucher_import_jobs WHERE id = ${job.id} AND owner_token = ${job.ownerToken}
    AND state = 'processing' AND lease_expires_at > ${now})`;
}

/** Every row and completion belong to one lease owner and commit as one file-wide D1 batch. */
export async function commitVoucherImportProcessing(database: Kysely<Database>, binding: D1Database,
  job: VoucherImportProcessingClaim, plan: VoucherCsvImportPlan): Promise<boolean> {
  const statements: RawBuilder<unknown>[] = [];
  // Capture one cutoff for the entire transaction. A lease expiring during a batch must
  // never make later guards skip only part of an otherwise atomic import.
  const owned = ownership(job, Date.now());
  const vouchers = plan.transactions.flatMap((transaction) => transaction.vouchers);
  const variantIds = [...new Set(vouchers.flatMap((voucher) => voucher.details.map((detail) => detail.itemVariantId)))];
  const officeIds = [...new Set(vouchers.flatMap((voucher) => [voucher.deliveryFromOfficeId, voucher.deliveryToOfficeId, voucher.finalDeliveryToOfficeId]).filter((id): id is number => id !== null))];
  const ownOfficeIds = [...new Set([job.orgOfficeId, ...vouchers.map((voucher) => voucher.voucherType === "receipt"
    ? voucher.deliveryToOfficeId : voucher.voucherType === "shipment" ? voucher.deliveryFromOfficeId : null)].filter((id): id is number => id !== null))];
  // A malformed JSON expression aborts the batch if a master was removed after application validation.
  // SELECT-only checks run inside the same D1 transaction as every business write.
  statements.push(sql`SELECT CASE WHEN NOT ${owned} OR EXISTS (SELECT 1 FROM m_orgs WHERE id = ${job.orgId} AND deleted_at IS NULL)
    THEN 1 ELSE json('invalid-org-reference') END AS valid`);
  for (let start = 0; start < ownOfficeIds.length; start += 80) {
    const ids = ownOfficeIds.slice(start, start + 80);
    statements.push(sql`SELECT CASE WHEN NOT ${owned} OR (SELECT count(*) FROM m_org_offices
      WHERE id IN (${sql.join(ids)}) AND org_id = ${job.orgId} AND deleted_at IS NULL) = ${ids.length}
      THEN 1 ELSE json('invalid-office-scope') END AS valid`);
  }
  for (let start = 0; start < variantIds.length; start += 80) {
    const ids = variantIds.slice(start, start + 80);
    statements.push(sql`SELECT CASE WHEN NOT ${owned} OR (SELECT count(*) FROM m_item_variants v
      JOIN m_item_packages p ON p.id = v.item_package_id JOIN m_items i ON i.id = p.item_id
      WHERE v.id IN (${sql.join(ids)}) AND v.deleted_at IS NULL AND p.deleted_at IS NULL AND i.deleted_at IS NULL) = ${ids.length}
      THEN 1 ELSE json('invalid-master-reference') END AS valid`);
  }
  for (let start = 0; start < officeIds.length; start += 80) {
    const ids = officeIds.slice(start, start + 80);
    statements.push(sql`SELECT CASE WHEN NOT ${owned} OR (SELECT count(*) FROM m_org_offices o JOIN m_orgs g ON g.id = o.org_id
      WHERE o.id IN (${sql.join(ids)}) AND o.deleted_at IS NULL AND g.deleted_at IS NULL) = ${ids.length}
      THEN 1 ELSE json('invalid-master-reference') END AS valid`);
  }
  for (const transaction of plan.transactions) {
    statements.push(sql`INSERT INTO t_transactions (voucher_number, import_job_id, import_key)
      SELECT ${transaction.voucherNumber}, ${job.id}, ${transaction.importKey} WHERE ${owned}`);
    for (const voucher of transaction.vouchers) {
      statements.push(sql`INSERT INTO t_vouchers (transaction_id, import_key, voucher_type, planned_shipment_date, planned_receipt_date,
        planned_work_date, delivery_from_office_id, delivery_to_office_id, final_delivery_to_office_id, remarks)
        SELECT t.id, ${voucher.importKey}, ${voucher.voucherType}, ${voucher.plannedShipmentDate}, ${voucher.plannedReceiptDate},
        ${voucher.plannedWorkDate}, ${voucher.deliveryFromOfficeId}, ${voucher.deliveryToOfficeId}, ${voucher.finalDeliveryToOfficeId}, ${voucher.remarks}
        FROM t_transactions t WHERE t.import_job_id = ${job.id} AND t.import_key = ${transaction.importKey} AND ${owned}`);
      for (let start = 0; start < voucher.details.length; start += 10) {
        const rows = voucher.details.slice(start, start + 10).map((detail) => sql`(${detail.importKey}, ${detail.itemVariantId},
          ${detail.packageQuantity}, ${detail.looseQuantity}, ${detail.unitsPerPackage}, ${detail.unitWeight},
          ${detail.transactionLineNumber}, ${detail.logisticsStockTypeCode})`);
        // Eight values per detail plus transaction/voucher/owner guards remain below D1's 100-bind limit.
        statements.push(sql`WITH incoming(import_key, item_variant_id, package_quantity, loose_quantity,
          units_per_package, unit_weight, transaction_line_number, logistics_code) AS (VALUES ${sql.join(rows)})
          INSERT INTO t_voucher_details (voucher_id, import_key, item_variant_id, package_quantity, loose_quantity,
          units_per_package, unit_weight, transaction_line_number, logistics_stock_type_id)
          SELECT v.id, incoming.import_key, incoming.item_variant_id, incoming.package_quantity, incoming.loose_quantity,
          incoming.units_per_package, incoming.unit_weight, incoming.transaction_line_number, stock.id
          FROM incoming JOIN m_logistics_stock_types stock ON stock.code = incoming.logistics_code AND stock.deleted_at IS NULL
          CROSS JOIN t_vouchers v JOIN t_transactions t ON t.id = v.transaction_id
          WHERE t.import_job_id = ${job.id} AND t.import_key = ${transaction.importKey} AND v.import_key = ${voucher.importKey} AND ${owned}`);
      }
    }
  }
  statements.push(sql`SELECT CASE WHEN NOT ${owned} OR
    (SELECT count(*) FROM t_voucher_details d JOIN t_vouchers v ON v.id = d.voucher_id
      JOIN t_transactions t ON t.id = v.transaction_id WHERE t.import_job_id = ${job.id}) = ${plan.recordCount}
    THEN 1 ELSE json('incomplete-import') END AS valid`);
  statements.push(sql`UPDATE t_voucher_import_jobs SET state = 'completed', processed_record_count = ${plan.recordCount},
    owner_token = NULL, lease_expires_at = NULL, error_code = NULL WHERE id = ${job.id} AND ${owned} RETURNING id`);
  const prepared = statements.map((statement) => { const compiled = statement.compile(database); return binding.prepare(compiled.sql).bind(...compiled.parameters); });
  const results = await binding.batch<{ id: number }>(prepared);
  if (results.some((result) => !result.success)) throw Error("Voucher import atomic commit failed");
  return Boolean(results.at(-1)?.results.length);
}

export async function failVoucherImportProcessing(database: Kysely<Database>, job: VoucherImportProcessingClaim, code: string): Promise<boolean> {
  const result = await sql<{ id: number }>`UPDATE t_voucher_import_jobs SET state = 'failed', error_code = ${code},
    owner_token = NULL, lease_expires_at = NULL WHERE id = ${job.id} AND ${ownership(job)} RETURNING id`.execute(database);
  return result.rows.length === 1;
}
