import { integer, sqliteTable, text } from "drizzle-orm/sqlite-core";

// Neutral fixture for checking schema-to-query types and D1 value conversion.
export const probeRecords = sqliteTable("probe_records", {
  id: text("id").primaryKey(),
  label: text("label").notNull(),
  // D1 returns SQLite integers; map 0/1 to booleans at the API boundary.
  enabled: integer("enabled").notNull(),
  note: text("note"),
});

// A completed action is retained so retries with the same key return one result.
export const operationRecords = sqliteTable("operation_records", {
  operationId: text("operation_id").primaryKey(),
  idempotencyKey: text("idempotency_key").notNull().unique(),
  clientOperationId: text("client_operation_id").notNull(),
  requestFingerprint: text("request_fingerprint").notNull(),
  resultJson: text("result_json").notNull(),
});
