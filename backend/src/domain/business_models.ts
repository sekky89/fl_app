import type { BusinessEntity, BusinessId } from "./business_identity.ts";

// Attributes, associations and lifecycles are deferred; these are not DB rows.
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

export interface WorkOrder extends BusinessEntity<"work_order"> {}
export interface WorkOrderDetail extends BusinessEntity<"work_order_detail"> {}
export interface WorkResult extends BusinessEntity<"work_result"> {}
export interface WorkAllocation extends BusinessEntity<"work_allocation"> {}

export interface InventoryCount extends BusinessEntity<"inventory_count"> {}
export interface InventoryCountDetail extends BusinessEntity<"inventory_count_detail"> {}

export interface StockReservation extends BusinessEntity<"stock_reservation"> {}
export interface StockReservationDetail extends BusinessEntity<"stock_reservation_detail"> {}

export interface StockMovement extends BusinessEntity<"stock_movement"> {}
export interface StockMovementDetail extends BusinessEntity<"stock_movement_detail"> {}
/** Names may be absent; every stock dimension still has a referenced identity. */
export interface StockKey {
  readonly ownerOrgId: BusinessId<"org">;
  readonly itemVariantId: BusinessId<"item_variant">;
  readonly locationId: BusinessId<"location">;
  readonly lotId: BusinessId<"lot">;
  readonly stockStatusId: BusinessId<"stock_status">;
}

export interface StockBalance extends BusinessEntity<"stock_balance">, StockKey {}
