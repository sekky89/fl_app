import { sql } from "drizzle-orm";
import { check, foreignKey, index, integer, numeric, sqliteTable, text, uniqueIndex } from "drizzle-orm/sqlite-core";

import { VOUCHER_CSV_TARGET_FIELDS } from "../domain/voucher_csv_mapping.ts";

// Agreed master/transaction model. Attributes and runtime adoption are deferred.
// These organization IDs are business IDs, separate from Auth0 tenant claims.
// 組織
export const mOrgs = sqliteTable("m_orgs", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // コード
  code: text("code").notNull(),
  // 名称
  name: text("name").notNull(),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
  deletedAt: integer("deleted_at"),
});

// 組織事業所
export const mOrgOffices = sqliteTable("m_org_offices", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // コード
  code: text("code").notNull(),
  // 名称
  name: text("name").notNull(),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
  deletedAt: integer("deleted_at"),
  // 組織ID（m_orgs参照）
  orgId: integer("org_id").notNull().references(() => mOrgs.id),
}, (t) => [uniqueIndex("m_org_offices_org_id_id_unique").on(t.orgId, t.id)]);

// ユーザー
export const mUsers = sqliteTable("m_users", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
  deletedAt: integer("deleted_at"),
  // 組織ID（m_orgs参照）
  orgId: integer("org_id").notNull().references(() => mOrgs.id),
});

// ユーザーと組織の関連
export const mUserOrgRelations = sqliteTable("m_user_org_relations", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
  deletedAt: integer("deleted_at"),
  // 組織ID（m_orgs参照）
  orgId: integer("org_id").notNull().references(() => mOrgs.id),
  // ユーザーID（m_users参照）
  userId: integer("user_id").notNull().references(() => mUsers.id),
});

// コード区分（親区分を参照）
export const mCodeTypes = sqliteTable("m_code_types", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // コード
  code: text("code").notNull(),
  // 名称
  name: text("name").notNull(),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
  deletedAt: integer("deleted_at"),
  // 親コード区分ID（m_code_types参照・ルートはNULL）
  parentCodeTypeId: integer("parent_code_type_id"),
}, (t) => [
  foreignKey({ columns: [t.parentCodeTypeId], foreignColumns: [t.id] }),
]);

// コード
export const mCodes = sqliteTable("m_codes", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // コード
  code: text("code").notNull(),
  // 名称
  name: text("name").notNull(),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
  deletedAt: integer("deleted_at"),
  // コード区分ID（m_code_types参照）
  codeTypeId: integer("code_type_id").notNull().references(() => mCodeTypes.id),
});

// 数量単位
export const mQuantityUnits = sqliteTable("m_quantity_units", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // コード
  code: text("code").notNull().unique(),
  // 名称
  name: text("name").notNull(),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
  deletedAt: integer("deleted_at"),
});

// 商品
export const mItems = sqliteTable("m_items", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // コード
  code: text("code").notNull().unique(),
  // 商品カテゴリID（m_item_categories参照）
  itemCategoryId: integer("item_category_id").notNull(),
  // 定貫・不定貫区分（fixed／variable）
  weightType: text("weight_type", { enum: ["fixed", "variable"] }).notNull(),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
  deletedAt: integer("deleted_at"),
}, (t) => [
  foreignKey({ columns: [t.itemCategoryId], foreignColumns: [mItemCategories.id] }),
  check("m_items_weight_type_check", sql`${t.weightType} in ('fixed', 'variable')`),
]);

// 商品荷姿
export const mItemPackages = sqliteTable("m_item_packages", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
  deletedAt: integer("deleted_at"),
  // 商品ID（m_items参照）
  itemId: integer("item_id").notNull().references(() => mItems.id, { onDelete: "cascade" }),
  // 荷姿単位ID（m_quantity_units参照）
  packageUnitId: integer("package_unit_id").notNull().references(() => mQuantityUnits.id),
  // 1荷姿の内容数量（整数・重量換算なし）
  packageQuantity: integer("package_quantity").notNull(),
  // 内容数量単位ID（m_quantity_units参照）
  contentUnitId: integer("content_unit_id").notNull().references(() => mQuantityUnits.id),
  // JANコード（先頭ゼロを保持）
  janCode: text("jan_code"),
  // ITFコード（先頭ゼロを保持）
  itfCode: text("itf_code"),
  // GTIN（先頭ゼロを保持）
  gtin: text("gtin"),
}, (t) => [
  check("m_item_packages_quantity_integer_check", sql`typeof(${t.packageQuantity}) = 'integer'`),
]);

// 商品バリエーション（荷姿に所属）
export const mItemVariants = sqliteTable("m_item_variants", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
  deletedAt: integer("deleted_at"),
  // 商品荷姿ID（m_item_packages参照）
  itemPackageId: integer("item_package_id").notNull().references(() => mItemPackages.id, { onDelete: "cascade" }),
  // 産地（NULL可）
  origin: text("origin"),
  // 規格（NULL可）
  specification: text("specification"),
});

// 商品カテゴリ
export const mItemCategories = sqliteTable("m_item_categories", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
  deletedAt: integer("deleted_at"),
});

// ロケーショングループ
export const mLocationGroups = sqliteTable("m_location_groups", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
  deletedAt: integer("deleted_at"),
});

// 在庫状態
export const mStockStatuses = sqliteTable("m_stock_statuses", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
  deletedAt: integer("deleted_at"),
});

// 物流在庫区分（TC1・TC2・DC）
export const mLogisticsStockTypes = sqliteTable("m_logistics_stock_types", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // コード
  code: text("code").notNull().unique(),
  // 名称
  name: text("name").notNull(),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
  deletedAt: integer("deleted_at"),
});

// Zones are parent locations; no separate zone master is introduced.
// ロケーション（親子階層・無名可）
export const mLocations = sqliteTable("m_locations", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
  deletedAt: integer("deleted_at"),
  // 名称（無名の場合はNULL）
  name: text("name"),
  // 親ロケーションID（m_locations参照・ルートはNULL）
  parentLocationId: integer("parent_location_id"),
}, (t) => [
  foreignKey({ columns: [t.parentLocationId], foreignColumns: [t.id] }),
]);

// ロット（無名可）
export const tLots = sqliteTable("t_lots", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // API作成時の操作キー（旧レコードはNULL）
  operationKey: text("operation_key"),
  // 名称（無名の場合はNULL）
  name: text("name"),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
}, (t) => [uniqueIndex("t_lots_operation_key_unique").on(t.operationKey)]);

// 取引（伝票番号を保持）
export const tTransactions = sqliteTable("t_transactions", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 伝票番号（取引側で保持）
  voucherNumber: text("voucher_number").notNull(),
  // 取り込み元ジョブ（手動作成はNULL）
  importJobId: integer("import_job_id").references(() => tVoucherImportJobs.id),
  // ファイル内の取引識別子
  importKey: text("import_key"),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
}, (t) => [uniqueIndex("t_transactions_import_unique").on(t.importJobId, t.importKey)]);

// 伝票（入荷・入庫・出庫・出荷などの予定）
export const tVouchers = sqliteTable("t_vouchers", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 取引ID（t_transactions参照）
  transactionId: integer("transaction_id").notNull().references(() => tTransactions.id, { onDelete: "cascade" }),
  // 伝票種別
  voucherType: text("voucher_type").notNull(),
  // 出荷予定日（YYYY-MM-DD・NULL可）
  plannedShipmentDate: text("planned_shipment_date"),
  // 入荷予定日（YYYY-MM-DD・NULL可）
  plannedReceiptDate: text("planned_receipt_date"),
  // 作業予定日（YYYY-MM-DD・NULL可）
  plannedWorkDate: text("planned_work_date"),
  // 納品元事業所ID（m_org_offices参照・NULL可）
  deliveryFromOfficeId: integer("delivery_from_office_id").references(() => mOrgOffices.id),
  // 納品先事業所ID（m_org_offices参照・NULL可）
  deliveryToOfficeId: integer("delivery_to_office_id").references(() => mOrgOffices.id),
  // 最終納品先事業所ID（m_org_offices参照・NULL可）
  finalDeliveryToOfficeId: integer("final_delivery_to_office_id").references(() => mOrgOffices.id),
  // 備考（NULL可）
  remarks: text("remarks"),
  // 取り込み内の伝票識別子
  importKey: text("import_key"),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
}, (t) => [uniqueIndex("t_vouchers_import_unique").on(t.transactionId, t.importKey)]);

// 伝票明細
export const tVoucherDetails = sqliteTable("t_voucher_details", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 伝票ID（t_vouchers参照）
  voucherId: integer("voucher_id").notNull().references(() => tVouchers.id, { onDelete: "cascade" }),
  // 商品バリエーションID（m_item_variants参照）
  itemVariantId: integer("item_variant_id").notNull().references(() => mItemVariants.id),
  // 荷姿数量（0以上の整数）
  packageQuantity: integer("package_quantity").notNull(),
  // バラ数量（0以上の整数）
  looseQuantity: integer("loose_quantity").notNull(),
  // 入数（1以上の整数）
  unitsPerPackage: integer("units_per_package").notNull(),
  // 単位重量（NUMERIC・単位と精度は未定・NULL可）
  unitWeight: numeric("unit_weight", { mode: "number" }),
  // 取引行番号（1以上の整数）
  transactionLineNumber: integer("transaction_line_number").notNull(),
  // 物流在庫区分ID（m_logistics_stock_types参照・在庫状態とは独立）
  logisticsStockTypeId: integer("logistics_stock_type_id").notNull().references(() => mLogisticsStockTypes.id),
  // 取り込み内の明細識別子
  importKey: text("import_key"),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
}, (t) => [
  uniqueIndex("t_voucher_details_import_unique").on(t.voucherId, t.importKey),
  check("t_voucher_details_package_quantity_check", sql`typeof(${t.packageQuantity}) = 'integer' and ${t.packageQuantity} >= 0`),
  check("t_voucher_details_loose_quantity_check", sql`typeof(${t.looseQuantity}) = 'integer' and ${t.looseQuantity} >= 0`),
  check("t_voucher_details_units_per_package_check", sql`typeof(${t.unitsPerPackage}) = 'integer' and ${t.unitsPerPackage} >= 1`),
  check("t_voucher_details_transaction_line_check", sql`typeof(${t.transactionLineNumber}) = 'integer' and ${t.transactionLineNumber} >= 1`),
]);

// 作業指示（伝票明細ごとの物流工程）
export const tWorkOrders = sqliteTable("t_work_orders", {
  id: integer("id").primaryKey({ autoIncrement: true }),
  voucherDetailId: integer("voucher_detail_id").notNull().references(() => tVoucherDetails.id),
  // 出荷指示が引き継ぐ入荷側の作業指示（独立指示はNULL）
  upstreamWorkOrderId: integer("upstream_work_order_id"),
  sortingMethod: text("sorting_method"),
  plannedQuantity: integer("planned_quantity").notNull(),
  version: integer("version").notNull().default(1),
  // 作成日時（UTC Unix epochミリ秒・自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
}, (t) => [
  foreignKey({ columns: [t.upstreamWorkOrderId], foreignColumns: [t.id] }),
  index("t_work_orders_upstream_idx").on(t.upstreamWorkOrderId),
  check("t_work_orders_not_self_upstream_check", sql`${t.upstreamWorkOrderId} is null or ${t.upstreamWorkOrderId} <> ${t.id}`),
  uniqueIndex("t_work_orders_voucher_detail_unique").on(t.voucherDetailId),
  check("t_work_orders_sorting_method_check", sql`${t.sortingMethod} is null or ${t.sortingMethod} in ('labeling_and_sorting', 'container_sorting')`),
  check("t_work_orders_quantity_check", sql`typeof(${t.plannedQuantity}) = 'integer' and ${t.plannedQuantity} > 0 and ${t.plannedQuantity} <= 9007199254740991`),
  check("t_work_orders_version_check", sql`typeof(${t.version}) = 'integer' and ${t.version} >= 1 and ${t.version} <= 9007199254740991`),
]);

// 作業指示内の工程順序
export const tWorkOrderSteps = sqliteTable("t_work_order_steps", {
  id: integer("id").primaryKey({ autoIncrement: true }),
  workOrderId: integer("work_order_id").notNull().references(() => tWorkOrders.id),
  kind: text("kind").notNull(),
  sequence: integer("sequence").notNull(),
  // 作成日時（UTC Unix epochミリ秒・自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
}, (t) => [
  uniqueIndex("t_work_order_steps_sequence_unique").on(t.workOrderId, t.sequence),
  uniqueIndex("t_work_order_steps_kind_unique").on(t.workOrderId, t.kind),
  check("t_work_order_steps_kind_check", sql`${t.kind} in ('receiving', 'putaway', 'picking', 'labeling', 'sorting', 'container_sorting', 'shipping')`),
  check("t_work_order_steps_sequence_check", sql`typeof(${t.sequence}) = 'integer' and ${t.sequence} > 0 and ${t.sequence} <= 9007199254740991`),
]);

// 作業実績（部分数量と確定時の在庫区分）
export const tWorkResults = sqliteTable("t_work_results", {
  id: integer("id").primaryKey({ autoIncrement: true }),
  workOrderId: integer("work_order_id").notNull().references(() => tWorkOrders.id),
  // 実績が引き継ぐ在庫引当（引当なしはNULL）
  reservationId: integer("reservation_id"),
  workKind: text("work_kind").notNull(),
  quantity: integer("quantity").notNull(),
  sourceLocationId: integer("source_location_id").references(() => mLocations.id),
  destinationLocationId: integer("destination_location_id").references(() => mLocations.id),
  ownerOrgId: integer("owner_org_id").notNull().references(() => mOrgs.id),
  lotId: integer("lot_id").notNull().references(() => tLots.id),
  stockStatusId: integer("stock_status_id").notNull().references(() => mStockStatuses.id),
  deliveryToOfficeId: integer("delivery_to_office_id").references(() => mOrgOffices.id),
  containerCode: text("container_code"),
  operationKey: text("operation_key").notNull(),
  // 作成日時（UTC Unix epochミリ秒・自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
}, (t) => [
  foreignKey({ columns: [t.reservationId], foreignColumns: [tStockReservations.id] }),
  index("t_work_results_reservation_idx").on(t.reservationId),
  uniqueIndex("t_work_results_operation_key_unique").on(t.operationKey),
  index("t_work_results_order_kind_idx").on(t.workOrderId, t.workKind),
  foreignKey({ columns: [t.workOrderId, t.workKind], foreignColumns: [tWorkOrderSteps.workOrderId, tWorkOrderSteps.kind] }),
  check("t_work_results_quantity_check", sql`typeof(${t.quantity}) = 'integer' and ${t.quantity} > 0 and ${t.quantity} <= 9007199254740991`),
]);

// 在庫引当（伝票明細と在庫残高を対応付ける）
export const tStockReservations = sqliteTable("t_stock_reservations", {
  id: integer("id").primaryKey({ autoIncrement: true }),
  voucherDetailId: integer("voucher_detail_id").notNull().references(() => tVoucherDetails.id),
  stockBalanceId: integer("stock_balance_id").notNull(),
  quantity: integer("quantity").notNull(),
  consumedQuantity: integer("consumed_quantity").notNull().default(0),
  released: integer("released").notNull().default(0),
  version: integer("version").notNull().default(1),
  // 作成日時（UTC Unix epochミリ秒・自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
}, (t) => [
  foreignKey({ columns: [t.stockBalanceId], foreignColumns: [tStockBalances.id] }),
  index("t_stock_reservations_voucher_detail_idx").on(t.voucherDetailId),
  index("t_stock_reservations_balance_idx").on(t.stockBalanceId),
  check("t_stock_reservations_quantity_check", sql`typeof(${t.quantity}) = 'integer' and ${t.quantity} > 0 and ${t.quantity} <= 9007199254740991`),
  check("t_stock_reservations_consumed_check", sql`typeof(${t.consumedQuantity}) = 'integer' and ${t.consumedQuantity} >= 0 and ${t.consumedQuantity} <= ${t.quantity}`),
  check("t_stock_reservations_released_check", sql`${t.released} in (0, 1)`),
  check("t_stock_reservations_version_check", sql`typeof(${t.version}) = 'integer' and ${t.version} >= 1 and ${t.version} <= 9007199254740991`),
]);

// 在庫引当の工程間配置（同じ引当IDの数量を移動先へ引き継ぐ）
export const tStockReservationDetails = sqliteTable("t_stock_reservation_details", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 親の在庫引当ID
  reservationId: integer("reservation_id").notNull().references(() => tStockReservations.id),
  // 引当を保持する在庫残高ID
  stockBalanceId: integer("stock_balance_id").notNull(),
  // この在庫残高に残る引当数量（工程間で加減算）
  quantity: integer("quantity").notNull().default(0),
  // 作成日時（UTC Unix epochミリ秒・自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
}, (t) => [
  foreignKey({ columns: [t.stockBalanceId], foreignColumns: [tStockBalances.id] }),
  uniqueIndex("t_stock_reservation_details_balance_unique").on(t.reservationId, t.stockBalanceId),
  index("t_stock_reservation_details_balance_idx").on(t.stockBalanceId),
  check("t_stock_reservation_details_quantity_check", sql`typeof(${t.quantity}) = 'integer' and ${t.quantity} >= 0 and ${t.quantity} <= 9007199254740991`),
]);

// 棚卸（在庫キーごとの基準数量・明示計数・承認）
export const tInventoryCounts = sqliteTable("t_inventory_counts", {
  id: integer("id").primaryKey({ autoIncrement: true }),
  stockBalanceId: integer("stock_balance_id").notNull(),
  baselineQuantity: integer("baseline_quantity").notNull(),
  // 開始時点の在庫異動明細ID（異動なしは0）
  baselineMovementId: integer("baseline_movement_id").notNull().default(0),
  countedQuantity: integer("counted_quantity"),
  version: integer("version").notNull().default(1),
  approvedAt: integer("approved_at"),
  // 作成日時（UTC Unix epochミリ秒・自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
}, (t) => [
  foreignKey({ columns: [t.stockBalanceId], foreignColumns: [tStockBalances.id] }),
  index("t_inventory_counts_balance_idx").on(t.stockBalanceId),
  check("t_inventory_counts_movement_check", sql`typeof(${t.baselineMovementId}) = 'integer' and ${t.baselineMovementId} >= 0 and ${t.baselineMovementId} <= 9007199254740991`),
  check("t_inventory_counts_baseline_check", sql`typeof(${t.baselineQuantity}) = 'integer' and ${t.baselineQuantity} >= 0 and ${t.baselineQuantity} <= 9007199254740991`),
  check("t_inventory_counts_counted_check", sql`${t.countedQuantity} is null or (typeof(${t.countedQuantity}) = 'integer' and ${t.countedQuantity} >= 0 and ${t.countedQuantity} <= 9007199254740991)`),
  check("t_inventory_counts_approval_check", sql`${t.approvedAt} is null or (${t.countedQuantity} is not null and typeof(${t.approvedAt}) = 'integer')`),
  check("t_inventory_counts_version_check", sql`typeof(${t.version}) = 'integer' and ${t.version} >= 1 and ${t.version} <= 9007199254740991`),
]);

// 在庫異動
export const tStockMovements = sqliteTable("t_stock_movements", {
  workResultId: integer("work_result_id").references(() => tWorkResults.id),
  inventoryCountId: integer("inventory_count_id").references(() => tInventoryCounts.id),
  operationKey: text("operation_key"),
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
}, (t) => [
  uniqueIndex("t_stock_movements_work_result_unique").on(t.workResultId),
  uniqueIndex("t_stock_movements_inventory_count_unique").on(t.inventoryCountId),
  uniqueIndex("t_stock_movements_operation_key_unique").on(t.operationKey),
  check("t_stock_movements_source_check", sql`${t.workResultId} is null or ${t.inventoryCountId} is null`),
]);

// 在庫異動明細
export const tStockMovementDetails = sqliteTable("t_stock_movement_details", {
  movementId: integer("movement_id").notNull().references(() => tStockMovements.id),
  stockBalanceId: integer("stock_balance_id").notNull(),
  quantityDelta: integer("quantity_delta").notNull(),
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
}, (t) => [
  foreignKey({ columns: [t.stockBalanceId], foreignColumns: [tStockBalances.id] }),
  index("t_stock_movement_details_movement_idx").on(t.movementId),
  index("t_stock_movement_details_balance_idx").on(t.stockBalanceId),
  check("t_stock_movement_details_quantity_check", sql`typeof(${t.quantityDelta}) = 'integer' and ${t.quantityDelta} <> 0 and ${t.quantityDelta} between -9007199254740991 and 9007199254740991`),
]);

// 在庫残高（荷主・商品variant・ロケーション・ロット・在庫状態）
export const tStockBalances = sqliteTable("t_stock_balances", {
  // 基準取扱単位の現在数量と未消化引当数量
  quantity: integer("quantity").notNull().default(0),
  reservedQuantity: integer("reserved_quantity").notNull().default(0),
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 荷主組織ID（m_orgs参照・必須）
  ownerOrgId: integer("owner_org_id").notNull().references(() => mOrgs.id),
  // 商品バリエーションID（m_item_variants参照）
  itemVariantId: integer("item_variant_id").notNull().references(() => mItemVariants.id),
  // ロケーションID（m_locations参照・名称の有無によらず必須）
  locationId: integer("location_id").notNull().references(() => mLocations.id),
  // ロットID（t_lots参照・名称の有無によらず必須）
  lotId: integer("lot_id").notNull().references(() => tLots.id),
  // 在庫状態ID（m_stock_statuses参照）
  stockStatusId: integer("stock_status_id").notNull().references(() => mStockStatuses.id),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
}, (t) => [
  check("t_stock_balances_quantity_check", sql`typeof(${t.quantity}) = 'integer' and ${t.quantity} >= 0 and ${t.quantity} <= 9007199254740991`),
  check("t_stock_balances_reserved_check", sql`typeof(${t.reservedQuantity}) = 'integer' and ${t.reservedQuantity} >= 0 and ${t.reservedQuantity} <= ${t.quantity}`),
  uniqueIndex("t_stock_balances_stock_key_unique").on(
    t.ownerOrgId, t.itemVariantId, t.locationId, t.lotId, t.stockStatusId,
  ),
]);

// 組織設定
export const sOrgs = sqliteTable("s_orgs", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 組織ID（m_orgs参照）
  orgId: integer("org_id").notNull().references(() => mOrgs.id),
  // コード
  code: text("code").notNull(),
  // 設定値（文字列）
  value: text("value").notNull(),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
});

// 組織事業所設定
export const sOrgOffices = sqliteTable("s_org_offices", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 組織事業所ID（m_org_offices参照）
  orgOfficeId: integer("org_office_id").notNull().references(() => mOrgOffices.id),
  // コード
  code: text("code").notNull(),
  // 設定値（文字列）
  value: text("value").notNull(),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
});

// ユーザー設定
export const sUsers = sqliteTable("s_users", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // ユーザーID（m_users参照）
  userId: integer("user_id").notNull().references(() => mUsers.id),
  // コード
  code: text("code").notNull(),
  // 設定値（文字列）
  value: text("value").notNull(),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
});

// API受付の冪等性記録（業務履歴とは独立して期限切れ清掃）
export const apiRequestRecords = sqliteTable("api_request_records", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // モバイル発行の冪等性キー
  idempotencyKey: text("idempotency_key").notNull().unique(),
  // 認証主体・操作・入力の指紋
  requestFingerprint: text("request_fingerprint").notNull(),
  // 受付状態
  state: text("state", { enum: ["processing", "completed"] }).notNull(),
  // 処理所有者（旧受付は空文字から再取得可）
  ownerToken: text("owner_token").notNull().default(""),
  // 所有権を再取得可能になる日時
  leaseExpiresAt: integer("lease_expires_at").notNull().default(0),
  // 保存済みHTTPステータス
  responseStatus: integer("response_status"),
  // 保存済みJSON応答
  responseBodyJson: text("response_body_json"),
  // 受付日時（UTC Unix epochミリ秒）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // キー発行から1時間の失効日時
  expiresAt: integer("expires_at").notNull(),
}, (t) => [
  index("api_request_records_expires_at_idx").on(t.expiresAt),
  check("api_request_records_state_check", sql`${t.state} in ('processing', 'completed')`),
]);

// 伝票ファイル取り込みジョブ
export const tVoucherImportJobs = sqliteTable("t_voucher_import_jobs", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // ジョブ作成操作キー（受付記録清掃後も保持）
  creationKey: text("creation_key").notNull().unique(),
  // 元ファイル名
  fileName: text("file_name").notNull(),
  // 外部形式識別（未指定はNULL）
  sourceFormat: text("source_format"),
  // 選択したCSV設定（旧ジョブはNULL）
  csvSettingId: integer("csv_setting_id").references(() => sCsvImportSettings.id),
  // ファイル全体の伝票種別（旧ジョブはNULL）
  voucherType: text("voucher_type"),
  // 受付時に確定した組織・事業所とマッピング定義のJSON
  csvMappingSnapshotJson: text("csv_mapping_snapshot_json"),
  // サーバーが発行するR2オブジェクトキー
  objectKey: text("object_key").notNull().unique(),
  // ジョブ状態
  state: text("state", { enum: ["pending_upload", "queued", "processing", "completed", "failed"] }).notNull(),
  // 取り込み処理の所有者
  ownerToken: text("owner_token"),
  // 取り込み処理の再取得期限
  leaseExpiresAt: integer("lease_expires_at"),
  // アップロード内容のSHA-256
  contentSha256: text("content_sha256"),
  // CSVの文字コード
  encoding: text("encoding", { enum: ["utf-8", "shift_jis"] }).notNull().default("utf-8"),
  // 拒否理由（正常時NULL）
  errorCode: text("error_code"),
  // 保存した明細件数
  processedRecordCount: integer("processed_record_count").notNull().default(0),
  // 作成日時（UTC Unix epochミリ秒・自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
}, (t) => [check("t_voucher_import_jobs_state_check", sql`${t.state} in ('pending_upload', 'queued', 'processing', 'completed', 'failed')`)]);

// 組織共通または事業所専用のCSV取り込み設定
export const sCsvImportSettings = sqliteTable("s_csv_import_settings", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 設定の所属組織
  orgId: integer("org_id").notNull().references(() => mOrgs.id),
  // 設定の所属事業所（NULLなら組織共通）
  orgOfficeId: integer("org_office_id"),
  // 同じ設定範囲内の識別コード
  code: text("code").notNull(),
  // 設定名称
  name: text("name").notNull(),
  // 先頭から読み飛ばすCSVレコード数
  skipRecords: integer("skip_records").notNull().default(0),
  // 楽観ロック用の版番号
  version: integer("version").notNull().default(1),
  // 現在の版を作成した操作キー（旧設定はNULL）
  lastOperationKey: text("last_operation_key"),
  // 作成日時（UTC Unix epochミリ秒・自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
}, (t) => [
  uniqueIndex("s_csv_import_settings_operation_key_unique").on(t.lastOperationKey),
  check("s_csv_import_settings_version_check", sql`typeof(${t.version}) = 'integer' and ${t.version} >= 1 and ${t.version} <= 9007199254740991`),
  foreignKey({ columns: [t.orgId, t.orgOfficeId], foreignColumns: [mOrgOffices.orgId, mOrgOffices.id] }),
  uniqueIndex("s_csv_import_settings_org_code_unique").on(t.orgId, t.code).where(sql`${t.orgOfficeId} is null`),
  uniqueIndex("s_csv_import_settings_office_code_unique").on(t.orgId, t.orgOfficeId, t.code).where(sql`${t.orgOfficeId} is not null`),
  check("s_csv_import_settings_skip_records_check", sql`typeof(${t.skipRecords}) = 'integer' and ${t.skipRecords} >= 0`),
]);

// ファイル全体に指定する伝票種別ごとのCSVマッピング
export const sCsvImportMappings = sqliteTable("s_csv_import_mappings", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 親のCSV取り込み設定
  settingId: integer("setting_id").notNull().references(() => sCsvImportSettings.id),
  // ファイル全体に指定する内部伝票種別
  voucherType: text("voucher_type").notNull(),
  // 作成日時（UTC Unix epochミリ秒・自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
}, (t) => [
  uniqueIndex("s_csv_import_mappings_type_unique").on(t.settingId, t.voucherType),
]);

// 指定した伝票種別に適用するCSV列と業務項目の割当
export const sCsvImportMappingColumns = sqliteTable("s_csv_import_mapping_columns", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 親の種別マッピング
  mappingId: integer("mapping_id").notNull().references(() => sCsvImportMappings.id),
  // 値を取り出すCSV列番号（1始まり）
  columnNumber: integer("column_number").notNull(),
  // 許可された業務項目キー
  targetField: text("target_field", { enum: VOUCHER_CSV_TARGET_FIELDS }).notNull(),
  // 作成日時（UTC Unix epochミリ秒・自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
}, (t) => [
  uniqueIndex("s_csv_import_mapping_columns_target_unique").on(t.mappingId, t.targetField),
  check("s_csv_import_mapping_columns_number_check", sql`typeof(${t.columnNumber}) = 'integer' and ${t.columnNumber} >= 1`),
  check("s_csv_import_mapping_columns_target_check", sql.raw(`target_field in (${VOUCHER_CSV_TARGET_FIELDS.map((field) => `'${field}'`).join(", ")})`)),
]);
