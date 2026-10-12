import { D1Dialect } from "@notsplol/kysely-d1";
import type { Kyselify } from "drizzle-orm/kysely";
import { Kysely } from "kysely";
import {
  mOrgs, mOrgOffices, mUsers, mUserOrgRelations, mCodeTypes, mCodes,
  mQuantityUnits, mItems, mItemPackages, mItemVariants, mItemCategories, mLocations, mLocationGroups, mStockStatuses, mLogisticsStockTypes,
  tLots, tTransactions, tVouchers, tVoucherDetails,
  tStockMovements, tStockMovementDetails, tStockBalances,
  tWorkOrders, tWorkOrderSteps, tWorkResults, tStockReservations, tStockReservationDetails, tInventoryCounts,
  sOrgs, sOrgOffices, sUsers, apiRequestRecords, tVoucherImportJobs, sCsvImportSettings, sCsvImportMappings, sCsvImportMappingColumns,
} from "./schema.ts";

const tables = {
  m_orgs: mOrgs, m_org_offices: mOrgOffices, m_users: mUsers,
  m_user_org_relations: mUserOrgRelations, m_code_types: mCodeTypes, m_codes: mCodes,
  m_quantity_units: mQuantityUnits, m_items: mItems, m_item_packages: mItemPackages, m_item_variants: mItemVariants,
  m_item_categories: mItemCategories,
  m_locations: mLocations, m_location_groups: mLocationGroups, m_stock_statuses: mStockStatuses,
  m_logistics_stock_types: mLogisticsStockTypes,
  t_lots: tLots, t_transactions: tTransactions, t_vouchers: tVouchers, t_voucher_details: tVoucherDetails,
  t_stock_movements: tStockMovements, t_stock_movement_details: tStockMovementDetails,
  t_stock_balances: tStockBalances,
  t_work_orders: tWorkOrders, t_work_order_steps: tWorkOrderSteps, t_work_results: tWorkResults,
  t_stock_reservations: tStockReservations, t_stock_reservation_details: tStockReservationDetails,
  t_inventory_counts: tInventoryCounts,
  s_orgs: sOrgs, s_org_offices: sOrgOffices, s_users: sUsers,
  api_request_records: apiRequestRecords, t_voucher_import_jobs: tVoucherImportJobs,
  s_csv_import_settings: sCsvImportSettings, s_csv_import_mappings: sCsvImportMappings, s_csv_import_mapping_columns: sCsvImportMappingColumns,
} as const;

// A table key must match the actual Drizzle SQL table name at compile time.
type NamesMatch<T extends { [K in keyof T]: { _: { name: K } } }> = T;
export type CheckedTables = NamesMatch<typeof tables>;
export type Database = { [Name in keyof CheckedTables]: Kyselify<CheckedTables[Name]> };

export function createDatabase(binding: D1Database): Kysely<Database> {
  return new Kysely<Database>({ dialect: new D1Dialect({ database: binding }) });
}
