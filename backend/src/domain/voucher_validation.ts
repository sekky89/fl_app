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
    const { voucher, operation, ownOfficeId, accompaniesReceiptOrShipment } = input;
    const issues: VoucherValidationIssue[] = [];
    // Requiredness for receipt/shipment is deferred; validate a supplied office.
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
