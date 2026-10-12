// Generated from openapi/openapi.yaml. Do not edit by hand.
export const openApiRoutes = [
  {
    "method": "POST",
    "path": "/v1/lots",
    "operationId": "createLot",
    "tag": "Lots"
  },
  {
    "method": "GET",
    "path": "/v1/logistics/masters",
    "operationId": "getLogisticsMasters",
    "tag": "Logistics"
  },
  {
    "method": "GET",
    "path": "/v1/logistics/candidates",
    "operationId": "listLogisticsCandidates",
    "tag": "Logistics"
  },
  {
    "method": "GET",
    "path": "/v1/logistics/work-orders",
    "operationId": "listWorkOrders",
    "tag": "Logistics"
  },
  {
    "method": "POST",
    "path": "/v1/logistics/work-orders",
    "operationId": "createWorkOrder",
    "tag": "Logistics"
  },
  {
    "method": "GET",
    "path": "/v1/logistics/work-orders/{workOrderId}",
    "operationId": "getWorkOrder",
    "tag": "Logistics"
  },
  {
    "method": "POST",
    "path": "/v1/logistics/work-orders/{workOrderId}/results",
    "operationId": "recordWorkResult",
    "tag": "Logistics"
  },
  {
    "method": "GET",
    "path": "/v1/stocks",
    "operationId": "listStockBalances",
    "tag": "Logistics"
  },
  {
    "method": "GET",
    "path": "/v1/stock-reservations",
    "operationId": "listStockReservations",
    "tag": "Logistics"
  },
  {
    "method": "POST",
    "path": "/v1/stock-reservations",
    "operationId": "createStockReservation",
    "tag": "Logistics"
  },
  {
    "method": "PUT",
    "path": "/v1/stock-reservations/{reservationId}",
    "operationId": "updateStockReservation",
    "tag": "Logistics"
  },
  {
    "method": "DELETE",
    "path": "/v1/stock-reservations/{reservationId}",
    "operationId": "releaseStockReservation",
    "tag": "Logistics"
  },
  {
    "method": "GET",
    "path": "/v1/inventory-counts",
    "operationId": "listInventoryCounts",
    "tag": "Logistics"
  },
  {
    "method": "POST",
    "path": "/v1/inventory-counts",
    "operationId": "createInventoryCount",
    "tag": "Logistics"
  },
  {
    "method": "PUT",
    "path": "/v1/inventory-counts/{inventoryCountId}/count",
    "operationId": "recordInventoryCount",
    "tag": "Logistics"
  },
  {
    "method": "POST",
    "path": "/v1/inventory-counts/{inventoryCountId}/approve",
    "operationId": "approveInventoryCount",
    "tag": "Logistics"
  },
  {
    "method": "POST",
    "path": "/v1/csv-import-settings",
    "operationId": "createCsvImportSetting",
    "tag": "CsvImportSettings"
  },
  {
    "method": "GET",
    "path": "/v1/csv-import-settings",
    "operationId": "listCsvImportSettings",
    "tag": "CsvImportSettings"
  },
  {
    "method": "GET",
    "path": "/v1/csv-import-settings/{settingId}",
    "operationId": "getCsvImportSetting",
    "tag": "CsvImportSettings"
  },
  {
    "method": "PUT",
    "path": "/v1/csv-import-settings/{settingId}",
    "operationId": "updateCsvImportSetting",
    "tag": "CsvImportSettings"
  },
  {
    "method": "POST",
    "path": "/v1/voucher-imports/{voucherType}/jobs",
    "operationId": "createVoucherImportJob",
    "tag": "VoucherImports"
  },
  {
    "method": "GET",
    "path": "/v1/voucher-import-jobs/{jobId}",
    "operationId": "getVoucherImportJob",
    "tag": "VoucherImports"
  },
  {
    "method": "PUT",
    "path": "/v1/voucher-import-jobs/{jobId}/file",
    "operationId": "uploadVoucherCsv",
    "tag": "VoucherUploads"
  },
  {
    "method": "GET",
    "path": "/v1/session/configuration",
    "operationId": "getSessionConfiguration",
    "tag": "Session"
  }
] as const;
