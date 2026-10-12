import type { BusinessEntity, BusinessId } from "./business_identity.ts";
import type { LogisticsWorkKind, Tc2SortingMethod } from "./logistics_flow.ts";

// Business-facing values; persistence metadata and DB value conversion remain outside domain.
export interface Lot extends BusinessEntity<"lot"> {
  readonly name: string | null;
}

export interface Transaction extends BusinessEntity<"transaction"> {
  readonly voucherNumber: string;
}
export interface Voucher extends BusinessEntity<"voucher"> {
  readonly transactionId: BusinessId<"transaction">;
  readonly voucherType: string;
  /** Calendar dates (YYYY-MM-DD), distinct from timestamp instants. */
  readonly plannedShipmentDate: string | null;
  readonly plannedReceiptDate: string | null;
  readonly plannedWorkDate: string | null;
  readonly deliveryFromOfficeId: BusinessId<"org_office"> | null;
  readonly deliveryToOfficeId: BusinessId<"org_office"> | null;
  readonly finalDeliveryToOfficeId: BusinessId<"org_office"> | null;
  readonly remarks: string | null;
}
export interface VoucherDetail extends BusinessEntity<"voucher_detail"> {
  readonly voucherId: BusinessId<"voucher">;
  readonly itemVariantId: BusinessId<"item_variant">;
  readonly packageQuantity: number;
  readonly looseQuantity: number;
  readonly unitsPerPackage: number;
  readonly unitWeight: number | null;
  readonly transactionLineNumber: number;
  readonly logisticsStockTypeId: BusinessId<"logistics_stock_type">;
}

/** One voucher detail's persisted logistics plan. */
export interface WorkOrder extends BusinessEntity<"work_order"> {
  readonly voucherDetailId: BusinessId<"voucher_detail">;
  readonly upstreamWorkOrderId: BusinessId<"work_order"> | null;
  readonly sortingMethod: Tc2SortingMethod | null;
  readonly plannedQuantity: number;
  readonly version: number;
}

/** A step in t_work_order_steps, rather than an independently allocated quantity. */
export interface WorkOrderDetail extends BusinessEntity<"work_order_detail"> {
  readonly workOrderId: BusinessId<"work_order">;
  readonly kind: LogisticsWorkKind;
  readonly sequence: number;
}

export interface WorkResult extends BusinessEntity<"work_result"> {
  readonly workOrderId: BusinessId<"work_order">;
  readonly workKind: LogisticsWorkKind;
  readonly reservationId: BusinessId<"stock_reservation"> | null;
  readonly quantity: number;
  readonly sourceLocationId: BusinessId<"location"> | null;
  readonly destinationLocationId: BusinessId<"location"> | null;
  readonly ownerOrgId: BusinessId<"org">;
  readonly lotId: BusinessId<"lot">;
  readonly stockStatusId: BusinessId<"stock_status">;
  readonly deliveryToOfficeId: BusinessId<"org_office"> | null;
  readonly containerCode: string | null;
  readonly operationKey: string;
}


/** One stock key's count baseline and explicit observed quantity. */
export interface InventoryCount extends BusinessEntity<"inventory_count"> {
  readonly stockBalanceId: BusinessId<"stock_balance">;
  readonly baselineQuantity: number;
  readonly baselineMovementId: BusinessId<"stock_movement_detail"> | 0;
  readonly countedQuantity: number | null;
  readonly version: number;
  readonly approvedAt: Date | null;
}


export interface StockReservation extends BusinessEntity<"stock_reservation"> {
  readonly voucherDetailId: BusinessId<"voucher_detail">;
  readonly stockBalanceId: BusinessId<"stock_balance">;
  readonly quantity: number;
  readonly consumedQuantity: number;
  readonly released: boolean;
  readonly version: number;
}

/** Active stock allocation, transferred between locations under one reservation. */
export interface StockReservationDetail extends BusinessEntity<"stock_reservation_detail"> {
  readonly reservationId: BusinessId<"stock_reservation">;
  readonly stockBalanceId: BusinessId<"stock_balance">;
  readonly quantity: number;
}

export interface StockMovement extends BusinessEntity<"stock_movement"> {
  readonly workResultId: BusinessId<"work_result"> | null;
  readonly inventoryCountId: BusinessId<"inventory_count"> | null;
  readonly operationKey: string | null;
}

export interface StockMovementDetail extends BusinessEntity<"stock_movement_detail"> {
  readonly movementId: BusinessId<"stock_movement">;
  readonly stockBalanceId: BusinessId<"stock_balance">;
  readonly quantityDelta: number;
}
/** Names may be absent; every stock dimension still has a referenced identity. */
export interface StockKey {
  readonly ownerOrgId: BusinessId<"org">;
  readonly itemVariantId: BusinessId<"item_variant">;
  readonly locationId: BusinessId<"location">;
  readonly lotId: BusinessId<"lot">;
  readonly stockStatusId: BusinessId<"stock_status">;
}

export interface StockBalance extends BusinessEntity<"stock_balance">, StockKey {
  readonly quantity: number;
  readonly reservedQuantity: number;
}
