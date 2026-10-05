import type { CompiledQuery } from "kysely";

/** Runs one ordered D1 transaction from queries compiled against the Drizzle-derived Kysely schema. */
export async function executeInventoryBatch(binding: D1Database, queries: readonly CompiledQuery[]): Promise<void> {
  await binding.batch(queries.map((query) =>
    binding.prepare(query.sql).bind(...query.parameters as (string | number | boolean | null)[])));
}
