import type { BusinessEntity, BusinessId } from "./business_identity.ts";

// Only identity and the agreed references are defined at this stage.
export interface Org extends BusinessEntity<"org"> {
  readonly code: string;
  readonly name: string;
}

export interface OrgOffice extends BusinessEntity<"org_office"> {
  readonly code: string;
  readonly name: string;
  readonly orgId: BusinessId<"org">;
}

export interface User extends BusinessEntity<"user"> {
  readonly orgId: BusinessId<"org">;
}

export interface UserOrgRelation extends BusinessEntity<"user_org_relation"> {
  readonly orgId: BusinessId<"org">;
  readonly userId: BusinessId<"user">;
}

export interface CodeType extends BusinessEntity<"code_type"> {
  readonly code: string;
  readonly name: string;
  readonly parentCodeTypeId: BusinessId<"code_type"> | null;
}

export interface Code extends BusinessEntity<"code"> {
  readonly code: string;
  readonly name: string;
  readonly codeTypeId: BusinessId<"code_type">;
}

export interface QuantityUnit extends BusinessEntity<"quantity_unit"> {
  readonly code: string;
  readonly name: string;
}

export type ItemWeightType = "fixed" | "variable";

export interface Item extends BusinessEntity<"item"> {
  readonly code: string;
  readonly itemCategoryId: BusinessId<"item_category">;
  readonly weightType: ItemWeightType;
}

export interface ItemPackage extends BusinessEntity<"item_package"> {
  readonly itemId: BusinessId<"item">;
  readonly packageUnitId: BusinessId<"quantity_unit">;
  /** Integer content quantity in one package; no weight conversion. */
  readonly packageQuantity: number;
  readonly contentUnitId: BusinessId<"quantity_unit">;
  readonly janCode: string | null;
  readonly itfCode: string | null;
  readonly gtin: string | null;
}

export interface ItemVariant extends BusinessEntity<"item_variant"> {
  readonly itemPackageId: BusinessId<"item_package">;
  readonly origin: string | null;
  readonly specification: string | null;
}

export interface ItemCategory extends BusinessEntity<"item_category"> {}

export interface LogisticsStockType extends BusinessEntity<"logistics_stock_type"> {
  readonly code: string;
  readonly name: string;
}

export interface StockStatus extends BusinessEntity<"stock_status"> {}

export interface Location extends BusinessEntity<"location"> {
  readonly name: string | null;
  readonly parentLocationId: BusinessId<"location"> | null;
}

export interface LocationGroup extends BusinessEntity<"location_group"> {}
