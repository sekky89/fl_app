import assert from "node:assert/strict";
import { test } from "node:test";
import {
  expiredKeyUpperBound, expiredOperation, idempotencyKeyError, issuedAtFromKey,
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

test("key time also expires status reads and bounds cleanup", () => {
  const old = operationIdAt(now - IDEMPOTENCY_WINDOW_MS);
  const recent = operationIdAt(now - IDEMPOTENCY_WINDOW_MS + 1);
  assert.equal(issuedAtFromKey(old), now - IDEMPOTENCY_WINDOW_MS);
  assert.equal(expiredOperation(old, now, now), true);
  assert.equal(expiredOperation(recent, now, now), false);
  assert.ok(old <= expiredKeyUpperBound(now));
  assert.ok(recent > expiredKeyUpperBound(now));
  assert.equal(expiredOperation(crypto.randomUUID(), now - IDEMPOTENCY_WINDOW_MS, now), true);
});
