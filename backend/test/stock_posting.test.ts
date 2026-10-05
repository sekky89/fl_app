import assert from "node:assert/strict";
import { test } from "node:test";
import { InvalidStockPosting, reverseStockPosting, validateStockPosting, type ProposedStockLine } from "../src/domain/stock_posting.ts";
import { validPackageConversion } from "../src/domain/package_conversion.ts";
import { countAdjustmentLines } from "../src/domain/count_adjustment.ts";

const source: ProposedStockLine = {
  lineNo: 1, accountKind: "location", ownerPartyId: "owner-a", productId: "case-a",
  lotId: "lot-a", locationId: "bin-a", quantityAtoms: -10,
};
const destination: ProposedStockLine = { ...source, lineNo: 2, locationId: "bin-b", quantityAtoms: 10 };

test("transfer keeps stock identity and quantity across locations", () => {
  assert.doesNotThrow(() => validateStockPosting("transfer", [source, destination]));
  assert.throws(
    () => validateStockPosting("transfer", [source, { ...destination, lotId: "lot-b" }]),
    (error) => error instanceof InvalidStockPosting && error.code === "posting.unbalanced",
  );
});

test("receipt requires an external counter-entry and matching owner/product/lot", () => {
  const receipt = [
    { ...source, accountKind: "external" as const, locationId: null },
    { ...destination, locationId: "bin-a" },
  ];
  assert.doesNotThrow(() => validateStockPosting("receipt", receipt));
  assert.throws(
    () => validateStockPosting("receipt", [{ ...receipt[0]!, ownerPartyId: "other" }, receipt[1]!]),
    (error) => error instanceof InvalidStockPosting && error.code === "posting.unbalanced",
  );
});

test("reversal changes every sign and preserves the original dimensions", () => {
  assert.deepEqual(reverseStockPosting([source, destination]), [
    { ...source, quantityAtoms: 10 },
    { ...destination, quantityAtoms: -10 },
  ]);
});

test("package conversion conserves child atoms using the captured package ratio", () => {
  const parent = { ...source, productId: "case", quantityAtoms: -2 };
  const child = { ...destination, productId: "each", locationId: "bin-a", quantityAtoms: 24 };
  assert.equal(validPackageConversion([parent, child], "case", "each", 12, 0), true);
  assert.equal(validPackageConversion([parent, { ...child, quantityAtoms: 23 }], "case", "each", 12, 0), false);
  assert.equal(validPackageConversion([parent, { ...child, lotId: "other" }], "case", "each", 12, 0), false);
});

test("count adjustment distinguishes an observed zero from no change", () => {
  assert.deepEqual(countAdjustmentLines([{
    ownerPartyId: "owner-a", productId: "case-a", lotId: null, locationId: "bin-a",
    baselineQuantityAtoms: 4, countedQuantityAtoms: 0,
  }]).map((line) => [line.accountKind, line.quantityAtoms]), [["location", -4], ["adjustment", 4]]);
  assert.deepEqual(countAdjustmentLines([{
    ownerPartyId: "owner-a", productId: "case-a", lotId: null, locationId: "bin-a",
    baselineQuantityAtoms: 4, countedQuantityAtoms: 4,
  }]), []);
});
