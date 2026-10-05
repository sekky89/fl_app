import type { ProposedStockLine } from "./stock_posting.ts";

/** Exact package rule used when a conversion posting was confirmed. */
export type PackageConversionSnapshot = Readonly<{
  parentProductId: string;
  childProductId: string;
  containedChildAtomsPerParentUnit: number;
  parentQuantityScale: number;
}>;

/** Checks a direct parent/child package conversion in integer stock atoms. */
export function validPackageConversion(
  lines: readonly ProposedStockLine[],
  parentProductId: string,
  childProductId: string,
  containedChildAtomsPerParentUnit: number,
  parentQuantityScale: number,
): boolean {
  if (lines.length !== 2 || !Number.isSafeInteger(containedChildAtomsPerParentUnit) ||
      containedChildAtomsPerParentUnit <= 0 || !Number.isInteger(parentQuantityScale) || parentQuantityScale < 0) return false;
  const parent = lines.find((line) => line.productId === parentProductId);
  const child = lines.find((line) => line.productId === childProductId);
  if (!parent || !child || parent.ownerPartyId !== child.ownerPartyId ||
      parent.lotId !== child.lotId || parent.locationId !== child.locationId ||
      parent.accountKind !== "location" || child.accountKind !== "location" ||
      Math.sign(parent.quantityAtoms) === Math.sign(child.quantityAtoms)) return false;
  return BigInt(Math.abs(parent.quantityAtoms)) * BigInt(containedChildAtomsPerParentUnit) ===
    BigInt(Math.abs(child.quantityAtoms)) * 10n ** BigInt(parentQuantityScale);
}
