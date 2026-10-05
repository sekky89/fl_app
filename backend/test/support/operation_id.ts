/** UUIDv7 test identifier with a controllable millisecond timestamp. */
export function operationIdAt(time = Date.now()): string {
  const timestamp = time.toString(16).padStart(12, "0");
  const random = crypto.randomUUID();
  return `${timestamp.slice(0, 8)}-${timestamp.slice(8)}-7${random.slice(15, 18)}-${random.slice(19, 23)}-${random.slice(24)}`;
}
