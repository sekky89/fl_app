import type { BusinessId, DomainRejection } from "./business_identity.ts";
import type { VoucherDetail } from "./business_models.ts";
import type { LogisticsStockType } from "./master_models.ts";

export type LogisticsWorkKind =
  | "receiving" | "putaway" | "picking" | "labeling"
  | "sorting" | "container_sorting" | "shipping";

/** One detail's work sequence; quantities, assignments and execution are separate. */
export interface LogisticsFlowPlan {
  readonly voucherDetailId: BusinessId<"voucher_detail">;
  readonly workKinds: readonly LogisticsWorkKind[];
}

interface DetailLogisticsInput {
  readonly detail: Pick<VoucherDetail, "id" | "logisticsStockTypeId">;
  /** Authoritative master resolved by the caller, rather than a numeric code ID. */
  readonly logisticsStockType: Pick<LogisticsStockType, "id" | "code">;
}

export interface DcReceiptFlowInput extends DetailLogisticsInput {}
export interface DcShipmentFlowInput extends DetailLogisticsInput {}
export interface Tc1FlowInput extends DetailLogisticsInput {}
export type Tc2SortingMethod = "labeling_and_sorting" | "container_sorting";
export interface Tc2FlowInput extends DetailLogisticsInput {
  /** Selection policy is deferred; the caller supplies the intended method. */
  readonly sortingMethod: Tc2SortingMethod;
}

export type LogisticsFlowRejectionReason = "logistics_stock_type_reference_mismatch" | "logistics_stock_type_mismatch";
export type LogisticsFlowDecision =
  | Readonly<{ kind: "accepted"; plan: LogisticsFlowPlan }>
  | Readonly<{ kind: "rejected"; rejection: DomainRejection & { readonly reason: LogisticsFlowRejectionReason } }>;

/** Pure work planning only; does not create orders, update stock or persist data. */
export class LogisticsFlowService {
  planDcReceipt(input: DcReceiptFlowInput): LogisticsFlowDecision {
    return plan(input, "DC", ["receiving", "putaway"]);
  }

  planDcShipment(input: DcShipmentFlowInput): LogisticsFlowDecision {
    return plan(input, "DC", ["picking", "shipping"]);
  }

  /** Paired receipt/shipment import is not enforced by this per-detail planner. */
  planTc1(input: Tc1FlowInput): LogisticsFlowDecision {
    return plan(input, "TC1", ["receiving", "shipping"]);
  }

  planTc2(input: Tc2FlowInput): LogisticsFlowDecision {
    return plan(input, "TC2", input.sortingMethod === "container_sorting"
      ? ["receiving", "container_sorting", "shipping"]
      : ["receiving", "labeling", "sorting", "shipping"]);
  }
}

function plan(
  input: DetailLogisticsInput, expectedCode: "DC" | "TC1" | "TC2", workKinds: readonly LogisticsWorkKind[],
): LogisticsFlowDecision {
  const reason = input.detail.logisticsStockTypeId !== input.logisticsStockType.id
    ? "logistics_stock_type_reference_mismatch"
    : input.logisticsStockType.code !== expectedCode ? "logistics_stock_type_mismatch" : null;
  if (reason) {
    return {
      kind: "rejected",
      rejection: {
        reason,
        subjects: [{ kind: "voucher_detail", id: input.detail.id }],
      },
    };
  }
  return { kind: "accepted", plan: { voucherDetailId: input.detail.id, workKinds } };
}
