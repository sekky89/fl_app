/** Initial contracts for the replacement model; no runtime validation or ID issuance. */
export type BusinessEntityKind =
  | "org" | "org_office" | "user" | "user_org_relation"
  | "org_setting" | "org_office_setting" | "user_setting"
  | "code_type" | "code" | "quantity_unit" | "item" | "item_package" | "item_variant" | "item_category"
  | "location" | "location_group" | "stock_status" | "logistics_stock_type"
  | "lot" | "transaction" | "voucher" | "voucher_detail"
  | "work_order" | "work_order_detail" | "work_result" | "work_allocation"
  | "inventory_count" | "inventory_count_detail"
  | "stock_reservation" | "stock_reservation_detail"
  | "stock_movement" | "stock_movement_detail" | "stock_balance";

declare const businessIdKind: unique symbol;

/** Tenant-local, database-assigned integer IDs, distinguished by business kind. */
export type BusinessId<Kind extends BusinessEntityKind> = number & {
  readonly [businessIdKind]: Kind;
};

export interface BusinessEntity<Kind extends BusinessEntityKind> {
  readonly id: BusinessId<Kind>;
}

/** Proposed new records have no ID until persistence assigns one. */
export type BusinessDraft<Model extends BusinessEntity<BusinessEntityKind>> =
  Omit<Model, "id"> & Readonly<{ id?: never }>;

export type BusinessReference = {
  [Kind in BusinessEntityKind]: Readonly<{
    kind: Kind;
    id: BusinessId<Kind>;
  }>;
}[BusinessEntityKind];

/** Rejection reasons will be specified with the operation's business attributes. */
export interface DomainRejection {
  readonly subjects: readonly [BusinessReference, ...BusinessReference[]];
}

export type DomainDecision<Plan> =
  | Readonly<{ kind: "accepted"; plan: Plan }>
  | Readonly<{ kind: "rejected"; rejection: DomainRejection }>;
