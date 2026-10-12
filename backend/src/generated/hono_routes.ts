// Generated from openapi/openapi.yaml. Do not edit by hand.
export const openApiRoutes = [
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
    "method": "GET",
    "path": "/v1/session/configuration",
    "operationId": "getSessionConfiguration",
    "tag": "Session"
  },
  {
    "method": "GET",
    "path": "/v1/operations/{operationId}",
    "operationId": "getOperation",
    "tag": "Operations"
  }
] as const;
