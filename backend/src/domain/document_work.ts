/** Pure rules shared by document and warehouse-work commands. */
export type DocumentType = "receipt" | "shipment";
export type WorkType = DocumentType | "transfer";

export type WorkPostingLine = {
  lineNo: number;
  accountKind: "external" | "location";
  locationId: string | null;
  quantityAtoms: number;
};

export function quantityAtoms(value: string, scale: number): number | null {
  if (!/^(?:0*[1-9][0-9]*(?:\.[0-9]+)?|0*\.[0-9]*[1-9][0-9]*)$/.test(value) ||
      !Number.isSafeInteger(scale) || scale < 0 || scale > 6) return null;
  const [whole, fraction = ""] = value.split(".");
  if (fraction.length > scale) return null;
  const atoms = Number(whole) * 10 ** scale + Number(fraction.padEnd(scale, "0") || "0");
  return Number.isSafeInteger(atoms) && atoms > 0 ? atoms : null;
}

export function formatQuantity(atoms: number, scale: number): string {
  if (scale === 0) return String(atoms);
  const sign = atoms < 0 ? "-" : "";
  const padded = String(Math.abs(atoms)).padStart(scale + 1, "0");
  return `${sign}${padded.slice(0, -scale)}.${padded.slice(-scale)}`.replace(/\.?0+$/, "");
}

export function validLocationShape(type: WorkType, source: string | null, destination: string | null): boolean {
  if (type === "receipt") return source === null && destination !== null;
  if (type === "shipment") return source !== null && destination === null;
  return source !== null && destination !== null && source !== destination;
}

export function withinPlan(confirmed: number, next: number, planned: number, allocated: number | null): boolean {
  return Number.isSafeInteger(confirmed + next) && confirmed + next <= planned &&
    (allocated === null || confirmed + next <= allocated);
}

export function postingLines(type: WorkType, source: string | null, destination: string | null, atoms: number): WorkPostingLine[] {
  if (!validLocationShape(type, source, destination) || atoms <= 0) throw new Error("invalid work posting");
  return [
    { lineNo: 1, accountKind: type === "receipt" ? "external" : "location", locationId: source, quantityAtoms: -atoms },
    { lineNo: 2, accountKind: type === "shipment" ? "external" : "location", locationId: destination, quantityAtoms: atoms },
  ];
}
