const decimal = /^(-?)(0|[1-9][0-9]*)(?:\.([0-9]+))?$/;

export function parseQuantity(value: string, scale: number): number | null {
  const match = decimal.exec(value);
  if (!match || (match[3]?.length ?? 0) > scale) return null;
  const whole = BigInt(match[2]!);
  const fraction = BigInt((match[3] ?? "").padEnd(scale, "0") || "0");
  const atoms = (whole * 10n ** BigInt(scale) + fraction) * (match[1] === "-" ? -1n : 1n);
  return atoms <= BigInt(Number.MAX_SAFE_INTEGER) && atoms >= BigInt(Number.MIN_SAFE_INTEGER) ? Number(atoms) : null;
}

export function formatQuantity(atoms: number, scale: number): string {
  if (scale === 0) return String(atoms);
  const sign = atoms < 0 ? "-" : "";
  const digits = String(Math.abs(atoms)).padStart(scale + 1, "0");
  const value = `${digits.slice(0, -scale)}.${digits.slice(-scale)}`;
  return sign + value.replace(/\.?0+$/, "");
}
