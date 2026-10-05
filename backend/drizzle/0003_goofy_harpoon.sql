ALTER TABLE `inventory_counts` ADD `approved_at` text;--> statement-breakpoint
CREATE UNIQUE INDEX `inventory_count_lines_unlotted_stock_key_unique` ON `inventory_count_lines` (`count_id`,`owner_party_id`,`product_id`,`location_id`) WHERE "inventory_count_lines"."lot_id" is null;--> statement-breakpoint
CREATE UNIQUE INDEX `inventory_count_lines_lotted_stock_key_unique` ON `inventory_count_lines` (`count_id`,`owner_party_id`,`product_id`,`location_id`,`lot_id`) WHERE "inventory_count_lines"."lot_id" is not null;
--> statement-breakpoint
CREATE TRIGGER `inventory_count_lines_open_insert` BEFORE INSERT ON `inventory_count_lines` BEGIN
  SELECT RAISE(ABORT, 'inventory_count.closed')
  WHERE NOT EXISTS (
    SELECT 1 FROM inventory_counts count
    WHERE count.id = NEW.count_id AND count.status = 'open'
  );
END;
--> statement-breakpoint
CREATE TRIGGER `inventory_count_lines_open_update` BEFORE UPDATE ON `inventory_count_lines` BEGIN
  SELECT RAISE(ABORT, 'inventory_count.closed')
  WHERE NOT EXISTS (
    SELECT 1 FROM inventory_counts count
    WHERE count.id = OLD.count_id AND count.status = 'open'
  ) OR NOT EXISTS (
    SELECT 1 FROM inventory_counts count
    WHERE count.id = NEW.count_id AND count.status = 'open'
  );
END;
--> statement-breakpoint
CREATE TRIGGER `inventory_count_lines_open_delete` BEFORE DELETE ON `inventory_count_lines` BEGIN
  SELECT RAISE(ABORT, 'inventory_count.closed')
  WHERE NOT EXISTS (
    SELECT 1 FROM inventory_counts count
    WHERE count.id = OLD.count_id AND count.status = 'open'
  );
END;
--> statement-breakpoint
CREATE TRIGGER `inventory_counts_approved_immutable` BEFORE UPDATE ON `inventory_counts`
WHEN OLD.status = 'approved' BEGIN
  SELECT RAISE(ABORT, 'inventory_count.closed');
END;
--> statement-breakpoint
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
CREATE TRIGGER `warehouses_operator_insert` BEFORE INSERT ON `warehouses` BEGIN
  SELECT RAISE(ABORT, 'warehouse.operator_not_own_organization')
  WHERE NOT EXISTS (
    SELECT 1 FROM party_sites site
    JOIN party_roles role ON role.party_id = site.party_id
    WHERE site.id = NEW.operator_site_id AND role.role = 'own_organization'
  );
END;
--> statement-breakpoint
CREATE TRIGGER `warehouses_operator_update` BEFORE UPDATE OF `operator_site_id` ON `warehouses` BEGIN
  SELECT RAISE(ABORT, 'warehouse.operator_not_own_organization')
  WHERE NOT EXISTS (
    SELECT 1 FROM party_sites site
    JOIN party_roles role ON role.party_id = site.party_id
    WHERE site.id = NEW.operator_site_id AND role.role = 'own_organization'
  );
END;
--> statement-breakpoint
CREATE TRIGGER `party_sites_operator_reassignment` BEFORE UPDATE OF `party_id` ON `party_sites` BEGIN
  SELECT RAISE(ABORT, 'warehouse.operator_not_own_organization')
  WHERE EXISTS (SELECT 1 FROM warehouses WHERE operator_site_id = OLD.id)
    AND NOT EXISTS (
      SELECT 1 FROM party_roles role
      WHERE role.party_id = NEW.party_id AND role.role = 'own_organization'
    );
END;
--> statement-breakpoint
CREATE TRIGGER `party_roles_operator_delete` BEFORE DELETE ON `party_roles`
WHEN OLD.role = 'own_organization' BEGIN
  SELECT RAISE(ABORT, 'warehouse.operator_role_in_use')
  WHERE EXISTS (
    SELECT 1 FROM party_sites site
    JOIN warehouses warehouse ON warehouse.operator_site_id = site.id
    WHERE site.party_id = OLD.party_id
  );
END;
--> statement-breakpoint
CREATE TRIGGER `party_roles_operator_update` BEFORE UPDATE ON `party_roles`
WHEN OLD.role = 'own_organization'
  AND (NEW.role <> 'own_organization' OR NEW.party_id <> OLD.party_id) BEGIN
  SELECT RAISE(ABORT, 'warehouse.operator_role_in_use')
  WHERE EXISTS (
    SELECT 1 FROM party_sites site
    JOIN warehouses warehouse ON warehouse.operator_site_id = site.id
    WHERE site.party_id = OLD.party_id
  );
END;
