import { D1Dialect } from "@notsplol/kysely-d1";
import type { Kyselify } from "drizzle-orm/kysely";
import { Kysely } from "kysely";
import { operationRecords, probeRecords } from "./schema.ts";

export type Database = {
  probe_records: Kyselify<typeof probeRecords>;
  operation_records: Kyselify<typeof operationRecords>;
};

export function createDatabase(binding: D1Database): Kysely<Database> {
  return new Kysely<Database>({ dialect: new D1Dialect({ database: binding }) });
}
