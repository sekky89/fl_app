CREATE TABLE `business_document_lines` (
	`id` text PRIMARY KEY NOT NULL,
	`document_id` text NOT NULL,
	`line_no` integer NOT NULL,
	`owner_party_id` text NOT NULL,
	`product_id` text NOT NULL,
	`quantity_atoms` integer NOT NULL,
	FOREIGN KEY (`document_id`) REFERENCES `business_documents`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`owner_party_id`) REFERENCES `parties`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`product_id`) REFERENCES `products`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "business_document_lines_quantity_check" CHECK("business_document_lines"."quantity_atoms" > 0)
);
--> statement-breakpoint
CREATE UNIQUE INDEX `business_document_lines_number_unique` ON `business_document_lines` (`document_id`,`line_no`);--> statement-breakpoint
CREATE TABLE `business_documents` (
	`id` text PRIMARY KEY NOT NULL,
	`type` text NOT NULL,
	`issuer_site_id` text,
	`counterparty_site_id` text,
	`status` text NOT NULL,
	FOREIGN KEY (`issuer_site_id`) REFERENCES `party_sites`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`counterparty_site_id`) REFERENCES `party_sites`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
CREATE TABLE `inventory_count_lines` (
	`id` text PRIMARY KEY NOT NULL,
	`count_id` text NOT NULL,
	`owner_party_id` text NOT NULL,
	`product_id` text NOT NULL,
	`lot_id` text,
	`location_id` text NOT NULL,
	`counted_quantity_atoms` integer,
	`baseline_posting_sequence` integer NOT NULL,
	`baseline_quantity_atoms` integer NOT NULL,
	`version` integer DEFAULT 1 NOT NULL,
	FOREIGN KEY (`count_id`) REFERENCES `inventory_counts`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`owner_party_id`) REFERENCES `parties`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`product_id`) REFERENCES `products`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`lot_id`) REFERENCES `lots`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`location_id`) REFERENCES `locations`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "inventory_count_lines_quantity_check" CHECK("inventory_count_lines"."counted_quantity_atoms" is null or "inventory_count_lines"."counted_quantity_atoms" >= 0),
	CONSTRAINT "inventory_count_lines_version_check" CHECK("inventory_count_lines"."version" > 0),
	CONSTRAINT "inventory_count_lines_baseline_check" CHECK("inventory_count_lines"."baseline_posting_sequence" >= 0)
);
--> statement-breakpoint
CREATE INDEX `inventory_count_lines_count_idx` ON `inventory_count_lines` (`count_id`);--> statement-breakpoint
CREATE TABLE `inventory_counts` (
	`id` text PRIMARY KEY NOT NULL,
	`warehouse_id` text NOT NULL,
	`scope_location_id` text,
	`status` text NOT NULL,
	`opened_at` text NOT NULL,
	FOREIGN KEY (`warehouse_id`) REFERENCES `warehouses`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`scope_location_id`) REFERENCES `locations`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
CREATE INDEX `inventory_counts_warehouse_idx` ON `inventory_counts` (`warehouse_id`);--> statement-breakpoint
CREATE TABLE `locations` (
	`id` text PRIMARY KEY NOT NULL,
	`warehouse_id` text NOT NULL,
	`parent_location_id` text,
	`code` text NOT NULL,
	`name` text NOT NULL,
	`kind` text NOT NULL,
	`active` integer DEFAULT 1 NOT NULL,
	FOREIGN KEY (`warehouse_id`) REFERENCES `warehouses`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`parent_location_id`) REFERENCES `locations`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "locations_kind_check" CHECK("locations"."kind" in ('group', 'stock')),
	CONSTRAINT "locations_active_check" CHECK("locations"."active" in (0, 1)),
	CONSTRAINT "locations_not_self_parent_check" CHECK("locations"."parent_location_id" is null or "locations"."parent_location_id" <> "locations"."id")
);
--> statement-breakpoint
CREATE UNIQUE INDEX `locations_warehouse_code_unique` ON `locations` (`warehouse_id`,`code`);--> statement-breakpoint
CREATE INDEX `locations_parent_idx` ON `locations` (`parent_location_id`);--> statement-breakpoint
CREATE TABLE `lots` (
	`id` text PRIMARY KEY NOT NULL,
	`product_family_id` text NOT NULL,
	`code` text NOT NULL,
	`expires_on` text,
	`active` integer DEFAULT 1 NOT NULL,
	FOREIGN KEY (`product_family_id`) REFERENCES `product_families`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "lots_active_check" CHECK("lots"."active" in (0, 1))
);
--> statement-breakpoint
CREATE UNIQUE INDEX `lots_family_code_unique` ON `lots` (`product_family_id`,`code`);--> statement-breakpoint
CREATE TABLE `package_contents` (
	`parent_product_id` text NOT NULL,
	`child_product_id` text NOT NULL,
	`contained_quantity_atoms` integer NOT NULL,
	PRIMARY KEY(`parent_product_id`, `child_product_id`),
	FOREIGN KEY (`parent_product_id`) REFERENCES `products`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`child_product_id`) REFERENCES `products`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "package_contents_positive_check" CHECK("package_contents"."contained_quantity_atoms" > 0),
	CONSTRAINT "package_contents_not_self_check" CHECK("package_contents"."parent_product_id" <> "package_contents"."child_product_id")
);
--> statement-breakpoint
CREATE TABLE `parties` (
	`id` text PRIMARY KEY NOT NULL,
	`code` text NOT NULL,
	`name` text NOT NULL,
	`active` integer DEFAULT 1 NOT NULL,
	CONSTRAINT "parties_active_check" CHECK("parties"."active" in (0, 1))
);
--> statement-breakpoint
CREATE UNIQUE INDEX `parties_code_unique` ON `parties` (`code`);--> statement-breakpoint
CREATE TABLE `party_roles` (
	`party_id` text NOT NULL,
	`role` text NOT NULL,
	PRIMARY KEY(`party_id`, `role`),
	FOREIGN KEY (`party_id`) REFERENCES `parties`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "party_roles_role_check" CHECK("party_roles"."role" in ('own_organization', 'stock_owner', 'supplier', 'customer'))
);
--> statement-breakpoint
CREATE TABLE `party_sites` (
	`id` text PRIMARY KEY NOT NULL,
	`party_id` text NOT NULL,
	`code` text NOT NULL,
	`name` text NOT NULL,
	`active` integer DEFAULT 1 NOT NULL,
	FOREIGN KEY (`party_id`) REFERENCES `parties`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "party_sites_active_check" CHECK("party_sites"."active" in (0, 1))
);
--> statement-breakpoint
CREATE UNIQUE INDEX `party_sites_party_code_unique` ON `party_sites` (`party_id`,`code`);--> statement-breakpoint
CREATE TABLE `product_families` (
	`id` text PRIMARY KEY NOT NULL,
	`code` text NOT NULL,
	`name` text NOT NULL,
	`active` integer DEFAULT 1 NOT NULL,
	CONSTRAINT "product_families_active_check" CHECK("product_families"."active" in (0, 1))
);
--> statement-breakpoint
CREATE UNIQUE INDEX `product_families_code_unique` ON `product_families` (`code`);--> statement-breakpoint
CREATE TABLE `product_identifiers` (
	`id` text PRIMARY KEY NOT NULL,
	`product_id` text NOT NULL,
	`scheme` text NOT NULL,
	`code` text NOT NULL,
	`scope_party_id` text,
	FOREIGN KEY (`product_id`) REFERENCES `products`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`scope_party_id`) REFERENCES `parties`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
CREATE INDEX `product_identifiers_product_idx` ON `product_identifiers` (`product_id`);--> statement-breakpoint
CREATE UNIQUE INDEX `product_identifiers_global_unique` ON `product_identifiers` (`scheme`,`code`) WHERE "product_identifiers"."scope_party_id" is null;--> statement-breakpoint
CREATE UNIQUE INDEX `product_identifiers_scoped_unique` ON `product_identifiers` (`scheme`,`code`,`scope_party_id`) WHERE "product_identifiers"."scope_party_id" is not null;--> statement-breakpoint
CREATE TABLE `products` (
	`id` text PRIMARY KEY NOT NULL,
	`family_id` text NOT NULL,
	`code` text NOT NULL,
	`name` text NOT NULL,
	`package_kind` text NOT NULL,
	`unit_label` text NOT NULL,
	`quantity_scale` integer DEFAULT 0 NOT NULL,
	`active` integer DEFAULT 1 NOT NULL,
	FOREIGN KEY (`family_id`) REFERENCES `product_families`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "products_scale_check" CHECK("products"."quantity_scale" between 0 and 6),
	CONSTRAINT "products_active_check" CHECK("products"."active" in (0, 1))
);
--> statement-breakpoint
CREATE UNIQUE INDEX `products_code_unique` ON `products` (`code`);--> statement-breakpoint
CREATE INDEX `products_family_idx` ON `products` (`family_id`);--> statement-breakpoint
CREATE TABLE `stock_posting_lines` (
	`posting_id` text NOT NULL,
	`line_no` integer NOT NULL,
	`account_kind` text NOT NULL,
	`owner_party_id` text NOT NULL,
	`product_id` text NOT NULL,
	`lot_id` text,
	`location_id` text,
	`quantity_atoms` integer NOT NULL,
	PRIMARY KEY(`posting_id`, `line_no`),
	FOREIGN KEY (`posting_id`) REFERENCES `stock_postings`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`owner_party_id`) REFERENCES `parties`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`product_id`) REFERENCES `products`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`lot_id`) REFERENCES `lots`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`location_id`) REFERENCES `locations`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "stock_posting_lines_account_check" CHECK(("stock_posting_lines"."account_kind" = 'location' and "stock_posting_lines"."location_id" is not null) or ("stock_posting_lines"."account_kind" in ('external', 'adjustment') and "stock_posting_lines"."location_id" is null)),
	CONSTRAINT "stock_posting_lines_nonzero_check" CHECK("stock_posting_lines"."quantity_atoms" <> 0)
);
--> statement-breakpoint
CREATE INDEX `stock_posting_lines_stock_key_idx` ON `stock_posting_lines` (`account_kind`,`owner_party_id`,`product_id`,`location_id`,`lot_id`);--> statement-breakpoint
CREATE TABLE `stock_postings` (
	`posting_sequence` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`id` text NOT NULL,
	`posting_type` text NOT NULL,
	`operation_id` text NOT NULL,
	`source_work_result_id` text,
	`source_count_id` text,
	`reverses_posting_id` text,
	`posted_at` text NOT NULL,
	FOREIGN KEY (`operation_id`) REFERENCES `operation_records`(`operation_id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`source_work_result_id`) REFERENCES `work_results`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`source_count_id`) REFERENCES `inventory_counts`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`reverses_posting_id`) REFERENCES `stock_postings`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
CREATE UNIQUE INDEX `stock_postings_id_unique` ON `stock_postings` (`id`);--> statement-breakpoint
CREATE UNIQUE INDEX `stock_postings_operation_unique` ON `stock_postings` (`operation_id`);--> statement-breakpoint
CREATE UNIQUE INDEX `stock_postings_work_result_unique` ON `stock_postings` (`source_work_result_id`);--> statement-breakpoint
CREATE UNIQUE INDEX `stock_postings_count_unique` ON `stock_postings` (`source_count_id`);--> statement-breakpoint
CREATE UNIQUE INDEX `stock_postings_reversal_unique` ON `stock_postings` (`reverses_posting_id`);--> statement-breakpoint
CREATE TABLE `warehouse_work_lines` (
	`id` text PRIMARY KEY NOT NULL,
	`work_id` text NOT NULL,
	`line_no` integer NOT NULL,
	`owner_party_id` text NOT NULL,
	`product_id` text NOT NULL,
	`lot_id` text,
	`source_location_id` text,
	`destination_location_id` text,
	`planned_quantity_atoms` integer,
	FOREIGN KEY (`work_id`) REFERENCES `warehouse_works`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`owner_party_id`) REFERENCES `parties`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`product_id`) REFERENCES `products`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`lot_id`) REFERENCES `lots`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`source_location_id`) REFERENCES `locations`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`destination_location_id`) REFERENCES `locations`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "warehouse_work_lines_quantity_check" CHECK("warehouse_work_lines"."planned_quantity_atoms" is null or "warehouse_work_lines"."planned_quantity_atoms" >= 0)
);
--> statement-breakpoint
CREATE UNIQUE INDEX `warehouse_work_lines_number_unique` ON `warehouse_work_lines` (`work_id`,`line_no`);--> statement-breakpoint
CREATE TABLE `warehouse_works` (
	`id` text PRIMARY KEY NOT NULL,
	`type` text NOT NULL,
	`status` text NOT NULL
);
--> statement-breakpoint
CREATE TABLE `warehouses` (
	`id` text PRIMARY KEY NOT NULL,
	`operator_site_id` text NOT NULL,
	`code` text NOT NULL,
	`name` text NOT NULL,
	`active` integer DEFAULT 1 NOT NULL,
	FOREIGN KEY (`operator_site_id`) REFERENCES `party_sites`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "warehouses_active_check" CHECK("warehouses"."active" in (0, 1))
);
--> statement-breakpoint
CREATE UNIQUE INDEX `warehouses_code_unique` ON `warehouses` (`code`);--> statement-breakpoint
CREATE INDEX `warehouses_operator_site_idx` ON `warehouses` (`operator_site_id`);--> statement-breakpoint
CREATE TABLE `work_allocations` (
	`document_line_id` text NOT NULL,
	`work_line_id` text NOT NULL,
	`allocated_quantity_atoms` integer NOT NULL,
	PRIMARY KEY(`document_line_id`, `work_line_id`),
	FOREIGN KEY (`document_line_id`) REFERENCES `business_document_lines`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`work_line_id`) REFERENCES `warehouse_work_lines`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "work_allocations_quantity_check" CHECK("work_allocations"."allocated_quantity_atoms" > 0)
);
--> statement-breakpoint
CREATE TABLE `work_results` (
	`id` text PRIMARY KEY NOT NULL,
	`work_line_id` text NOT NULL,
	`quantity_atoms` integer NOT NULL,
	`performed_at` text NOT NULL,
	FOREIGN KEY (`work_line_id`) REFERENCES `warehouse_work_lines`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "work_results_quantity_check" CHECK("work_results"."quantity_atoms" >= 0)
);
--> statement-breakpoint
CREATE INDEX `work_results_work_line_idx` ON `work_results` (`work_line_id`);--> statement-breakpoint
CREATE UNIQUE INDEX `operation_records_client_operation_id_unique` ON `operation_records` (`client_operation_id`);
--> statement-breakpoint
CREATE TRIGGER `locations_validate_insert` BEFORE INSERT ON `locations` BEGIN
  SELECT RAISE(ABORT, 'location.invalid_parent')
  WHERE NEW.parent_location_id IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM locations parent
    WHERE parent.id = NEW.parent_location_id
      AND parent.warehouse_id = NEW.warehouse_id AND parent.kind = 'group'
  );
END;
--> statement-breakpoint
CREATE TRIGGER `locations_validate_update` BEFORE UPDATE ON `locations` BEGIN
  SELECT RAISE(ABORT, 'location.identity_immutable')
  WHERE NEW.id <> OLD.id OR NEW.warehouse_id <> OLD.warehouse_id;
  SELECT RAISE(ABORT, 'location.invalid_parent')
  WHERE NEW.parent_location_id IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM locations parent
    WHERE parent.id = NEW.parent_location_id
      AND parent.warehouse_id = NEW.warehouse_id AND parent.kind = 'group'
  );
  SELECT RAISE(ABORT, 'location.cycle')
  WHERE NEW.id IN (
    WITH RECURSIVE ancestors(id) AS (
      SELECT NEW.parent_location_id
      UNION ALL
      SELECT parent.parent_location_id FROM locations parent
      JOIN ancestors ON parent.id = ancestors.id
      WHERE parent.parent_location_id IS NOT NULL
    ) SELECT id FROM ancestors
  );
  SELECT RAISE(ABORT, 'location.parent_with_children')
  WHERE NEW.kind = 'stock' AND EXISTS (
    SELECT 1 FROM locations child WHERE child.parent_location_id = NEW.id
  );
END;
--> statement-breakpoint
CREATE TRIGGER `package_contents_validate_insert` BEFORE INSERT ON `package_contents` BEGIN
  SELECT RAISE(ABORT, 'package_content.family_mismatch')
  WHERE (SELECT family_id FROM products WHERE id = NEW.parent_product_id)
      <> (SELECT family_id FROM products WHERE id = NEW.child_product_id);
  SELECT RAISE(ABORT, 'package_content.cycle')
  WHERE NEW.parent_product_id IN (
    WITH RECURSIVE descendants(id) AS (
      SELECT NEW.child_product_id
      UNION ALL
      SELECT content.child_product_id FROM package_contents content
      JOIN descendants ON content.parent_product_id = descendants.id
    ) SELECT id FROM descendants
  );
END;
--> statement-breakpoint
CREATE TRIGGER `package_contents_immutable` BEFORE UPDATE ON `package_contents` BEGIN
  SELECT RAISE(ABORT, 'package_content.immutable');
END;
--> statement-breakpoint
CREATE TRIGGER `stock_posting_lines_no_negative` BEFORE INSERT ON `stock_posting_lines`
WHEN NEW.account_kind = 'location' AND NEW.quantity_atoms < 0 BEGIN
  SELECT RAISE(ABORT, 'inventory.insufficient_stock')
  WHERE COALESCE((
    SELECT SUM(quantity_atoms) FROM stock_posting_lines
    WHERE account_kind = 'location'
      AND owner_party_id = NEW.owner_party_id
      AND product_id = NEW.product_id
      AND location_id = NEW.location_id
      AND lot_id IS NEW.lot_id
  ), 0) + NEW.quantity_atoms < 0;
END;
--> statement-breakpoint
CREATE TRIGGER `stock_posting_lines_validate_stock_key` BEFORE INSERT ON `stock_posting_lines` BEGIN
  SELECT RAISE(ABORT, 'inventory.location_not_stock')
  WHERE NEW.account_kind = 'location' AND NOT EXISTS (
    SELECT 1 FROM locations WHERE id = NEW.location_id AND kind = 'stock'
  );
  SELECT RAISE(ABORT, 'inventory.lot_product_mismatch')
  WHERE NEW.lot_id IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM lots lot JOIN products product
      ON product.family_id = lot.product_family_id
    WHERE lot.id = NEW.lot_id AND product.id = NEW.product_id
  );
END;
--> statement-breakpoint
CREATE TRIGGER `stock_posting_lines_append_only_update` BEFORE UPDATE ON `stock_posting_lines` BEGIN
  SELECT RAISE(ABORT, 'inventory.posting_immutable');
END;
--> statement-breakpoint
CREATE TRIGGER `stock_posting_lines_append_only_delete` BEFORE DELETE ON `stock_posting_lines` BEGIN
  SELECT RAISE(ABORT, 'inventory.posting_immutable');
END;
--> statement-breakpoint
CREATE TRIGGER `stock_postings_append_only_update` BEFORE UPDATE ON `stock_postings` BEGIN
  SELECT RAISE(ABORT, 'inventory.posting_immutable');
END;
--> statement-breakpoint
CREATE TRIGGER `stock_postings_append_only_delete` BEFORE DELETE ON `stock_postings` BEGIN
  SELECT RAISE(ABORT, 'inventory.posting_immutable');
END;
