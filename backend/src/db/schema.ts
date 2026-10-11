import { sql } from "drizzle-orm";
import { check, foreignKey, index, integer, numeric, sqliteTable, text, uniqueIndex } from "drizzle-orm/sqlite-core";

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
});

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
  // 名称（無名の場合はNULL）
  name: text("name"),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
});

// 取引（伝票番号を保持）
export const tTransactions = sqliteTable("t_transactions", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 伝票番号（取引側で保持）
  voucherNumber: text("voucher_number").notNull(),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
});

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
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
});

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
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
}, (t) => [
  check("t_voucher_details_package_quantity_check", sql`typeof(${t.packageQuantity}) = 'integer' and ${t.packageQuantity} >= 0`),
  check("t_voucher_details_loose_quantity_check", sql`typeof(${t.looseQuantity}) = 'integer' and ${t.looseQuantity} >= 0`),
  check("t_voucher_details_units_per_package_check", sql`typeof(${t.unitsPerPackage}) = 'integer' and ${t.unitsPerPackage} >= 1`),
  check("t_voucher_details_transaction_line_check", sql`typeof(${t.transactionLineNumber}) = 'integer' and ${t.transactionLineNumber} >= 1`),
]);

// 在庫異動
export const tStockMovements = sqliteTable("t_stock_movements", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
});

// 在庫異動明細
export const tStockMovementDetails = sqliteTable("t_stock_movement_details", {
  // ID（DB自動採番）
  id: integer("id").primaryKey({ autoIncrement: true }),
  // 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
  createdAt: integer("created_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
  // 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
  updatedAt: integer("updated_at").notNull().default(sql`(cast(unixepoch('subsec') * 1000 as integer))`),
});

// 在庫残高（荷主・商品variant・ロケーション・ロット・在庫状態）
export const tStockBalances = sqliteTable("t_stock_balances", {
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

// テナント接続の疎通確認レコード
export const probeRecords = sqliteTable("probe_records", {
  // 疎通確認レコードID
  id: text("id").primaryKey(),
  // 疎通確認用表示ラベル
  label: text("label").notNull(),
  // 疎通確認用有効フラグ
  enabled: integer("enabled").notNull(),
  // 疎通確認用注記（NULL可）
  note: text("note"),
});

// A completed action is retained so retries with the same key return one result.
// 操作の冪等性と再送結果の保持
export const operationRecords = sqliteTable("operation_records", {
  // 操作ID
  operationId: text("operation_id").primaryKey(),
  // 冪等性キー
  idempotencyKey: text("idempotency_key").notNull().unique(),
  // クライアント操作ID
  clientOperationId: text("client_operation_id").notNull().unique(),
  // 要求内容の指紋
  requestFingerprint: text("request_fingerprint").notNull(),
  // 確定結果JSON
  resultJson: text("result_json").notNull(),
  // Insert trigger stamps this for every repository without duplicating clock logic.
  // 記録作成日時（UTC Unix epochミリ秒・挿入triggerで自動設定）
  createdAt: integer("created_at").notNull().default(0),
}, (t) => [index("operation_records_created_at_idx").on(t.createdAt)]);
