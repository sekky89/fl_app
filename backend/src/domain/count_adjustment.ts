import type { ProposedStockLine } from "./stock_posting.ts";

export type CountedStock = Readonly<{
  ownerPartyId: string;
  productId: string;
  lotId: string | null;
  locationId: string;
  baselineQuantityAtoms: number;
  countedQuantityAtoms: number;
}>;

/** A count changes stock only by its signed difference from the frozen baseline. */
export function countAdjustmentLines(counts: readonly CountedStock[]): ProposedStockLine[] {
  const lines: ProposedStockLine[] = [];
  for (const count of counts) {
    if (!Number.isSafeInteger(count.baselineQuantityAtoms) ||
        !Number.isSafeInteger(count.countedQuantityAtoms) || count.countedQuantityAtoms < 0) {
      throw new RangeError("inventory_count.quantity_invalid");
    }
    const delta = count.countedQuantityAtoms - count.baselineQuantityAtoms;
    if (!Number.isSafeInteger(delta)) throw new RangeError("inventory_count.quantity_overflow");
    if (delta === 0) continue;
    lines.push({
      lineNo: lines.length + 1, accountKind: "location", ownerPartyId: count.ownerPartyId,
      productId: count.productId, lotId: count.lotId, locationId: count.locationId,
      quantityAtoms: delta,
    });
    lines.push({
      lineNo: lines.length + 1, accountKind: "adjustment", ownerPartyId: count.ownerPartyId,
      productId: count.productId, lotId: count.lotId, locationId: null,
      quantityAtoms: -delta,
    });
  }
  return lines;
}
