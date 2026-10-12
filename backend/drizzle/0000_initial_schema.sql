-- コード区分（親区分を参照）
CREATE TABLE `m_code_types` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- コード
	`code` text NOT NULL,
	-- 名称
	`name` text NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
	`deleted_at` integer,
	-- 親コード区分ID（m_code_types参照・ルートはNULL）
	`parent_code_type_id` integer,
	FOREIGN KEY (`parent_code_type_id`) REFERENCES `m_code_types`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
-- コード
CREATE TABLE `m_codes` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- コード
	`code` text NOT NULL,
	-- 名称
	`name` text NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
	`deleted_at` integer,
	-- コード区分ID（m_code_types参照）
	`code_type_id` integer NOT NULL,
	FOREIGN KEY (`code_type_id`) REFERENCES `m_code_types`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
-- 商品カテゴリ
CREATE TABLE `m_item_categories` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
	`deleted_at` integer
);
--> statement-breakpoint
-- 商品荷姿
CREATE TABLE `m_item_packages` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
	`deleted_at` integer,
	-- 商品ID（m_items参照）
	`item_id` integer NOT NULL,
	-- 荷姿単位ID（m_quantity_units参照）
	`package_unit_id` integer NOT NULL,
	-- 1荷姿の内容数量（整数・重量換算なし）
	`package_quantity` integer NOT NULL,
	-- 内容数量単位ID（m_quantity_units参照）
	`content_unit_id` integer NOT NULL,
	-- JANコード（先頭ゼロを保持）
	`jan_code` text,
	-- ITFコード（先頭ゼロを保持）
	`itf_code` text,
	-- GTIN（先頭ゼロを保持）
	`gtin` text,
	FOREIGN KEY (`item_id`) REFERENCES `m_items`(`id`) ON UPDATE no action ON DELETE cascade,
	FOREIGN KEY (`package_unit_id`) REFERENCES `m_quantity_units`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`content_unit_id`) REFERENCES `m_quantity_units`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "m_item_packages_quantity_integer_check" CHECK(typeof("m_item_packages"."package_quantity") = 'integer')
);
--> statement-breakpoint
-- 商品バリエーション（荷姿に所属）
CREATE TABLE `m_item_variants` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
	`deleted_at` integer,
	-- 商品荷姿ID（m_item_packages参照）
	`item_package_id` integer NOT NULL,
	-- 産地（NULL可）
	`origin` text,
	-- 規格（NULL可）
	`specification` text,
	FOREIGN KEY (`item_package_id`) REFERENCES `m_item_packages`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
-- 商品
CREATE TABLE `m_items` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- コード
	`code` text NOT NULL,
	-- 商品カテゴリID（m_item_categories参照）
	`item_category_id` integer NOT NULL,
	-- 定貫・不定貫区分（fixed／variable）
	`weight_type` text NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
	`deleted_at` integer,
	FOREIGN KEY (`item_category_id`) REFERENCES `m_item_categories`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "m_items_weight_type_check" CHECK("m_items"."weight_type" in ('fixed', 'variable'))
);
--> statement-breakpoint
CREATE UNIQUE INDEX `m_items_code_unique` ON `m_items` (`code`);--> statement-breakpoint
-- ロケーショングループ
CREATE TABLE `m_location_groups` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
	`deleted_at` integer
);
--> statement-breakpoint
-- ロケーション（親子階層・無名可）
CREATE TABLE `m_locations` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
	`deleted_at` integer,
	-- 名称（無名の場合はNULL）
	`name` text,
	-- 親ロケーションID（m_locations参照・ルートはNULL）
	`parent_location_id` integer,
	FOREIGN KEY (`parent_location_id`) REFERENCES `m_locations`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
-- 物流在庫区分（TC1・TC2・DC）
CREATE TABLE `m_logistics_stock_types` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- コード
	`code` text NOT NULL,
	-- 名称
	`name` text NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
	`deleted_at` integer
);
--> statement-breakpoint
CREATE UNIQUE INDEX `m_logistics_stock_types_code_unique` ON `m_logistics_stock_types` (`code`);--> statement-breakpoint
-- 組織事業所
CREATE TABLE `m_org_offices` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- コード
	`code` text NOT NULL,
	-- 名称
	`name` text NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
	`deleted_at` integer,
	-- 組織ID（m_orgs参照）
	`org_id` integer NOT NULL,
	FOREIGN KEY (`org_id`) REFERENCES `m_orgs`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
-- 組織
CREATE TABLE `m_orgs` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- コード
	`code` text NOT NULL,
	-- 名称
	`name` text NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
	`deleted_at` integer
);
--> statement-breakpoint
-- 数量単位
CREATE TABLE `m_quantity_units` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- コード
	`code` text NOT NULL,
	-- 名称
	`name` text NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
	`deleted_at` integer
);
--> statement-breakpoint
CREATE UNIQUE INDEX `m_quantity_units_code_unique` ON `m_quantity_units` (`code`);--> statement-breakpoint
-- 在庫状態
CREATE TABLE `m_stock_statuses` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
	`deleted_at` integer
);
--> statement-breakpoint
-- ユーザーと組織の関連
CREATE TABLE `m_user_org_relations` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
	`deleted_at` integer,
	-- 組織ID（m_orgs参照）
	`org_id` integer NOT NULL,
	-- ユーザーID（m_users参照）
	`user_id` integer NOT NULL,
	FOREIGN KEY (`org_id`) REFERENCES `m_orgs`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`user_id`) REFERENCES `m_users`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
-- ユーザー
CREATE TABLE `m_users` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 論理削除日時（UTC Unix epochミリ秒・NULLは未削除）
	`deleted_at` integer,
	-- 組織ID（m_orgs参照）
	`org_id` integer NOT NULL,
	FOREIGN KEY (`org_id`) REFERENCES `m_orgs`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint





-- 組織事業所設定
CREATE TABLE `s_org_offices` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 組織事業所ID（m_org_offices参照）
	`org_office_id` integer NOT NULL,
	-- コード
	`code` text NOT NULL,
	-- 設定値（文字列）
	`value` text NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	FOREIGN KEY (`org_office_id`) REFERENCES `m_org_offices`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
-- 組織設定
CREATE TABLE `s_orgs` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 組織ID（m_orgs参照）
	`org_id` integer NOT NULL,
	-- コード
	`code` text NOT NULL,
	-- 設定値（文字列）
	`value` text NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	FOREIGN KEY (`org_id`) REFERENCES `m_orgs`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
-- ユーザー設定
CREATE TABLE `s_users` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- ユーザーID（m_users参照）
	`user_id` integer NOT NULL,
	-- コード
	`code` text NOT NULL,
	-- 設定値（文字列）
	`value` text NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	FOREIGN KEY (`user_id`) REFERENCES `m_users`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
-- ロット（無名可）
CREATE TABLE `t_lots` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 名称（無名の場合はNULL）
	`name` text,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL
);
--> statement-breakpoint
-- 在庫残高（荷主・商品variant・ロケーション・ロット・在庫状態）
CREATE TABLE `t_stock_balances` (
	`quantity` integer DEFAULT 0 NOT NULL,
	`reserved_quantity` integer DEFAULT 0 NOT NULL,
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 荷主組織ID（m_orgs参照・必須）
	`owner_org_id` integer NOT NULL,
	-- 商品バリエーションID（m_item_variants参照）
	`item_variant_id` integer NOT NULL,
	-- ロケーションID（m_locations参照・名称の有無によらず必須）
	`location_id` integer NOT NULL,
	-- ロットID（t_lots参照・名称の有無によらず必須）
	`lot_id` integer NOT NULL,
	-- 在庫状態ID（m_stock_statuses参照）
	`stock_status_id` integer NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	FOREIGN KEY (`owner_org_id`) REFERENCES `m_orgs`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`item_variant_id`) REFERENCES `m_item_variants`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`location_id`) REFERENCES `m_locations`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`lot_id`) REFERENCES `t_lots`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`stock_status_id`) REFERENCES `m_stock_statuses`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "t_stock_balances_quantity_check" CHECK(typeof("t_stock_balances"."quantity") = 'integer' and "t_stock_balances"."quantity" >= 0 and "t_stock_balances"."quantity" <= 9007199254740991),
	CONSTRAINT "t_stock_balances_reserved_check" CHECK(typeof("t_stock_balances"."reserved_quantity") = 'integer' and "t_stock_balances"."reserved_quantity" >= 0 and "t_stock_balances"."reserved_quantity" <= "t_stock_balances"."quantity")
);
--> statement-breakpoint

-- 在庫異動明細
CREATE TABLE `t_stock_movement_details` (
	`movement_id` integer NOT NULL,
	`stock_balance_id` integer NOT NULL,
	`quantity_delta` integer NOT NULL,
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	FOREIGN KEY (`movement_id`) REFERENCES `t_stock_movements`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`stock_balance_id`) REFERENCES `t_stock_balances`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "t_stock_movement_details_quantity_check" CHECK(typeof("t_stock_movement_details"."quantity_delta") = 'integer' and "t_stock_movement_details"."quantity_delta" <> 0 and "t_stock_movement_details"."quantity_delta" between -9007199254740991 and 9007199254740991)
);
--> statement-breakpoint
-- 在庫異動
CREATE TABLE `t_stock_movements` (
	`work_result_id` integer,
	`inventory_count_id` integer,
	`operation_key` text,
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	FOREIGN KEY (`work_result_id`) REFERENCES `t_work_results`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`inventory_count_id`) REFERENCES `t_inventory_counts`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "t_stock_movements_source_check" CHECK("t_stock_movements"."work_result_id" is null or "t_stock_movements"."inventory_count_id" is null)
);
--> statement-breakpoint
-- 取引（伝票番号を保持）
CREATE TABLE `t_transactions` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 伝票番号（取引側で保持）
	`voucher_number` text NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL
);
--> statement-breakpoint
-- 伝票明細
CREATE TABLE `t_voucher_details` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 伝票ID（t_vouchers参照）
	`voucher_id` integer NOT NULL,
	-- 商品バリエーションID（m_item_variants参照）
	`item_variant_id` integer NOT NULL,
	-- 荷姿数量（0以上の整数）
	`package_quantity` integer NOT NULL,
	-- バラ数量（0以上の整数）
	`loose_quantity` integer NOT NULL,
	-- 入数（1以上の整数）
	`units_per_package` integer NOT NULL,
	-- 単位重量（NUMERIC・単位と精度は未定・NULL可）
	`unit_weight` numeric,
	-- 取引行番号（1以上の整数）
	`transaction_line_number` integer NOT NULL,
	-- 物流在庫区分ID（m_logistics_stock_types参照・在庫状態とは独立）
	`logistics_stock_type_id` integer NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	FOREIGN KEY (`voucher_id`) REFERENCES `t_vouchers`(`id`) ON UPDATE no action ON DELETE cascade,
	FOREIGN KEY (`item_variant_id`) REFERENCES `m_item_variants`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`logistics_stock_type_id`) REFERENCES `m_logistics_stock_types`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "t_voucher_details_package_quantity_check" CHECK(typeof("t_voucher_details"."package_quantity") = 'integer' and "t_voucher_details"."package_quantity" >= 0),
	CONSTRAINT "t_voucher_details_loose_quantity_check" CHECK(typeof("t_voucher_details"."loose_quantity") = 'integer' and "t_voucher_details"."loose_quantity" >= 0),
	CONSTRAINT "t_voucher_details_units_per_package_check" CHECK(typeof("t_voucher_details"."units_per_package") = 'integer' and "t_voucher_details"."units_per_package" >= 1),
	CONSTRAINT "t_voucher_details_transaction_line_check" CHECK(typeof("t_voucher_details"."transaction_line_number") = 'integer' and "t_voucher_details"."transaction_line_number" >= 1)
);
--> statement-breakpoint
-- 伝票（入荷・入庫・出庫・出荷などの予定）
CREATE TABLE `t_vouchers` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 取引ID（t_transactions参照）
	`transaction_id` integer NOT NULL,
	-- 伝票種別
	`voucher_type` text NOT NULL,
	-- 出荷予定日（YYYY-MM-DD・NULL可）
	`planned_shipment_date` text,
	-- 入荷予定日（YYYY-MM-DD・NULL可）
	`planned_receipt_date` text,
	-- 作業予定日（YYYY-MM-DD・NULL可）
	`planned_work_date` text,
	-- 納品元事業所ID（m_org_offices参照・NULL可）
	`delivery_from_office_id` integer,
	-- 納品先事業所ID（m_org_offices参照・NULL可）
	`delivery_to_office_id` integer,
	-- 最終納品先事業所ID（m_org_offices参照・NULL可）
	`final_delivery_to_office_id` integer,
	-- 備考（NULL可）
	`remarks` text,
	-- 作成日時（UTC Unix epochミリ秒・作成時に自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・作成時と更新時に自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	FOREIGN KEY (`transaction_id`) REFERENCES `t_transactions`(`id`) ON UPDATE no action ON DELETE cascade,
	FOREIGN KEY (`delivery_from_office_id`) REFERENCES `m_org_offices`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`delivery_to_office_id`) REFERENCES `m_org_offices`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`final_delivery_to_office_id`) REFERENCES `m_org_offices`(`id`) ON UPDATE no action ON DELETE no action
);

--> statement-breakpoint
CREATE TRIGGER `m_orgs_updated_at` AFTER UPDATE ON `m_orgs`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `m_orgs` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `m_org_offices_updated_at` AFTER UPDATE ON `m_org_offices`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `m_org_offices` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `m_users_updated_at` AFTER UPDATE ON `m_users`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `m_users` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `m_user_org_relations_updated_at` AFTER UPDATE ON `m_user_org_relations`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `m_user_org_relations` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `m_code_types_updated_at` AFTER UPDATE ON `m_code_types`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `m_code_types` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `m_codes_updated_at` AFTER UPDATE ON `m_codes`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `m_codes` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `m_quantity_units_updated_at` AFTER UPDATE ON `m_quantity_units`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `m_quantity_units` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `m_items_updated_at` AFTER UPDATE ON `m_items`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `m_items` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `m_item_packages_updated_at` AFTER UPDATE ON `m_item_packages`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `m_item_packages` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `m_item_variants_updated_at` AFTER UPDATE ON `m_item_variants`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `m_item_variants` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `m_item_categories_updated_at` AFTER UPDATE ON `m_item_categories`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `m_item_categories` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `m_location_groups_updated_at` AFTER UPDATE ON `m_location_groups`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `m_location_groups` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `m_stock_statuses_updated_at` AFTER UPDATE ON `m_stock_statuses`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `m_stock_statuses` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `m_logistics_stock_types_updated_at` AFTER UPDATE ON `m_logistics_stock_types`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `m_logistics_stock_types` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `m_locations_updated_at` AFTER UPDATE ON `m_locations`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `m_locations` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `t_lots_updated_at` AFTER UPDATE ON `t_lots`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `t_lots` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `t_transactions_updated_at` AFTER UPDATE ON `t_transactions`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `t_transactions` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `t_vouchers_updated_at` AFTER UPDATE ON `t_vouchers`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `t_vouchers` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `t_voucher_details_updated_at` AFTER UPDATE ON `t_voucher_details`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `t_voucher_details` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `t_stock_movements_updated_at` AFTER UPDATE ON `t_stock_movements`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `t_stock_movements` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `t_stock_movement_details_updated_at` AFTER UPDATE ON `t_stock_movement_details`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `t_stock_movement_details` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `t_stock_balances_updated_at` AFTER UPDATE ON `t_stock_balances`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `t_stock_balances` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `s_orgs_updated_at` AFTER UPDATE ON `s_orgs`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `s_orgs` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `s_org_offices_updated_at` AFTER UPDATE ON `s_org_offices`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `s_org_offices` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `s_users_updated_at` AFTER UPDATE ON `s_users`
WHEN NEW.updated_at = OLD.updated_at
  AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
  UPDATE `s_users` SET updated_at = cast(unixepoch('subsec') * 1000 as integer)
  WHERE id = NEW.id;
END;

--> statement-breakpoint

-- API受付の冪等性記録
CREATE TABLE `api_request_records` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- モバイル発行の冪等性キー
	`idempotency_key` text NOT NULL,
	-- 認証主体・操作・入力の指紋
	`request_fingerprint` text NOT NULL,
	-- 処理状態
	`state` text NOT NULL,
	-- 保存済みHTTPステータス
	`response_status` integer,
	-- 保存済みJSON応答
	`response_body_json` text,
	-- 作成日時（UTC Unix epochミリ秒・自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- キー発行から1時間の失効日時
	`expires_at` integer NOT NULL,
	CONSTRAINT "api_request_records_state_check" CHECK("api_request_records"."state" in ('processing', 'completed'))
);
--> statement-breakpoint
CREATE UNIQUE INDEX `api_request_records_idempotency_key_unique` ON `api_request_records` (`idempotency_key`);--> statement-breakpoint
CREATE INDEX `api_request_records_expires_at_idx` ON `api_request_records` (`expires_at`);--> statement-breakpoint
-- 伝票ファイル取り込みジョブ
CREATE TABLE `t_voucher_import_jobs` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- ジョブ作成操作キー（受付記録清掃後も保持）
	`creation_key` text NOT NULL,
	-- 元ファイル名
	`file_name` text NOT NULL,
	-- 外部形式識別（未指定はNULL）
	`source_format` text,
	-- サーバー発行R2オブジェクトキー
	`object_key` text NOT NULL,
	-- 処理状態
	`state` text NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	CONSTRAINT "t_voucher_import_jobs_state_check" CHECK("t_voucher_import_jobs"."state" in ('pending_upload', 'queued', 'processing', 'completed', 'failed'))
);
--> statement-breakpoint
CREATE UNIQUE INDEX `t_voucher_import_jobs_creation_key_unique` ON `t_voucher_import_jobs` (`creation_key`);--> statement-breakpoint
CREATE UNIQUE INDEX `t_voucher_import_jobs_object_key_unique` ON `t_voucher_import_jobs` (`object_key`);
--> statement-breakpoint
CREATE TRIGGER `t_voucher_import_jobs_updated_at` AFTER UPDATE ON `t_voucher_import_jobs`
WHEN NEW.updated_at = OLD.updated_at
 AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
 UPDATE `t_voucher_import_jobs` SET updated_at = cast(unixepoch('subsec') * 1000 as integer) WHERE id = NEW.id;
END;

--> statement-breakpoint
-- CSV列番号と業務項目の割当
CREATE TABLE `s_csv_import_mapping_columns` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 親の種別マッピングID
	`mapping_id` integer NOT NULL,
	-- CSV列番号（1始まり）
	`column_number` integer NOT NULL,
	-- 許可された業務項目キー
	`target_field` text NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	FOREIGN KEY (`mapping_id`) REFERENCES `s_csv_import_mappings`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "s_csv_import_mapping_columns_number_check" CHECK(typeof("s_csv_import_mapping_columns"."column_number") = 'integer' and "s_csv_import_mapping_columns"."column_number" >= 1),
	CONSTRAINT "s_csv_import_mapping_columns_target_check" CHECK(target_field in ('transaction.voucherNumber', 'voucher.plannedShipmentDate', 'voucher.plannedReceiptDate', 'voucher.plannedWorkDate', 'voucher.deliveryFromOfficeId', 'voucher.deliveryToOfficeId', 'voucher.finalDeliveryToOfficeId', 'voucher.remarks', 'detail.itemVariantId', 'detail.packageQuantity', 'detail.looseQuantity', 'detail.unitsPerPackage', 'detail.unitWeight', 'detail.transactionLineNumber', 'detail.logisticsStockTypeCode', 'transaction.importKey', 'voucher.importKey', 'detail.importKey'))
);
--> statement-breakpoint
CREATE UNIQUE INDEX `s_csv_import_mapping_columns_target_unique` ON `s_csv_import_mapping_columns` (`mapping_id`,`target_field`);--> statement-breakpoint
-- ファイル全体の伝票種別ごとのマッピング
CREATE TABLE `s_csv_import_mappings` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 親のCSV設定ID
	`setting_id` integer NOT NULL,
	-- ファイル全体に指定する内部伝票種別
	`voucher_type` text NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	FOREIGN KEY (`setting_id`) REFERENCES `s_csv_import_settings`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
CREATE UNIQUE INDEX `s_csv_import_mappings_type_unique` ON `s_csv_import_mappings` (`setting_id`,`voucher_type`);--> statement-breakpoint
-- 組織・事業所別CSV取り込み設定
CREATE TABLE `s_csv_import_settings` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 設定の所属組織ID
	`org_id` integer NOT NULL,
	-- 設定の所属事業所ID（NULLは組織共通）
	`org_office_id` integer,
	-- 設定範囲内の識別コード
	`code` text NOT NULL,
	-- 設定名称
	`name` text NOT NULL,
	-- 先頭から読み飛ばすCSVレコード数
	`skip_records` integer DEFAULT 0 NOT NULL,
	-- 楽観ロック用の版番号
	`version` integer DEFAULT 1 NOT NULL,
	-- 最後に更新を確定した冪等キー
	`last_operation_key` text,
	-- 作成日時（UTC Unix epochミリ秒・自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	FOREIGN KEY (`org_id`) REFERENCES `m_orgs`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`org_id`,`org_office_id`) REFERENCES `m_org_offices`(`org_id`,`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "s_csv_import_settings_version_check" CHECK(typeof("s_csv_import_settings"."version") = 'integer' and "s_csv_import_settings"."version" >= 1 and "s_csv_import_settings"."version" <= 9007199254740991),
	CONSTRAINT "s_csv_import_settings_skip_records_check" CHECK(typeof("s_csv_import_settings"."skip_records") = 'integer' and "s_csv_import_settings"."skip_records" >= 0)
);
--> statement-breakpoint
CREATE UNIQUE INDEX `s_csv_import_settings_org_code_unique` ON `s_csv_import_settings` (`org_id`,`code`) WHERE "s_csv_import_settings"."org_office_id" is null;--> statement-breakpoint
CREATE UNIQUE INDEX `s_csv_import_settings_office_code_unique` ON `s_csv_import_settings` (`org_id`,`org_office_id`,`code`) WHERE "s_csv_import_settings"."org_office_id" is not null;--> statement-breakpoint
CREATE UNIQUE INDEX `s_csv_import_settings_operation_key_unique` ON `s_csv_import_settings` (`last_operation_key`);--> statement-breakpoint
ALTER TABLE `t_voucher_import_jobs` ADD `csv_setting_id` integer REFERENCES s_csv_import_settings(id);--> statement-breakpoint
ALTER TABLE `t_voucher_import_jobs` ADD `voucher_type` text;--> statement-breakpoint
ALTER TABLE `t_voucher_import_jobs` ADD `csv_mapping_snapshot_json` text;--> statement-breakpoint
CREATE UNIQUE INDEX `m_org_offices_org_id_id_unique` ON `m_org_offices` (`org_id`,`id`);
--> statement-breakpoint
CREATE TRIGGER `s_csv_import_settings_updated_at` AFTER UPDATE ON `s_csv_import_settings`
WHEN NEW.updated_at = OLD.updated_at
 AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
 UPDATE `s_csv_import_settings` SET updated_at = cast(unixepoch('subsec') * 1000 as integer) WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `s_csv_import_mappings_updated_at` AFTER UPDATE ON `s_csv_import_mappings`
WHEN NEW.updated_at = OLD.updated_at
 AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
 UPDATE `s_csv_import_mappings` SET updated_at = cast(unixepoch('subsec') * 1000 as integer) WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE TRIGGER `s_csv_import_mapping_columns_updated_at` AFTER UPDATE ON `s_csv_import_mapping_columns`
WHEN NEW.updated_at = OLD.updated_at
 AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
 UPDATE `s_csv_import_mapping_columns` SET updated_at = cast(unixepoch('subsec') * 1000 as integer) WHERE id = NEW.id;
END;

--> statement-breakpoint
CREATE UNIQUE INDEX `t_stock_balances_stock_key_unique` ON `t_stock_balances` (`owner_org_id`,`item_variant_id`,`location_id`,`lot_id`,`stock_status_id`);

--> statement-breakpoint
CREATE INDEX `t_stock_movement_details_movement_idx` ON `t_stock_movement_details` (`movement_id`);
--> statement-breakpoint
CREATE INDEX `t_stock_movement_details_balance_idx` ON `t_stock_movement_details` (`stock_balance_id`);

--> statement-breakpoint
CREATE UNIQUE INDEX `t_stock_movements_work_result_unique` ON `t_stock_movements` (`work_result_id`);
--> statement-breakpoint
CREATE UNIQUE INDEX `t_stock_movements_inventory_count_unique` ON `t_stock_movements` (`inventory_count_id`);
--> statement-breakpoint
CREATE UNIQUE INDEX `t_stock_movements_operation_key_unique` ON `t_stock_movements` (`operation_key`);

--> statement-breakpoint
-- 棚卸（在庫キーごとの基準数量・明示計数・承認）
CREATE TABLE `t_inventory_counts` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`stock_balance_id` integer NOT NULL,
	`baseline_quantity` integer NOT NULL,
	`baseline_movement_id` integer DEFAULT 0 NOT NULL,
	`counted_quantity` integer,
	`version` integer DEFAULT 1 NOT NULL,
	`approved_at` integer,
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	FOREIGN KEY (`stock_balance_id`) REFERENCES `t_stock_balances`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "t_inventory_counts_movement_check" CHECK(typeof("t_inventory_counts"."baseline_movement_id") = 'integer' and "t_inventory_counts"."baseline_movement_id" >= 0 and "t_inventory_counts"."baseline_movement_id" <= 9007199254740991),
	CONSTRAINT "t_inventory_counts_baseline_check" CHECK(typeof("t_inventory_counts"."baseline_quantity") = 'integer' and "t_inventory_counts"."baseline_quantity" >= 0 and "t_inventory_counts"."baseline_quantity" <= 9007199254740991),
	CONSTRAINT "t_inventory_counts_counted_check" CHECK("t_inventory_counts"."counted_quantity" is null or (typeof("t_inventory_counts"."counted_quantity") = 'integer' and "t_inventory_counts"."counted_quantity" >= 0 and "t_inventory_counts"."counted_quantity" <= 9007199254740991)),
	CONSTRAINT "t_inventory_counts_approval_check" CHECK("t_inventory_counts"."approved_at" is null or ("t_inventory_counts"."counted_quantity" is not null and typeof("t_inventory_counts"."approved_at") = 'integer')),
	CONSTRAINT "t_inventory_counts_version_check" CHECK(typeof("t_inventory_counts"."version") = 'integer' and "t_inventory_counts"."version" >= 1 and "t_inventory_counts"."version" <= 9007199254740991)
);

--> statement-breakpoint
CREATE INDEX `t_inventory_counts_balance_idx` ON `t_inventory_counts` (`stock_balance_id`);

--> statement-breakpoint
CREATE TRIGGER `t_inventory_counts_updated_at` AFTER UPDATE ON `t_inventory_counts`
WHEN NEW.updated_at = OLD.updated_at
 AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
 UPDATE `t_inventory_counts` SET updated_at = cast(unixepoch('subsec') * 1000 as integer) WHERE id = NEW.id;
END;

--> statement-breakpoint
-- 在庫引当（伝票明細と在庫残高の対応）
CREATE TABLE `t_stock_reservations` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`voucher_detail_id` integer NOT NULL,
	`stock_balance_id` integer NOT NULL,
	`quantity` integer NOT NULL,
	`consumed_quantity` integer DEFAULT 0 NOT NULL,
	`released` integer DEFAULT 0 NOT NULL,
	`version` integer DEFAULT 1 NOT NULL,
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	FOREIGN KEY (`voucher_detail_id`) REFERENCES `t_voucher_details`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`stock_balance_id`) REFERENCES `t_stock_balances`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "t_stock_reservations_quantity_check" CHECK(typeof("t_stock_reservations"."quantity") = 'integer' and "t_stock_reservations"."quantity" > 0 and "t_stock_reservations"."quantity" <= 9007199254740991),
	CONSTRAINT "t_stock_reservations_consumed_check" CHECK(typeof("t_stock_reservations"."consumed_quantity") = 'integer' and "t_stock_reservations"."consumed_quantity" >= 0 and "t_stock_reservations"."consumed_quantity" <= "t_stock_reservations"."quantity"),
	CONSTRAINT "t_stock_reservations_released_check" CHECK("t_stock_reservations"."released" in (0, 1)),
	CONSTRAINT "t_stock_reservations_version_check" CHECK(typeof("t_stock_reservations"."version") = 'integer' and "t_stock_reservations"."version" >= 1 and "t_stock_reservations"."version" <= 9007199254740991)
);

--> statement-breakpoint
CREATE INDEX `t_stock_reservations_voucher_detail_idx` ON `t_stock_reservations` (`voucher_detail_id`);

--> statement-breakpoint
CREATE INDEX `t_stock_reservations_balance_idx` ON `t_stock_reservations` (`stock_balance_id`);

--> statement-breakpoint
CREATE TRIGGER `t_stock_reservations_updated_at` AFTER UPDATE ON `t_stock_reservations`
WHEN NEW.updated_at = OLD.updated_at
 AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
 UPDATE `t_stock_reservations` SET updated_at = cast(unixepoch('subsec') * 1000 as integer) WHERE id = NEW.id;
END;

--> statement-breakpoint
-- 作業指示内の工程順序
CREATE TABLE `t_work_order_steps` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`work_order_id` integer NOT NULL,
	`kind` text NOT NULL,
	`sequence` integer NOT NULL,
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	FOREIGN KEY (`work_order_id`) REFERENCES `t_work_orders`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "t_work_order_steps_kind_check" CHECK("t_work_order_steps"."kind" in ('receiving', 'putaway', 'picking', 'labeling', 'sorting', 'container_sorting', 'shipping')),
	CONSTRAINT "t_work_order_steps_sequence_check" CHECK(typeof("t_work_order_steps"."sequence") = 'integer' and "t_work_order_steps"."sequence" > 0 and "t_work_order_steps"."sequence" <= 9007199254740991)
);

--> statement-breakpoint
CREATE UNIQUE INDEX `t_work_order_steps_sequence_unique` ON `t_work_order_steps` (`work_order_id`,`sequence`);

--> statement-breakpoint
CREATE UNIQUE INDEX `t_work_order_steps_kind_unique` ON `t_work_order_steps` (`work_order_id`,`kind`);

--> statement-breakpoint
CREATE TRIGGER `t_work_order_steps_updated_at` AFTER UPDATE ON `t_work_order_steps`
WHEN NEW.updated_at = OLD.updated_at
 AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
 UPDATE `t_work_order_steps` SET updated_at = cast(unixepoch('subsec') * 1000 as integer) WHERE id = NEW.id;
END;

--> statement-breakpoint
-- 作業指示（伝票明細ごとの物流工程）
CREATE TABLE `t_work_orders` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`voucher_detail_id` integer NOT NULL,
	`upstream_work_order_id` integer,
	`sorting_method` text,
	`planned_quantity` integer NOT NULL,
	`version` integer DEFAULT 1 NOT NULL,
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	FOREIGN KEY (`voucher_detail_id`) REFERENCES `t_voucher_details`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`upstream_work_order_id`) REFERENCES `t_work_orders`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "t_work_orders_not_self_upstream_check" CHECK("t_work_orders"."upstream_work_order_id" is null or "t_work_orders"."upstream_work_order_id" <> "t_work_orders"."id"),
	CONSTRAINT "t_work_orders_sorting_method_check" CHECK("t_work_orders"."sorting_method" is null or "t_work_orders"."sorting_method" in ('labeling_and_sorting', 'container_sorting')),
	CONSTRAINT "t_work_orders_quantity_check" CHECK(typeof("t_work_orders"."planned_quantity") = 'integer' and "t_work_orders"."planned_quantity" > 0 and "t_work_orders"."planned_quantity" <= 9007199254740991),
	CONSTRAINT "t_work_orders_version_check" CHECK(typeof("t_work_orders"."version") = 'integer' and "t_work_orders"."version" >= 1 and "t_work_orders"."version" <= 9007199254740991)
);

--> statement-breakpoint
CREATE UNIQUE INDEX `t_work_orders_voucher_detail_unique` ON `t_work_orders` (`voucher_detail_id`);

--> statement-breakpoint
CREATE TRIGGER `t_work_orders_updated_at` AFTER UPDATE ON `t_work_orders`
WHEN NEW.updated_at = OLD.updated_at
 AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
 UPDATE `t_work_orders` SET updated_at = cast(unixepoch('subsec') * 1000 as integer) WHERE id = NEW.id;
END;

--> statement-breakpoint
-- 作業実績（部分数量と在庫区分）
CREATE TABLE `t_work_results` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`work_order_id` integer NOT NULL,
	`work_kind` text NOT NULL,
	`quantity` integer NOT NULL,
	`source_location_id` integer,
	`destination_location_id` integer,
	`owner_org_id` integer NOT NULL,
	`lot_id` integer NOT NULL,
	`stock_status_id` integer NOT NULL,
	`delivery_to_office_id` integer,
	`container_code` text,
	`operation_key` text NOT NULL,
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	FOREIGN KEY (`work_order_id`) REFERENCES `t_work_orders`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`source_location_id`) REFERENCES `m_locations`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`destination_location_id`) REFERENCES `m_locations`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`owner_org_id`) REFERENCES `m_orgs`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`lot_id`) REFERENCES `t_lots`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`stock_status_id`) REFERENCES `m_stock_statuses`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`delivery_to_office_id`) REFERENCES `m_org_offices`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`work_order_id`,`work_kind`) REFERENCES `t_work_order_steps`(`work_order_id`,`kind`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "t_work_results_quantity_check" CHECK(typeof("t_work_results"."quantity") = 'integer' and "t_work_results"."quantity" > 0 and "t_work_results"."quantity" <= 9007199254740991)
);

--> statement-breakpoint
CREATE UNIQUE INDEX `t_work_results_operation_key_unique` ON `t_work_results` (`operation_key`);

--> statement-breakpoint
CREATE INDEX `t_work_results_order_kind_idx` ON `t_work_results` (`work_order_id`,`work_kind`);

--> statement-breakpoint
CREATE TRIGGER `t_work_results_updated_at` AFTER UPDATE ON `t_work_results`
WHEN NEW.updated_at = OLD.updated_at
 AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
 UPDATE `t_work_results` SET updated_at = cast(unixepoch('subsec') * 1000 as integer) WHERE id = NEW.id;
END;

--> statement-breakpoint
ALTER TABLE `api_request_records` ADD `owner_token` text DEFAULT '' NOT NULL;

--> statement-breakpoint
ALTER TABLE `api_request_records` ADD `lease_expires_at` integer DEFAULT 0 NOT NULL;

--> statement-breakpoint
ALTER TABLE `t_transactions` ADD `import_job_id` integer REFERENCES t_voucher_import_jobs(id);

--> statement-breakpoint
ALTER TABLE `t_transactions` ADD `import_key` text;

--> statement-breakpoint
ALTER TABLE `t_voucher_details` ADD `import_key` text;

--> statement-breakpoint
ALTER TABLE `t_voucher_import_jobs` ADD `owner_token` text;

--> statement-breakpoint
ALTER TABLE `t_voucher_import_jobs` ADD `lease_expires_at` integer;

--> statement-breakpoint
ALTER TABLE `t_voucher_import_jobs` ADD `content_sha256` text;

--> statement-breakpoint
ALTER TABLE `t_voucher_import_jobs` ADD `encoding` text DEFAULT 'utf-8' NOT NULL;

--> statement-breakpoint
ALTER TABLE `t_voucher_import_jobs` ADD `error_code` text;

--> statement-breakpoint
ALTER TABLE `t_voucher_import_jobs` ADD `processed_record_count` integer DEFAULT 0 NOT NULL;

--> statement-breakpoint
ALTER TABLE `t_vouchers` ADD `import_key` text;

--> statement-breakpoint
CREATE UNIQUE INDEX `t_transactions_import_unique` ON `t_transactions` (`import_job_id`,`import_key`);

--> statement-breakpoint
CREATE UNIQUE INDEX `t_voucher_details_import_unique` ON `t_voucher_details` (`voucher_id`,`import_key`);

--> statement-breakpoint
CREATE UNIQUE INDEX `t_vouchers_import_unique` ON `t_vouchers` (`transaction_id`,`import_key`);

--> statement-breakpoint
ALTER TABLE `t_lots` ADD `operation_key` text;
--> statement-breakpoint
CREATE UNIQUE INDEX `t_lots_operation_key_unique` ON `t_lots` (`operation_key`);

--> statement-breakpoint
CREATE INDEX `t_work_orders_upstream_idx` ON `t_work_orders` (`upstream_work_order_id`);

--> statement-breakpoint
-- 在庫引当の工程間配置（同じ引当IDで保持）
CREATE TABLE `t_stock_reservation_details` (
	-- ID（DB自動採番）
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	-- 親の在庫引当ID
	`reservation_id` integer NOT NULL,
	-- 引当を保持する在庫残高ID
	`stock_balance_id` integer NOT NULL,
	-- この在庫残高に残る引当数量（工程間で加減算）
	`quantity` integer DEFAULT 0 NOT NULL,
	-- 作成日時（UTC Unix epochミリ秒・自動設定）
	`created_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	-- 更新日時（UTC Unix epochミリ秒・自動設定）
	`updated_at` integer DEFAULT (cast(unixepoch('subsec') * 1000 as integer)) NOT NULL,
	FOREIGN KEY (`reservation_id`) REFERENCES `t_stock_reservations`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`stock_balance_id`) REFERENCES `t_stock_balances`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "t_stock_reservation_details_quantity_check" CHECK(typeof("t_stock_reservation_details"."quantity") = 'integer' and "t_stock_reservation_details"."quantity" >= 0 and "t_stock_reservation_details"."quantity" <= 9007199254740991)
);

--> statement-breakpoint
CREATE UNIQUE INDEX `t_stock_reservation_details_balance_unique` ON `t_stock_reservation_details` (`reservation_id`,`stock_balance_id`);

--> statement-breakpoint
CREATE INDEX `t_stock_reservation_details_balance_idx` ON `t_stock_reservation_details` (`stock_balance_id`);

--> statement-breakpoint


--> statement-breakpoint
-- 実績が引き継ぐ在庫引当（引当なしはNULL）
ALTER TABLE `t_work_results` ADD `reservation_id` integer REFERENCES t_stock_reservations(id);

--> statement-breakpoint
CREATE INDEX `t_work_results_reservation_idx` ON `t_work_results` (`reservation_id`);

--> statement-breakpoint
CREATE TRIGGER `t_stock_reservation_details_updated_at` AFTER UPDATE ON `t_stock_reservation_details`
WHEN NEW.updated_at = OLD.updated_at
 AND NEW.updated_at <> cast(unixepoch('subsec') * 1000 as integer)
BEGIN
 UPDATE `t_stock_reservation_details` SET updated_at = cast(unixepoch('subsec') * 1000 as integer) WHERE id = NEW.id;
END;
