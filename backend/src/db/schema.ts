import { integer, sqliteTable, text } from "drizzle-orm/sqlite-core";

// Neutral fixture for checking schema-to-query types and D1 value conversion.
export const probeRecords = sqliteTable("probe_records", {
  id: text("id").primaryKey(),
  label: text("label").notNull(),
  // D1 returns SQLite integers; map 0/1 to booleans at the API boundary.
  enabled: integer("enabled").notNull(),
  note: text("note"),
});
