CREATE TABLE `operation_records` (
	`operation_id` text PRIMARY KEY NOT NULL,
	`idempotency_key` text NOT NULL,
	`client_operation_id` text NOT NULL,
	`request_fingerprint` text NOT NULL,
	`result_json` text NOT NULL
);
--> statement-breakpoint
CREATE UNIQUE INDEX `operation_records_idempotency_key_unique` ON `operation_records` (`idempotency_key`);