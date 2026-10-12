import assert from "node:assert/strict";
import { test } from "node:test";
import {
  idempotencyKeyError, issuedAtFromKey,
  IDEMPOTENCY_WINDOW_MS, MAX_CLOCK_SKEW_MS,
} from "../src/application/idempotency_window.ts";
import { operationIdAt } from "./support/operation_id.ts";

const now = Date.UTC(2026, 9, 5, 10, 0, 0);

test("UUIDv7 operation keys are valid only in the one-hour replay window", () => {
  assert.equal(idempotencyKeyError(operationIdAt(now), now), null);
  assert.equal(idempotencyKeyError(operationIdAt(now + MAX_CLOCK_SKEW_MS), now), null);
  assert.equal(idempotencyKeyError(operationIdAt(now + MAX_CLOCK_SKEW_MS + 1), now), "request.future_idempotency_key");
  assert.equal(idempotencyKeyError(operationIdAt(now - IDEMPOTENCY_WINDOW_MS + 1), now), null);
  assert.equal(idempotencyKeyError(operationIdAt(now - IDEMPOTENCY_WINDOW_MS), now), "request.expired_idempotency_key");
  assert.equal(idempotencyKeyError(crypto.randomUUID(), now), "request.invalid_idempotency_key");
  assert.equal(idempotencyKeyError(null, now), "request.invalid_idempotency_key");
  assert.equal(idempotencyKeyError(operationIdAt(now).toUpperCase(), now), "request.invalid_idempotency_key");
});

test("UUIDv7 issued time preserves the expiration boundary", () => {
  const old = operationIdAt(now - IDEMPOTENCY_WINDOW_MS);
  const recent = operationIdAt(now - IDEMPOTENCY_WINDOW_MS + 1);
  assert.equal(issuedAtFromKey(old), now - IDEMPOTENCY_WINDOW_MS);
  assert.equal(idempotencyKeyError(old, now), "request.expired_idempotency_key");
  assert.equal(idempotencyKeyError(recent, now), null);
});
