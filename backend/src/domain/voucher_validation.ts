import type { BusinessId, DomainRejection } from "./business_identity.ts";
import type { Voucher } from "./business_models.ts";

/** Semantic operation supplied by the caller; persisted voucher-type codes are not interpreted here. */
export type VoucherOperation = "receipt" | "shipment" | "putaway" | "picking";

export interface VoucherValidationInput {
  readonly voucher: Voucher;
  readonly operation: VoucherOperation;
  readonly ownOfficeId: BusinessId<"org_office">;
  /** Applies to putaway/picking: whether they accompany receipt/shipment. */
  readonly accompaniesReceiptOrShipment: boolean;
}

export type VoucherValidationIssue =
  | "receipt_source_required"
  | "receipt_destination_required"
  | "shipment_source_required"
  | "shipment_destination_required"
  | "receipt_destination_not_own_office"
  | "shipment_source_not_own_office"
  | "independent_work_source_required"
  | "independent_work_destination_required";

export type VoucherValidationDecision =
  | Readonly<{ kind: "accepted"; plan: Readonly<{ voucher: Voucher }> }>
  | Readonly<{
    kind: "rejected";
    rejection: DomainRejection & { readonly issues: readonly [VoucherValidationIssue, ...VoucherValidationIssue[]] };
  }>;

/** Pure validation of agreed office rules; final destination remains optional. */
export class VoucherValidationService {
  validate(input: VoucherValidationInput): VoucherValidationDecision {
    const { voucher } = input;
    const issues = validateVoucherOffices(input);
    const [first, ...rest] = issues;
    if (first !== undefined) {
      return {
        kind: "rejected",
        rejection: { subjects: [{ kind: "voucher", id: voucher.id }], issues: [first, ...rest] },
      };
    }
    return { kind: "accepted", plan: { voucher } };
  }
}

/** Draft imports share office rules before a voucher has a database identity. */
export function validateVoucherOffices(input: {
  readonly voucher: Pick<Voucher, "deliveryFromOfficeId" | "deliveryToOfficeId">;
  readonly operation: VoucherOperation;
  readonly ownOfficeId: BusinessId<"org_office"> | null;
  readonly accompaniesReceiptOrShipment: boolean;
}): readonly VoucherValidationIssue[] {
  const { voucher, operation, ownOfficeId, accompaniesReceiptOrShipment } = input;
  const issues: VoucherValidationIssue[] = [];
  if (operation === "receipt") {
    if (voucher.deliveryFromOfficeId === null) issues.push("receipt_source_required");
    if (voucher.deliveryToOfficeId === null) issues.push("receipt_destination_required");
  }
  if (operation === "shipment") {
    if (voucher.deliveryFromOfficeId === null) issues.push("shipment_source_required");
    if (voucher.deliveryToOfficeId === null) issues.push("shipment_destination_required");
  }
  if (operation === "receipt" && voucher.deliveryToOfficeId !== null && voucher.deliveryToOfficeId !== ownOfficeId) {
    issues.push("receipt_destination_not_own_office");
  }
  if (operation === "shipment" && voucher.deliveryFromOfficeId !== null && voucher.deliveryFromOfficeId !== ownOfficeId) {
    issues.push("shipment_source_not_own_office");
  }
  if ((operation === "putaway" || operation === "picking") && !accompaniesReceiptOrShipment) {
    if (voucher.deliveryFromOfficeId === null) issues.push("independent_work_source_required");
    if (voucher.deliveryToOfficeId === null) issues.push("independent_work_destination_required");
  }
  return issues;
}
