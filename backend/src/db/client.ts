import { D1Dialect } from "@notsplol/kysely-d1";
import type { Kyselify } from "drizzle-orm/kysely";
import { Kysely } from "kysely";
import { probeRecords } from "./schema.ts";

export type Database = {
  probe_records: Kyselify<typeof probeRecords>;
};

export function createDatabase(binding: D1Database): Kysely<Database> {
  return new Kysely<Database>({ dialect: new D1Dialect({ database: binding }) });
}
