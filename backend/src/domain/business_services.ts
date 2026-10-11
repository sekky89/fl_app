import type { BusinessDraft, DomainDecision } from "./business_identity.ts";
import type {
  InventoryCount, InventoryCountDetail, StockBalance, StockMovement,
  StockMovementDetail, StockReservation, StockReservationDetail,
  VoucherDetail, WorkAllocation, WorkOrder, WorkOrderDetail, WorkResult,
} from "./business_models.ts";
import type { ItemPackage } from "./master_models.ts";

// Pure, synchronous planning contracts. Models and operation-specific inputs
// must gain their business attributes before implementations can be connected.
export interface WorkAllocationInput {
  readonly voucherDetails: readonly VoucherDetail[];
  readonly workOrderDetails: readonly WorkOrderDetail[];
  readonly existingAllocations: readonly WorkAllocation[];
  readonly proposedAllocations: readonly BusinessDraft<WorkAllocation>[];
}

export interface WorkAllocationPlan {
  readonly allocations: readonly BusinessDraft<WorkAllocation>[];
}

/** Determines work assignments; does not reserve physical stock. */
export interface WorkAllocationService {
  plan(input: WorkAllocationInput): DomainDecision<WorkAllocationPlan>;
}

export interface WorkExecutionInput {
  readonly workOrder: WorkOrder;
  readonly workOrderDetail: WorkOrderDetail;
  readonly allocations: readonly WorkAllocation[];
  readonly priorResults: readonly WorkResult[];
  readonly proposedResult: BusinessDraft<WorkResult>;
}

export interface WorkExecutionPlan {
  readonly result: BusinessDraft<WorkResult>;
  readonly workOrder: WorkOrder;
}

/** Determines whether a partial result is admissible; does not commit it. */
export interface WorkExecutionService {
  plan(input: WorkExecutionInput): DomainDecision<WorkExecutionPlan>;
}

export interface StockMovementPlan {
  readonly movement: BusinessDraft<StockMovement>;
  readonly details: readonly BusinessDraft<StockMovementDetail>[];
}

export interface StockMovementInput {
  readonly workOrder: WorkOrder;
  readonly workOrderDetails: readonly WorkOrderDetail[];
  readonly workResult: WorkResult | BusinessDraft<WorkResult>;
  readonly proposedMovement: StockMovementPlan | null;
}

/** Determines movement lines for an execution result, including sorting. */
export interface StockMovementService {
  plan(input: StockMovementInput): DomainDecision<StockMovementPlan | null>;
}

export interface PackageConversionInput {
  readonly sourcePackage: ItemPackage;
  readonly destinationPackage: ItemPackage;
  readonly proposedMovement: StockMovementPlan;
}

export interface PackageConversionPlan {
  readonly sourcePackage: ItemPackage;
  readonly destinationPackage: ItemPackage;
  readonly stockMovement: StockMovementPlan;
}

/** Conversion ratios and their historical snapshot are deferred contracts. */
export interface PackageConversionService {
  plan(input: PackageConversionInput): DomainDecision<PackageConversionPlan>;
}

export interface InventoryCountInput {
  readonly count: InventoryCount;
  readonly details: readonly InventoryCountDetail[];
  readonly baselineBalances: readonly StockBalance[];
  readonly currentBalances: readonly StockBalance[];
  readonly subsequentMovements: readonly StockMovement[];
  readonly subsequentMovementDetails: readonly StockMovementDetail[];
  readonly proposedAdjustment: StockMovementPlan | null;
}

export interface InventoryCountPlan {
  readonly count: InventoryCount;
  readonly details: readonly InventoryCountDetail[];
  /** No movement is needed when the confirmed difference is zero. */
  readonly adjustment: StockMovementPlan | null;
}

/** Computes a proposal; authorization and atomic approval belong to application/storage. */
export interface InventoryCountService {
  plan(input: InventoryCountInput): DomainDecision<InventoryCountPlan>;
}

export interface StockReservationPlan {
  readonly reservation: StockReservation;
  readonly details: readonly StockReservationDetail[];
}

export interface StockReservationDraftPlan {
  readonly reservation: BusinessDraft<StockReservation>;
  readonly details: readonly BusinessDraft<StockReservationDetail>[];
}

export interface StockReservationInput {
  readonly voucherDetails: readonly VoucherDetail[];
  readonly balances: readonly StockBalance[];
  readonly existingReservations: readonly StockReservation[];
  readonly existingReservationDetails: readonly StockReservationDetail[];
  readonly proposedReservation: StockReservationDraftPlan;
}

export interface StockReservationChangeInput extends Omit<StockReservationInput, "proposedReservation"> {
  readonly proposedReservation: StockReservationPlan;
  readonly currentReservation: StockReservationPlan;
}

export interface StockReservationReleaseInput {
  readonly currentReservation: StockReservationPlan;
}

export interface StockReservationConsumptionInput extends StockReservationChangeInput {
  readonly workResult: WorkResult | BusinessDraft<WorkResult>;
  readonly stockMovement: StockMovementPlan | null;
}

/** Reservation handoff and consumption rules must preserve shipment-wait stock ownership. */
export interface StockReservationService {
  reserve(input: StockReservationInput): DomainDecision<StockReservationDraftPlan>;
  change(input: StockReservationChangeInput): DomainDecision<StockReservationPlan>;
  release(input: StockReservationReleaseInput): DomainDecision<StockReservationPlan>;
  consume(input: StockReservationConsumptionInput): DomainDecision<StockReservationPlan>;
}
