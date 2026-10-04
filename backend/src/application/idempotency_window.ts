export const IDEMPOTENCY_WINDOW_MS = 24 * 60 * 60 * 1000;
export const MAX_CLOCK_SKEW_MS = 5 * 60 * 1000;

// Canonical lowercase UUIDv7. Its first 12 hex digits encode Unix milliseconds.
const uuidV7 = /^([0-9a-f]{8})-([0-9a-f]{4})-7[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/;

export function issuedAtFromKey(key: string): number | null {
  const match = uuidV7.exec(key);
  if (!match) return null;
  const issuedAt = Number.parseInt(match[1]! + match[2]!, 16);
  return Number.isSafeInteger(issuedAt) ? issuedAt : null;
}

export function idempotencyKeyError(key: string | null, now = Date.now()): string | null {
  const issuedAt = key === null ? null : issuedAtFromKey(key);
  if (issuedAt === null) return "request.invalid_idempotency_key";
  if (issuedAt > now + MAX_CLOCK_SKEW_MS) return "request.future_idempotency_key";
  if (issuedAt <= now - IDEMPOTENCY_WINDOW_MS) return "request.expired_idempotency_key";
  return null;
}

export function expiredOperation(key: string, createdAt: number, now = Date.now()): boolean {
  const issuedAt = issuedAtFromKey(key);
  return (issuedAt ?? createdAt) <= now - IDEMPOTENCY_WINDOW_MS;
}

// All valid UUIDv7 keys issued at or before this millisecond sort <= this key.
export function expiredKeyUpperBound(now = Date.now()): string {
  const time = (now - IDEMPOTENCY_WINDOW_MS).toString(16).padStart(12, "0");
  return `${time.slice(0, 8)}-${time.slice(8)}-7fff-bfff-ffffffffffff`;
}
