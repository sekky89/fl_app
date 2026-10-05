import { sql } from "kysely";
import { createDatabase } from "../db/client.ts";

const BATCH_SIZE = 500;
const MAX_BATCHES = 20;

/** Delete expired replay payloads. Posting audit IDs remain in stock_postings. */
export async function cleanupExpiredOperationResults(
  binding: D1Database, upperBound: string, legacyCutoff: number,
): Promise<number> {
  const database = createDatabase(binding);
  let deleted = 0;
  try {
    for (let batch = 0; batch < MAX_BATCHES; batch++) {
      const expired = database.selectFrom("operation_records").select("operation_id")
        .where((eb) => eb.or([
          eb.and([
            eb(sql<string>`substr(${eb.ref("idempotency_key")}, 15, 1)`, "=", "7"),
            eb("idempotency_key", "<=", upperBound),
          ]),
          eb.and([
            eb(sql<string>`substr(${eb.ref("idempotency_key")}, 15, 1)`, "!=", "7"),
            eb("created_at", "<=", legacyCutoff),
          ]),
        ])).limit(BATCH_SIZE);
      const result = await database.deleteFrom("operation_records")
        .where("operation_id", "in", expired).executeTakeFirst();
      const count = Number(result.numDeletedRows);
      deleted += count;
      if (count < BATCH_SIZE) return deleted;
    }
    throw Error("Operation retention backlog exceeds one scheduled run");
  } finally {
    await database.destroy();
  }
}
