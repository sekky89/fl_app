PRAGMA foreign_keys=OFF;--> statement-breakpoint
CREATE TABLE `__new_warehouse_work_lines` (
	`id` text PRIMARY KEY NOT NULL,
	`work_id` text NOT NULL,
	`line_no` integer NOT NULL,
	`owner_party_id` text NOT NULL,
	`product_id` text NOT NULL,
	`lot_id` text,
	`source_location_id` text,
	`destination_location_id` text,
	`planned_quantity_atoms` integer NOT NULL,
	FOREIGN KEY (`work_id`) REFERENCES `warehouse_works`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`owner_party_id`) REFERENCES `parties`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`product_id`) REFERENCES `products`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`lot_id`) REFERENCES `lots`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`source_location_id`) REFERENCES `locations`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`destination_location_id`) REFERENCES `locations`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "warehouse_work_lines_number_check" CHECK("__new_warehouse_work_lines"."line_no" > 0),
	CONSTRAINT "warehouse_work_lines_quantity_check" CHECK("__new_warehouse_work_lines"."planned_quantity_atoms" > 0)
);
--> statement-breakpoint
INSERT INTO `__new_warehouse_work_lines`("id", "work_id", "line_no", "owner_party_id", "product_id", "lot_id", "source_location_id", "destination_location_id", "planned_quantity_atoms") SELECT "id", "work_id", "line_no", "owner_party_id", "product_id", "lot_id", "source_location_id", "destination_location_id", "planned_quantity_atoms" FROM `warehouse_work_lines`;--> statement-breakpoint
DROP TABLE `warehouse_work_lines`;--> statement-breakpoint
ALTER TABLE `__new_warehouse_work_lines` RENAME TO `warehouse_work_lines`;--> statement-breakpoint
CREATE UNIQUE INDEX `warehouse_work_lines_number_unique` ON `warehouse_work_lines` (`work_id`,`line_no`);--> statement-breakpoint
CREATE TABLE `__new_work_results` (
	`id` text PRIMARY KEY NOT NULL,
	`work_line_id` text NOT NULL,
	`quantity_atoms` integer NOT NULL,
	`performed_at` text NOT NULL,
	FOREIGN KEY (`work_line_id`) REFERENCES `warehouse_work_lines`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "work_results_quantity_check" CHECK("__new_work_results"."quantity_atoms" > 0)
);
--> statement-breakpoint
INSERT INTO `__new_work_results`("id", "work_line_id", "quantity_atoms", "performed_at") SELECT "id", "work_line_id", "quantity_atoms", "performed_at" FROM `work_results`;--> statement-breakpoint
DROP TABLE `work_results`;--> statement-breakpoint
ALTER TABLE `__new_work_results` RENAME TO `work_results`;--> statement-breakpoint
CREATE INDEX `work_results_work_line_idx` ON `work_results` (`work_line_id`);--> statement-breakpoint
CREATE UNIQUE INDEX `work_allocations_work_line_unique` ON `work_allocations` (`work_line_id`);--> statement-breakpoint
CREATE TABLE `__new_business_document_lines` (
	`id` text PRIMARY KEY NOT NULL,
	`document_id` text NOT NULL,
	`line_no` integer NOT NULL,
	`owner_party_id` text NOT NULL,
	`product_id` text NOT NULL,
	`quantity_atoms` integer NOT NULL,
	FOREIGN KEY (`document_id`) REFERENCES `business_documents`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`owner_party_id`) REFERENCES `parties`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`product_id`) REFERENCES `products`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "business_document_lines_number_check" CHECK("__new_business_document_lines"."line_no" > 0),
	CONSTRAINT "business_document_lines_quantity_check" CHECK("__new_business_document_lines"."quantity_atoms" > 0)
);
--> statement-breakpoint
INSERT INTO `__new_business_document_lines`("id", "document_id", "line_no", "owner_party_id", "product_id", "quantity_atoms") SELECT "id", "document_id", "line_no", "owner_party_id", "product_id", "quantity_atoms" FROM `business_document_lines`;--> statement-breakpoint
DROP TABLE `business_document_lines`;--> statement-breakpoint
ALTER TABLE `__new_business_document_lines` RENAME TO `business_document_lines`;--> statement-breakpoint
CREATE UNIQUE INDEX `business_document_lines_number_unique` ON `business_document_lines` (`document_id`,`line_no`);--> statement-breakpoint
CREATE TABLE `__new_business_documents` (
	`id` text PRIMARY KEY NOT NULL,
	`type` text NOT NULL,
	`issuer_site_id` text,
	`counterparty_site_id` text,
	`status` text NOT NULL,
	FOREIGN KEY (`issuer_site_id`) REFERENCES `party_sites`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`counterparty_site_id`) REFERENCES `party_sites`(`id`) ON UPDATE no action ON DELETE no action,
	CONSTRAINT "business_documents_type_check" CHECK("__new_business_documents"."type" in ('receipt', 'shipment')),
	CONSTRAINT "business_documents_status_check" CHECK("__new_business_documents"."status" in ('draft', 'issued'))
);
--> statement-breakpoint
INSERT INTO `__new_business_documents`("id", "type", "issuer_site_id", "counterparty_site_id", "status") SELECT "id", "type", "issuer_site_id", "counterparty_site_id", "status" FROM `business_documents`;--> statement-breakpoint
DROP TABLE `business_documents`;--> statement-breakpoint
ALTER TABLE `__new_business_documents` RENAME TO `business_documents`;--> statement-breakpoint
CREATE TABLE `__new_warehouse_works` (
	`id` text PRIMARY KEY NOT NULL,
	`type` text NOT NULL,
	`status` text NOT NULL,
	CONSTRAINT "warehouse_works_type_check" CHECK("__new_warehouse_works"."type" in ('receipt', 'shipment', 'transfer')),
	CONSTRAINT "warehouse_works_status_check" CHECK("__new_warehouse_works"."status" in ('draft', 'released', 'completed'))
);
--> statement-breakpoint
INSERT INTO `__new_warehouse_works`("id", "type", "status") SELECT "id", "type", "status" FROM `warehouse_works`;--> statement-breakpoint
DROP TABLE `warehouse_works`;--> statement-breakpoint
ALTER TABLE `__new_warehouse_works` RENAME TO `warehouse_works`;--> statement-breakpoint
PRAGMA foreign_keys=ON;--> statement-breakpoint
CREATE TRIGGER business_document_update_guard BEFORE UPDATE ON business_documents BEGIN
  SELECT CASE WHEN OLD.status = 'issued' THEN RAISE(ABORT, 'issued document is immutable') END;
  SELECT CASE WHEN NEW.status NOT IN ('draft', 'issued') THEN RAISE(ABORT, 'invalid document status transition') END;
  SELECT CASE WHEN NEW.status = 'issued' AND OLD.status = 'draft' AND NOT EXISTS (SELECT 1 FROM business_document_lines WHERE document_id = OLD.id) THEN RAISE(ABORT, 'document has no lines') END;
END;--> statement-breakpoint
CREATE TRIGGER business_document_lines_insert_guard BEFORE INSERT ON business_document_lines BEGIN
  SELECT CASE WHEN (SELECT status FROM business_documents WHERE id = NEW.document_id) <> 'draft' THEN RAISE(ABORT, 'document is not draft') END;
END;--> statement-breakpoint
CREATE TRIGGER business_document_lines_update_guard BEFORE UPDATE ON business_document_lines BEGIN
  SELECT CASE WHEN (SELECT status FROM business_documents WHERE id = OLD.document_id) <> 'draft' OR (SELECT status FROM business_documents WHERE id = NEW.document_id) <> 'draft' THEN RAISE(ABORT, 'document is not draft') END;
END;--> statement-breakpoint
CREATE TRIGGER business_document_lines_delete_guard BEFORE DELETE ON business_document_lines BEGIN
  SELECT CASE WHEN (SELECT status FROM business_documents WHERE id = OLD.document_id) <> 'draft' THEN RAISE(ABORT, 'document is not draft') END;
END;--> statement-breakpoint
CREATE TRIGGER warehouse_work_update_guard BEFORE UPDATE ON warehouse_works BEGIN
  SELECT CASE WHEN NEW.type <> OLD.type THEN RAISE(ABORT, 'work type is immutable') END;
  SELECT CASE WHEN NOT ((OLD.status = 'draft' AND NEW.status = 'released') OR (OLD.status = 'released' AND NEW.status = 'completed')) THEN RAISE(ABORT, 'invalid work status transition') END;
  SELECT CASE WHEN OLD.status = 'draft' AND NEW.status = 'released' AND NOT EXISTS (SELECT 1 FROM warehouse_work_lines WHERE work_id = OLD.id) THEN RAISE(ABORT, 'work has no lines') END;
  SELECT CASE WHEN OLD.status = 'draft' AND NEW.status = 'released' AND EXISTS (
    SELECT 1 FROM warehouse_work_lines l WHERE l.work_id = OLD.id AND (
      (OLD.type IN ('receipt', 'shipment') AND NOT EXISTS (SELECT 1 FROM work_allocations a WHERE a.work_line_id = l.id AND a.allocated_quantity_atoms = l.planned_quantity_atoms)) OR
      (OLD.type = 'transfer' AND EXISTS (SELECT 1 FROM work_allocations a WHERE a.work_line_id = l.id))
    )
  ) THEN RAISE(ABORT, 'work line allocation is incomplete') END;
  SELECT CASE WHEN OLD.status = 'released' AND NEW.status = 'completed' AND EXISTS (
    SELECT 1 FROM warehouse_work_lines l WHERE l.work_id = OLD.id AND COALESCE((SELECT SUM(r.quantity_atoms) FROM work_results r WHERE r.work_line_id = l.id), 0) <> l.planned_quantity_atoms
  ) THEN RAISE(ABORT, 'work results are incomplete') END;
  SELECT CASE WHEN OLD.status = 'released' AND NEW.status = 'completed' AND EXISTS (
    SELECT 1 FROM work_results r JOIN warehouse_work_lines l ON l.id = r.work_line_id WHERE l.work_id = OLD.id AND NOT EXISTS (SELECT 1 FROM stock_postings p WHERE p.source_work_result_id = r.id)
  ) THEN RAISE(ABORT, 'work result has no stock posting') END;
END;--> statement-breakpoint
CREATE TRIGGER warehouse_work_lines_insert_guard BEFORE INSERT ON warehouse_work_lines BEGIN
  SELECT CASE WHEN (SELECT status FROM warehouse_works WHERE id = NEW.work_id) <> 'draft' THEN RAISE(ABORT, 'work is not draft') END;
  SELECT CASE WHEN (SELECT role FROM party_roles WHERE party_id = NEW.owner_party_id AND role = 'stock_owner') IS NULL THEN RAISE(ABORT, 'owner lacks stock owner role') END;
  SELECT CASE WHEN NEW.lot_id IS NOT NULL AND (SELECT product_family_id FROM lots WHERE id = NEW.lot_id) <> (SELECT family_id FROM products WHERE id = NEW.product_id) THEN RAISE(ABORT, 'lot family mismatch') END;
  SELECT CASE WHEN (SELECT type FROM warehouse_works WHERE id = NEW.work_id) = 'receipt' AND (NEW.source_location_id IS NOT NULL OR NEW.destination_location_id IS NULL) THEN RAISE(ABORT, 'invalid receipt locations') END;
  SELECT CASE WHEN (SELECT type FROM warehouse_works WHERE id = NEW.work_id) = 'shipment' AND (NEW.source_location_id IS NULL OR NEW.destination_location_id IS NOT NULL) THEN RAISE(ABORT, 'invalid shipment locations') END;
  SELECT CASE WHEN (SELECT type FROM warehouse_works WHERE id = NEW.work_id) = 'transfer' AND (NEW.source_location_id IS NULL OR NEW.destination_location_id IS NULL OR NEW.source_location_id = NEW.destination_location_id) THEN RAISE(ABORT, 'invalid transfer locations') END;
  SELECT CASE WHEN (NEW.source_location_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM locations WHERE id = NEW.source_location_id AND kind = 'stock' AND active = 1)) OR (NEW.destination_location_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM locations WHERE id = NEW.destination_location_id AND kind = 'stock' AND active = 1)) THEN RAISE(ABORT, 'work location is not active stock location') END;
END;--> statement-breakpoint
CREATE TRIGGER warehouse_work_lines_update_guard BEFORE UPDATE ON warehouse_work_lines BEGIN
  SELECT RAISE(ABORT, 'work line is immutable');
END;--> statement-breakpoint
CREATE TRIGGER warehouse_work_lines_delete_guard BEFORE DELETE ON warehouse_work_lines BEGIN
  SELECT CASE WHEN (SELECT status FROM warehouse_works WHERE id = OLD.work_id) <> 'draft' THEN RAISE(ABORT, 'work is not draft') END;
END;--> statement-breakpoint
CREATE TRIGGER work_allocations_insert_guard BEFORE INSERT ON work_allocations BEGIN
  SELECT CASE WHEN (SELECT status FROM warehouse_works WHERE id = (SELECT work_id FROM warehouse_work_lines WHERE id = NEW.work_line_id)) <> 'draft' THEN RAISE(ABORT, 'work is not draft') END;
  SELECT CASE WHEN (SELECT status FROM business_documents WHERE id = (SELECT document_id FROM business_document_lines WHERE id = NEW.document_line_id)) <> 'issued' THEN RAISE(ABORT, 'document is not issued') END;
  SELECT CASE WHEN (SELECT type FROM warehouse_works WHERE id = (SELECT work_id FROM warehouse_work_lines WHERE id = NEW.work_line_id)) <> (SELECT type FROM business_documents WHERE id = (SELECT document_id FROM business_document_lines WHERE id = NEW.document_line_id)) THEN RAISE(ABORT, 'document/work type mismatch') END;
  SELECT CASE WHEN NOT EXISTS (SELECT 1 FROM business_document_lines d JOIN warehouse_work_lines w ON w.id = NEW.work_line_id WHERE d.id = NEW.document_line_id AND d.owner_party_id = w.owner_party_id AND d.product_id = w.product_id) THEN RAISE(ABORT, 'allocation owner/product mismatch') END;
  SELECT CASE WHEN NEW.allocated_quantity_atoms > (SELECT planned_quantity_atoms FROM warehouse_work_lines WHERE id = NEW.work_line_id) THEN RAISE(ABORT, 'allocation exceeds planned quantity') END;
  SELECT CASE WHEN NEW.allocated_quantity_atoms + COALESCE((SELECT SUM(allocated_quantity_atoms) FROM work_allocations WHERE document_line_id = NEW.document_line_id), 0) > (SELECT quantity_atoms FROM business_document_lines WHERE id = NEW.document_line_id) THEN RAISE(ABORT, 'allocation exceeds document quantity') END;
END;--> statement-breakpoint
CREATE TRIGGER work_allocations_update_guard BEFORE UPDATE ON work_allocations BEGIN SELECT RAISE(ABORT, 'allocation is immutable'); END;--> statement-breakpoint
CREATE TRIGGER work_allocations_delete_guard BEFORE DELETE ON work_allocations BEGIN
  SELECT CASE WHEN (SELECT status FROM warehouse_works WHERE id = (SELECT work_id FROM warehouse_work_lines WHERE id = OLD.work_line_id)) <> 'draft' THEN RAISE(ABORT, 'work is not draft') END;
END;--> statement-breakpoint
CREATE TRIGGER work_results_insert_guard BEFORE INSERT ON work_results BEGIN
  SELECT CASE WHEN (SELECT status FROM warehouse_works WHERE id = (SELECT work_id FROM warehouse_work_lines WHERE id = NEW.work_line_id)) <> 'released' THEN RAISE(ABORT, 'work is not released') END;
  SELECT CASE WHEN NEW.quantity_atoms + COALESCE((SELECT SUM(quantity_atoms) FROM work_results WHERE work_line_id = NEW.work_line_id), 0) > (SELECT planned_quantity_atoms FROM warehouse_work_lines WHERE id = NEW.work_line_id) THEN RAISE(ABORT, 'result exceeds planned quantity') END;
END;--> statement-breakpoint
CREATE TRIGGER work_results_update_guard BEFORE UPDATE ON work_results BEGIN SELECT RAISE(ABORT, 'work result is immutable'); END;--> statement-breakpoint
CREATE TRIGGER work_results_delete_guard BEFORE DELETE ON work_results BEGIN SELECT RAISE(ABORT, 'work result is immutable'); END;
