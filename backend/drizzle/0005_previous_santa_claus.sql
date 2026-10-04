DROP TRIGGER `inventory_counts_approve_guard`;--> statement-breakpoint
DROP TRIGGER warehouse_work_update_guard;--> statement-breakpoint
PRAGMA foreign_keys=OFF;--> statement-breakpoint
CREATE TABLE `__new_stock_postings` (
	`posting_sequence` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`id` text NOT NULL,
	`posting_type` text NOT NULL,
	`operation_id` text NOT NULL,
	`client_operation_id` text NOT NULL,
	`source_work_result_id` text,
	`source_count_id` text,
	`reverses_posting_id` text,
	`posted_at` text NOT NULL,
	FOREIGN KEY (`source_work_result_id`) REFERENCES `work_results`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`source_count_id`) REFERENCES `inventory_counts`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`reverses_posting_id`) REFERENCES `stock_postings`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
INSERT INTO `__new_stock_postings`("posting_sequence", "id", "posting_type", "operation_id", "client_operation_id", "source_work_result_id", "source_count_id", "reverses_posting_id", "posted_at")
SELECT p."posting_sequence", p."id", p."posting_type", p."operation_id", o."client_operation_id", p."source_work_result_id", p."source_count_id", p."reverses_posting_id", p."posted_at"
FROM `stock_postings` p JOIN `operation_records` o ON o."operation_id" = p."operation_id";--> statement-breakpoint
DROP TABLE `stock_postings`;--> statement-breakpoint
ALTER TABLE `__new_stock_postings` RENAME TO `stock_postings`;--> statement-breakpoint
PRAGMA foreign_keys=ON;--> statement-breakpoint
CREATE UNIQUE INDEX `stock_postings_id_unique` ON `stock_postings` (`id`);--> statement-breakpoint
CREATE UNIQUE INDEX `stock_postings_operation_unique` ON `stock_postings` (`operation_id`);--> statement-breakpoint
CREATE UNIQUE INDEX `stock_postings_work_result_unique` ON `stock_postings` (`source_work_result_id`);--> statement-breakpoint
CREATE UNIQUE INDEX `stock_postings_count_unique` ON `stock_postings` (`source_count_id`);--> statement-breakpoint
CREATE UNIQUE INDEX `stock_postings_reversal_unique` ON `stock_postings` (`reverses_posting_id`);--> statement-breakpoint
CREATE TRIGGER `stock_postings_append_only_update` BEFORE UPDATE ON `stock_postings` BEGIN
  SELECT RAISE(ABORT, 'inventory.posting_immutable');
END;
--> statement-breakpoint
CREATE TRIGGER `stock_postings_append_only_delete` BEFORE DELETE ON `stock_postings` BEGIN
  SELECT RAISE(ABORT, 'inventory.posting_immutable');
END;--> statement-breakpoint
CREATE TRIGGER `inventory_counts_approve_guard` BEFORE UPDATE OF `status` ON `inventory_counts`
WHEN NEW.status = 'approved' BEGIN
  SELECT RAISE(ABORT, 'inventory_count.invalid_transition')
  WHERE OLD.status <> 'open' OR NEW.approved_at IS NULL;
  SELECT RAISE(ABORT, 'inventory_count.incomplete')
  WHERE NOT EXISTS (
    SELECT 1 FROM inventory_count_lines line WHERE line.count_id = NEW.id
  ) OR EXISTS (
    SELECT 1 FROM inventory_count_lines line
    WHERE line.count_id = NEW.id AND line.counted_quantity_atoms IS NULL
  );
  SELECT RAISE(ABORT, 'inventory_count.baseline_conflict')
  WHERE EXISTS (
    SELECT 1 FROM inventory_count_lines line
    WHERE line.count_id = NEW.id AND (
      COALESCE((
        SELECT SUM(posting_line.quantity_atoms)
        FROM stock_posting_lines posting_line
        WHERE posting_line.account_kind = 'location'
          AND posting_line.owner_party_id = line.owner_party_id
          AND posting_line.product_id = line.product_id
          AND posting_line.location_id = line.location_id
          AND posting_line.lot_id IS line.lot_id
      ), 0) <> line.baseline_quantity_atoms OR
      COALESCE((
        SELECT MAX(posting.posting_sequence)
        FROM stock_posting_lines posting_line
        JOIN stock_postings posting ON posting.id = posting_line.posting_id
        WHERE posting_line.account_kind = 'location'
          AND posting_line.owner_party_id = line.owner_party_id
          AND posting_line.product_id = line.product_id
          AND posting_line.location_id = line.location_id
          AND posting_line.lot_id IS line.lot_id
      ), 0) <> line.baseline_posting_sequence
    )
  );
END;
--> statement-breakpoint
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
ALTER TABLE `operation_records` ADD `created_at` integer DEFAULT 0 NOT NULL;--> statement-breakpoint
CREATE INDEX `operation_records_created_at_idx` ON `operation_records` (`created_at`);--> statement-breakpoint
UPDATE `operation_records` SET `created_at` = CAST(strftime('%s', 'now') AS INTEGER) * 1000 WHERE `created_at` = 0;--> statement-breakpoint
CREATE TRIGGER `operation_records_created_at_insert` AFTER INSERT ON `operation_records`
WHEN NEW.created_at = 0 BEGIN
  UPDATE `operation_records` SET `created_at` = CAST(strftime('%s', 'now') AS INTEGER) * 1000 WHERE `operation_id` = NEW.operation_id;
END;
