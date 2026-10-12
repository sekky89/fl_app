import { sql, type Kysely } from "kysely";
import type { Database } from "../db/client.ts";
import type { AcceptedRequest } from "../application/voucher_import_ports.ts";
import { requestOwnership } from "./request_admission_repository.ts";

export async function saveLot(database: Kysely<Database>, binding: D1Database, claim: AcceptedRequest, name: string | null): Promise<unknown> {
  const insert = sql`INSERT INTO t_lots (name, operation_key) SELECT ${name}, ${claim.key} WHERE ${requestOwnership(claim)}`;
  const complete = sql`UPDATE api_request_records SET state = 'completed', response_status = 201,
    response_body_json = (SELECT json_object('id', id, 'name', name) FROM t_lots WHERE operation_key = ${claim.key})
    WHERE id = ${claim.id} AND ${requestOwnership(claim)} RETURNING response_body_json`;
  const queries = [insert, complete].map((statement) => { const query = statement.compile(database); return binding.prepare(query.sql).bind(...query.parameters); });
  const results = await binding.batch<{ response_body_json: string }>(queries);
  const body = results[1]?.results[0]?.response_body_json;
  if (!body || results.some((result) => !result.success)) throw Error("Lot lost its request ownership");
  return JSON.parse(body);
}
