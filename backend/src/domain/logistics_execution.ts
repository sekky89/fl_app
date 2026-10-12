import { LogisticsFlowService, type LogisticsWorkKind, type Tc2SortingMethod } from "./logistics_flow.ts";
import type { BusinessId } from "./business_identity.ts";

export interface LogisticsDetail {
  readonly id: number;
  readonly voucherType: string;
  readonly itemVariantId: number;
  readonly packageQuantity: number;
  readonly looseQuantity: number;
  readonly unitsPerPackage: number;
  readonly logisticsStockTypeId: number;
  readonly logisticsStockTypeCode: string;
}
export interface LogisticsWorkPlan { readonly voucherDetailId: number; readonly upstreamWorkOrderId: number | null; readonly sortingMethod: Tc2SortingMethod | null; readonly quantity: number; readonly kinds: readonly LogisticsWorkKind[]; }
export interface LogisticsResultInput {
  readonly workKind: LogisticsWorkKind;
  readonly quantity: number;
  readonly ownerOrgId: number;
  readonly lotId: number;
  readonly stockStatusId: number;
  readonly sourceLocationId?: number;
  readonly destinationLocationId?: number;
  readonly deliveryToOfficeId?: number;
  readonly containerCode?: string;
  readonly reservationId?: number;
}
export function planLogisticsWork(detail: LogisticsDetail, sortingMethod?: Tc2SortingMethod, upstreamWorkOrderId?: number): LogisticsWorkPlan | null {
  const quantity = detail.packageQuantity * detail.unitsPerPackage + detail.looseQuantity;
  if (!Number.isSafeInteger(quantity) || quantity < 1) return null;
  const service = new LogisticsFlowService();
  const input = { detail: { id: detail.id as BusinessId<"voucher_detail">,
    logisticsStockTypeId: detail.logisticsStockTypeId as BusinessId<"logistics_stock_type"> },
    logisticsStockType: { id: detail.logisticsStockTypeId as BusinessId<"logistics_stock_type">, code: detail.logisticsStockTypeCode } };
  if (detail.voucherType === "putaway" || detail.voucherType === "picking") return { voucherDetailId: detail.id,
    upstreamWorkOrderId: null, sortingMethod: null, quantity, kinds: [detail.voucherType] };
  if (detail.voucherType !== "receipt" && detail.voucherType !== "shipment") return null;
  if (upstreamWorkOrderId !== undefined && (detail.voucherType !== "shipment" || detail.logisticsStockTypeCode === "DC")) return null;
  if (detail.voucherType === "shipment" && detail.logisticsStockTypeCode === "TC2" && upstreamWorkOrderId === undefined) return null;
  const decision = detail.logisticsStockTypeCode === "DC"
    ? detail.voucherType === "receipt" ? service.planDcReceipt(input) : detail.voucherType === "shipment" ? service.planDcShipment(input) : null
    : detail.logisticsStockTypeCode === "TC1" ? service.planTc1(input)
    : detail.logisticsStockTypeCode === "TC2" && (sortingMethod || detail.voucherType === "shipment")
      ? service.planTc2({ ...input, sortingMethod: sortingMethod ?? "labeling_and_sorting" }) : null;
  if (!decision || decision.kind === "rejected") return null;
  const kinds = detail.logisticsStockTypeCode === "DC" ? decision.plan.workKinds
    : detail.voucherType === "shipment" ? ["shipping" as const] : decision.plan.workKinds.filter((kind) => kind !== "shipping");
  return { voucherDetailId: detail.id, upstreamWorkOrderId: upstreamWorkOrderId ?? null,
    sortingMethod: detail.logisticsStockTypeCode === "TC2" && detail.voucherType === "receipt" ? sortingMethod! : null, quantity, kinds };
}
export function validateLogisticsResult(input: LogisticsResultInput): string | null {
  const kinds: readonly string[] = ["receiving", "putaway", "picking", "labeling", "sorting", "container_sorting", "shipping"];
  if (!kinds.includes(input.workKind) || !Number.isSafeInteger(input.quantity) || input.quantity < 1) return "logistics.invalid_quantity";
  const ids = [input.ownerOrgId, input.lotId, input.stockStatusId, input.sourceLocationId, input.destinationLocationId, input.deliveryToOfficeId, input.reservationId];
  if (ids.some((id) => id !== undefined && (!Number.isSafeInteger(id) || id < 1))) return "logistics.invalid_reference";
  if (input.workKind === "receiving" && input.destinationLocationId === undefined) return "logistics.destination_required";
  if (input.workKind === "shipping" && input.sourceLocationId === undefined) return "logistics.source_required";
  if (["putaway", "picking", "sorting", "container_sorting"].includes(input.workKind)
    && (input.sourceLocationId === undefined || input.destinationLocationId === undefined || input.sourceLocationId === input.destinationLocationId)) return "logistics.movement_locations_required";
  if (["sorting", "container_sorting"].includes(input.workKind) && input.deliveryToOfficeId === undefined) return "logistics.destination_office_required";
  if (input.workKind === "container_sorting" && (!input.containerCode || !input.containerCode.trim())) return "logistics.container_required";
  if (input.reservationId !== undefined && input.workKind !== "picking" && input.workKind !== "shipping") return "logistics.reservation_not_applicable";
  return null;
}

/** Quantity effects determined from an already validated execution input. */
export interface LogisticsStockEffects {
  readonly sourceQuantityDelta: number | null;
  readonly destinationQuantityDelta: number | null;
  readonly reservationDisposition: "none" | "transfer" | "consume";
}

/** Pure posting and reservation policy; fresh balance/ordering guards remain in storage. */
export function planLogisticsStockEffects(input: LogisticsResultInput): LogisticsStockEffects {
  const sourceQuantityDelta = input.workKind === "receiving" || input.workKind === "labeling" ? null : -input.quantity;
  const destinationQuantityDelta = input.workKind === "shipping" || input.workKind === "labeling" ? null : input.quantity;
  const reservationDisposition = input.reservationId === undefined ? "none"
    : input.workKind === "shipping" ? "consume" : "transfer";
  return { sourceQuantityDelta, destinationQuantityDelta, reservationDisposition };
}
