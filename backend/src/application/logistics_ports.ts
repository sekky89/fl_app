import type { LogisticsDetail, LogisticsResultInput, LogisticsWorkPlan, LogisticsStockEffects } from "../domain/logistics_execution.ts";
import type { AcceptedRequest, RequestAdmission } from "./voucher_import_ports.ts";

export type LogisticsCommand = { readonly kind: "plan"; readonly plan: LogisticsWorkPlan }
  | { readonly kind: "execute"; readonly workOrderId: number; readonly input: LogisticsResultInput }
  | { readonly kind: "reserve"; readonly voucherDetailId: number; readonly stockBalanceId: number; readonly quantity: number }
  | { readonly kind: "change_reservation"; readonly reservationId: number; readonly expectedVersion: number; readonly quantity: number }
  | { readonly kind: "release_reservation"; readonly reservationId: number; readonly expectedVersion: number }
  | { readonly kind: "start_count"; readonly stockBalanceId: number }
  | { readonly kind: "record_count"; readonly inventoryCountId: number; readonly expectedVersion: number; readonly quantity: number }
  | { readonly kind: "approve_count"; readonly inventoryCountId: number; readonly expectedVersion: number };
/** Admitted execution commands carry the domain's posting and reservation decision. */
export type LogisticsMutation = Exclude<LogisticsCommand, { kind: "execute" }>
  | (Extract<LogisticsCommand, { kind: "execute" }> & { readonly effects: LogisticsStockEffects });
export interface LogisticsActionResult { readonly status: number; readonly body: unknown; readonly retryable?: boolean; }
export interface LogisticsPorts {
  admit(key: string, fingerprint: string, expiresAt: number): Promise<RequestAdmission>;
  fail(claim: AcceptedRequest, status: number, code: string): Promise<void>;
  findDetail(id: number): Promise<LogisticsDetail | null>;
  mutate(claim: AcceptedRequest, command: LogisticsMutation): Promise<LogisticsActionResult>;
}
