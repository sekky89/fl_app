// Generated from openapi/openapi.yaml. Do not edit by hand.
export const openApiRoutes = [
  {
    "method": "GET",
    "path": "/v1/session/configuration",
    "operationId": "getSessionConfiguration",
    "tag": "Session"
  },
  {
    "method": "GET",
    "path": "/v1/workflows/{workflowId}/step-1/items",
    "operationId": "listStep1Items",
    "tag": "Workflows"
  },
  {
    "method": "GET",
    "path": "/v1/workflows/{workflowId}/step-2/items",
    "operationId": "listStep2Items",
    "tag": "Workflows"
  },
  {
    "method": "POST",
    "path": "/v1/workflows/{workflowId}/actions/{actionId}",
    "operationId": "executeWorkflowAction",
    "tag": "Workflows"
  },
  {
    "method": "GET",
    "path": "/v1/operations/{operationId}",
    "operationId": "getOperation",
    "tag": "Operations"
  },
  {
    "method": "GET",
    "path": "/v1/parties",
    "operationId": "listParties",
    "tag": "Masters"
  },
  {
    "method": "POST",
    "path": "/v1/parties",
    "operationId": "createParty",
    "tag": "Masters"
  },
  {
    "method": "GET",
    "path": "/v1/parties/{partyId}",
    "operationId": "getParty",
    "tag": "Masters"
  },
  {
    "method": "PATCH",
    "path": "/v1/parties/{partyId}",
    "operationId": "updateParty",
    "tag": "Masters"
  },
  {
    "method": "GET",
    "path": "/v1/sites",
    "operationId": "listSites",
    "tag": "Masters"
  },
  {
    "method": "POST",
    "path": "/v1/sites",
    "operationId": "createSite",
    "tag": "Masters"
  },
  {
    "method": "GET",
    "path": "/v1/sites/{siteId}",
    "operationId": "getSite",
    "tag": "Masters"
  },
  {
    "method": "PATCH",
    "path": "/v1/sites/{siteId}",
    "operationId": "updateSite",
    "tag": "Masters"
  },
  {
    "method": "GET",
    "path": "/v1/product-families",
    "operationId": "listProductFamilies",
    "tag": "Masters"
  },
  {
    "method": "POST",
    "path": "/v1/product-families",
    "operationId": "createProductFamily",
    "tag": "Masters"
  },
  {
    "method": "GET",
    "path": "/v1/product-families/{productFamilyId}",
    "operationId": "getProductFamily",
    "tag": "Masters"
  },
  {
    "method": "PATCH",
    "path": "/v1/product-families/{productFamilyId}",
    "operationId": "updateProductFamily",
    "tag": "Masters"
  },
  {
    "method": "GET",
    "path": "/v1/products",
    "operationId": "listProducts",
    "tag": "Masters"
  },
  {
    "method": "POST",
    "path": "/v1/products",
    "operationId": "createProduct",
    "tag": "Masters"
  },
  {
    "method": "GET",
    "path": "/v1/products/{productId}",
    "operationId": "getProduct",
    "tag": "Masters"
  },
  {
    "method": "PATCH",
    "path": "/v1/products/{productId}",
    "operationId": "updateProduct",
    "tag": "Masters"
  },
  {
    "method": "GET",
    "path": "/v1/package-contents",
    "operationId": "listPackageContents",
    "tag": "Masters"
  },
  {
    "method": "POST",
    "path": "/v1/package-contents",
    "operationId": "createPackageContent",
    "tag": "Masters"
  },
  {
    "method": "GET",
    "path": "/v1/warehouses",
    "operationId": "listWarehouses",
    "tag": "Masters"
  },
  {
    "method": "POST",
    "path": "/v1/warehouses",
    "operationId": "createWarehouse",
    "tag": "Masters"
  },
  {
    "method": "GET",
    "path": "/v1/warehouses/{warehouseId}",
    "operationId": "getWarehouse",
    "tag": "Masters"
  },
  {
    "method": "PATCH",
    "path": "/v1/warehouses/{warehouseId}",
    "operationId": "updateWarehouse",
    "tag": "Masters"
  },
  {
    "method": "GET",
    "path": "/v1/locations",
    "operationId": "listLocations",
    "tag": "Masters"
  },
  {
    "method": "POST",
    "path": "/v1/locations",
    "operationId": "createLocation",
    "tag": "Masters"
  },
  {
    "method": "GET",
    "path": "/v1/locations/{locationId}",
    "operationId": "getLocation",
    "tag": "Masters"
  },
  {
    "method": "PATCH",
    "path": "/v1/locations/{locationId}",
    "operationId": "updateLocation",
    "tag": "Masters"
  },
  {
    "method": "GET",
    "path": "/v1/lots",
    "operationId": "listLots",
    "tag": "Masters"
  },
  {
    "method": "POST",
    "path": "/v1/lots",
    "operationId": "createLot",
    "tag": "Masters"
  },
  {
    "method": "GET",
    "path": "/v1/lots/{lotId}",
    "operationId": "getLot",
    "tag": "Masters"
  },
  {
    "method": "PATCH",
    "path": "/v1/lots/{lotId}",
    "operationId": "updateLot",
    "tag": "Masters"
  },
  {
    "method": "GET",
    "path": "/v1/product-identifiers",
    "operationId": "listProductIdentifiers",
    "tag": "Masters"
  },
  {
    "method": "POST",
    "path": "/v1/product-identifiers",
    "operationId": "createProductIdentifier",
    "tag": "Masters"
  },
  {
    "method": "GET",
    "path": "/v1/product-identifiers/{productIdentifierId}",
    "operationId": "getProductIdentifier",
    "tag": "Masters"
  },
  {
    "method": "PATCH",
    "path": "/v1/product-identifiers/{productIdentifierId}",
    "operationId": "updateProductIdentifier",
    "tag": "Masters"
  },
  {
    "method": "GET",
    "path": "/v1/business-documents",
    "operationId": "listBusinessDocuments",
    "tag": "BusinessDocuments"
  },
  {
    "method": "POST",
    "path": "/v1/business-documents",
    "operationId": "createBusinessDocument",
    "tag": "BusinessDocuments"
  },
  {
    "method": "GET",
    "path": "/v1/business-documents/{documentId}",
    "operationId": "getBusinessDocument",
    "tag": "BusinessDocuments"
  },
  {
    "method": "POST",
    "path": "/v1/business-documents/{documentId}/lines",
    "operationId": "addBusinessDocumentLine",
    "tag": "BusinessDocuments"
  },
  {
    "method": "POST",
    "path": "/v1/business-documents/{documentId}/issue",
    "operationId": "issueBusinessDocument",
    "tag": "BusinessDocuments"
  },
  {
    "method": "GET",
    "path": "/v1/warehouse-works",
    "operationId": "listWarehouseWorks",
    "tag": "WarehouseWorks"
  },
  {
    "method": "POST",
    "path": "/v1/warehouse-works",
    "operationId": "createWarehouseWork",
    "tag": "WarehouseWorks"
  },
  {
    "method": "GET",
    "path": "/v1/warehouse-works/{workId}",
    "operationId": "getWarehouseWork",
    "tag": "WarehouseWorks"
  },
  {
    "method": "POST",
    "path": "/v1/warehouse-works/{workId}/lines",
    "operationId": "addWarehouseWorkLine",
    "tag": "WarehouseWorks"
  },
  {
    "method": "POST",
    "path": "/v1/warehouse-works/{workId}/lines/{workLineId}/allocations",
    "operationId": "allocateWarehouseWorkLine",
    "tag": "WarehouseWorks"
  },
  {
    "method": "POST",
    "path": "/v1/warehouse-works/{workId}/release",
    "operationId": "releaseWarehouseWork",
    "tag": "WarehouseWorks"
  },
  {
    "method": "POST",
    "path": "/v1/warehouse-works/{workId}/lines/{workLineId}/confirm",
    "operationId": "confirmWarehouseWorkLine",
    "tag": "WarehouseWorks"
  },
  {
    "method": "POST",
    "path": "/v1/stock-postings",
    "operationId": "createStockPosting",
    "tag": "Inventory"
  },
  {
    "method": "GET",
    "path": "/v1/stock-postings/{postingId}",
    "operationId": "getStockPosting",
    "tag": "Inventory"
  },
  {
    "method": "GET",
    "path": "/v1/stock-balances",
    "operationId": "listStockBalances",
    "tag": "Inventory"
  },
  {
    "method": "POST",
    "path": "/v1/inventory-counts",
    "operationId": "createInventoryCount",
    "tag": "Inventory"
  },
  {
    "method": "GET",
    "path": "/v1/inventory-counts/{countId}",
    "operationId": "getInventoryCount",
    "tag": "Inventory"
  },
  {
    "method": "POST",
    "path": "/v1/inventory-counts/{countId}/lines",
    "operationId": "recordInventoryCountLine",
    "tag": "Inventory"
  },
  {
    "method": "POST",
    "path": "/v1/inventory-counts/{countId}/approve",
    "operationId": "approveInventoryCount",
    "tag": "Inventory"
  }
] as const;
