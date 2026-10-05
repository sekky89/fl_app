export type StockAccountKind = "location" | "external" | "adjustment";
export type StockPostingKind = "opening" | "receipt" | "shipment" | "transfer" | "package_conversion" | "ownership_transfer" | "adjustment" | "reversal";

export type ProposedStockLine = Readonly<{
  lineNo: number;
  accountKind: StockAccountKind;
  ownerPartyId: string;
  productId: string;
  lotId: string | null;
  locationId: string | null;
  quantityAtoms: number;
}>;

export class InvalidStockPosting extends Error {
  readonly code: string;

  constructor(code: string) {
    super(code);
    this.code = code;
  }
}

/** Validates one signed, balanced posting without accessing storage. */
export function validateStockPosting(kind: StockPostingKind, lines: readonly ProposedStockLine[]): void {
  if (lines.length < 2) throw new InvalidStockPosting("posting.lines_required");
  const seenLines = new Set<number>();
  const totals = new Map<string, number>();
  let hasLocationDebit = false;
  let hasLocationCredit = false;
  let hasExternal = false;
  let hasAdjustment = false;
  let wrongReceiptSign = false;
  let wrongShipmentSign = false;
  let wrongOpeningSign = false;

  for (const line of lines) {
    if (!Number.isSafeInteger(line.lineNo) || line.lineNo < 1 || seenLines.has(line.lineNo)) {
      throw new InvalidStockPosting("posting.line_number_invalid");
    }
    seenLines.add(line.lineNo);
    if (!line.ownerPartyId || !line.productId || !Number.isSafeInteger(line.quantityAtoms) || line.quantityAtoms === 0) {
      throw new InvalidStockPosting("posting.line_invalid");
    }
    if ((line.accountKind === "location") !== (line.locationId !== null)) {
      throw new InvalidStockPosting("posting.account_location_invalid");
    }
    if (line.accountKind === "location") {
      hasLocationDebit ||= line.quantityAtoms < 0;
      hasLocationCredit ||= line.quantityAtoms > 0;
      wrongReceiptSign ||= line.quantityAtoms < 0;
      wrongShipmentSign ||= line.quantityAtoms > 0;
      wrongOpeningSign ||= line.quantityAtoms < 0;
    } else if (line.accountKind === "external") {
      hasExternal = true;
      wrongReceiptSign ||= line.quantityAtoms > 0;
      wrongShipmentSign ||= line.quantityAtoms < 0;
    } else if (line.accountKind === "adjustment") {
      hasAdjustment = true;
      wrongOpeningSign ||= line.quantityAtoms > 0;
    } else {
      throw new InvalidStockPosting("posting.account_kind_invalid");
    }
    const key = JSON.stringify([
      kind === "ownership_transfer" ? null : line.ownerPartyId,
      kind === "package_conversion" ? null : line.productId,
      line.lotId,
    ]);
    const total = (totals.get(key) ?? 0) + line.quantityAtoms;
    if (!Number.isSafeInteger(total)) throw new InvalidStockPosting("posting.quantity_overflow");
    totals.set(key, total);
  }

  if (kind !== "package_conversion" && [...totals.values()].some((total) => total !== 0)) {
    throw new InvalidStockPosting("posting.unbalanced");
  }
  switch (kind) {
    case "receipt":
      if (!hasExternal || !hasLocationCredit || hasLocationDebit || hasAdjustment || wrongReceiptSign) {
        throw new InvalidStockPosting("posting.receipt_invalid");
      }
      break;
    case "shipment":
      if (!hasExternal || !hasLocationDebit || hasLocationCredit || hasAdjustment || wrongShipmentSign) {
        throw new InvalidStockPosting("posting.shipment_invalid");
      }
      break;
    case "transfer":
      if (!hasLocationDebit || !hasLocationCredit || hasExternal || hasAdjustment) {
        throw new InvalidStockPosting("posting.transfer_invalid");
      }
      break;
    case "package_conversion":
      // The caller validates the captured packaging ratio and family.
      if (!hasLocationDebit || !hasLocationCredit || hasExternal || hasAdjustment) {
        throw new InvalidStockPosting("posting.package_conversion_invalid");
      }
      break;
    case "ownership_transfer":
      if (!hasLocationDebit || !hasLocationCredit || hasExternal || hasAdjustment) {
        throw new InvalidStockPosting("posting.ownership_transfer_invalid");
      }
      break;
    case "opening":
      if (!hasAdjustment || !hasLocationCredit || hasLocationDebit || hasExternal || wrongOpeningSign) {
        throw new InvalidStockPosting("posting.opening_invalid");
      }
      break;
    case "adjustment":
      if (!hasAdjustment || (!hasLocationCredit && !hasLocationDebit) || hasExternal) {
        throw new InvalidStockPosting("posting.adjustment_invalid");
      }
      break;
    case "reversal":
      // A reversal is generated from the recorded posting by the command handler.
      break;
  }
}

/** Produces the only valid reversal candidate from a recorded posting. */
export function reverseStockPosting(lines: readonly ProposedStockLine[]): ProposedStockLine[] {
  return lines.map((line) => ({ ...line, quantityAtoms: -line.quantityAtoms }));
}
