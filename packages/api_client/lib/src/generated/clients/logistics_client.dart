// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/accept_language.dart';
import '../models/approve_inventory_count_request.dart';
import '../models/create_inventory_count_request.dart';
import '../models/create_stock_reservation_request.dart';
import '../models/create_work_order_request.dart';
import '../models/inventory_count.dart';
import '../models/inventory_count_page.dart';
import '../models/kind.dart';
import '../models/logistics_candidate_page.dart';
import '../models/logistics_masters.dart';
import '../models/logistics_work_order.dart';
import '../models/logistics_work_order_page.dart';
import '../models/logistics_work_result.dart';
import '../models/record_inventory_count_request.dart';
import '../models/record_work_result_request.dart';
import '../models/stock_balance_page.dart';
import '../models/stock_reservation.dart';
import '../models/stock_reservation_page.dart';
import '../models/update_stock_reservation_request.dart';
import '../models/voucher_type.dart';

part 'logistics_client.g.dart';

@RestApi()
abstract class LogisticsClient {
  factory LogisticsClient(Dio dio, {String? baseUrl}) = _LogisticsClient;

  static const Map<String, dynamic> getLogisticsMastersOpenapiExtras = <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Logistics"],
      'operationId': "getLogisticsMasters",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> listLogisticsCandidatesOpenapiExtras = <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Logistics"],
      'operationId': "listLogisticsCandidates",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> listWorkOrdersOpenapiExtras = <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Logistics"],
      'operationId': "listWorkOrders",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> createWorkOrderOpenapiExtras = <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Logistics"],
      'operationId': "createWorkOrder",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> getWorkOrderOpenapiExtras = <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Logistics"],
      'operationId': "getWorkOrder",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> recordWorkResultOpenapiExtras = <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Logistics"],
      'operationId': "recordWorkResult",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> listStockBalancesOpenapiExtras = <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Logistics"],
      'operationId': "listStockBalances",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> listStockReservationsOpenapiExtras = <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Logistics"],
      'operationId': "listStockReservations",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> createStockReservationOpenapiExtras = <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Logistics"],
      'operationId': "createStockReservation",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> updateStockReservationOpenapiExtras = <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Logistics"],
      'operationId': "updateStockReservation",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> releaseStockReservationOpenapiExtras = <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Logistics"],
      'operationId': "releaseStockReservation",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> listInventoryCountsOpenapiExtras = <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Logistics"],
      'operationId': "listInventoryCounts",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> createInventoryCountOpenapiExtras = <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Logistics"],
      'operationId': "createInventoryCount",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> recordInventoryCountOpenapiExtras = <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Logistics"],
      'operationId': "recordInventoryCount",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> approveInventoryCountOpenapiExtras = <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Logistics"],
      'operationId': "approveInventoryCount",
      'externalDocsUrl': null,
    },
  };

  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/logistics/masters')
  Future<HttpResponse<LogisticsMasters>> getLogisticsMasters({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras = LogisticsClient.getLogisticsMastersOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/logistics/candidates')
  Future<HttpResponse<LogisticsCandidatePage>> listLogisticsCandidates({
    @Query('kind') required Kind kind,
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Query('limit') int? limit = 50,
    @Query('partnerOrgId') int? partnerOrgId,
    @Query('officeId') int? officeId,
    @Query('destinationOfficeId') int? destinationOfficeId,
    @Query('afterId') int? afterId,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras = LogisticsClient.listLogisticsCandidatesOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/logistics/work-orders')
  Future<HttpResponse<LogisticsWorkOrderPage>> listWorkOrders({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Query('limit') int? limit = 50,
    @Query('itemVariantId') int? itemVariantId,
    @Query('voucherType') VoucherType? voucherType,
    @Query('afterId') int? afterId,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras = LogisticsClient.listWorkOrdersOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than one hour old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @POST('/v1/logistics/work-orders')
  Future<HttpResponse<LogisticsWorkOrder>> createWorkOrder({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required CreateWorkOrderRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras = LogisticsClient.createWorkOrderOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/logistics/work-orders/{workOrderId}')
  Future<HttpResponse<LogisticsWorkOrder>> getWorkOrder({
    @Path('workOrderId') required int workOrderId,
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras = LogisticsClient.getWorkOrderOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than one hour old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @POST('/v1/logistics/work-orders/{workOrderId}/results')
  Future<HttpResponse<LogisticsWorkResult>> recordWorkResult({
    @Path('workOrderId') required int workOrderId,
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required RecordWorkResultRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras = LogisticsClient.recordWorkResultOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/stocks')
  Future<HttpResponse<StockBalancePage>> listStockBalances({
    @Query('ownerOrgId') required int ownerOrgId,
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Query('limit') int? limit = 50,
    @Query('itemVariantId') int? itemVariantId,
    @Query('locationId') int? locationId,
    @Query('afterId') int? afterId,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras = LogisticsClient.listStockBalancesOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/stock-reservations')
  Future<HttpResponse<StockReservationPage>> listStockReservations({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Query('limit') int? limit = 50,
    @Query('stockBalanceId') int? stockBalanceId,
    @Query('afterId') int? afterId,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras = LogisticsClient.listStockReservationsOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than one hour old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @POST('/v1/stock-reservations')
  Future<HttpResponse<StockReservation>> createStockReservation({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required CreateStockReservationRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras = LogisticsClient.createStockReservationOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than one hour old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @PUT('/v1/stock-reservations/{reservationId}')
  Future<HttpResponse<StockReservation>> updateStockReservation({
    @Path('reservationId') required int reservationId,
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required UpdateStockReservationRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras = LogisticsClient.updateStockReservationOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than one hour old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @DELETE('/v1/stock-reservations/{reservationId}')
  Future<HttpResponse<StockReservation>> releaseStockReservation({
    @Query('expectedVersion') required int expectedVersion,
    @Path('reservationId') required int reservationId,
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras = LogisticsClient.releaseStockReservationOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/inventory-counts')
  Future<HttpResponse<InventoryCountPage>> listInventoryCounts({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Query('limit') int? limit = 50,
    @Query('stockBalanceId') int? stockBalanceId,
    @Query('afterId') int? afterId,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras = LogisticsClient.listInventoryCountsOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than one hour old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @POST('/v1/inventory-counts')
  Future<HttpResponse<InventoryCount>> createInventoryCount({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required CreateInventoryCountRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras = LogisticsClient.createInventoryCountOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than one hour old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @PUT('/v1/inventory-counts/{inventoryCountId}/count')
  Future<HttpResponse<InventoryCount>> recordInventoryCount({
    @Path('inventoryCountId') required int inventoryCountId,
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required RecordInventoryCountRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras = LogisticsClient.recordInventoryCountOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than one hour old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @POST('/v1/inventory-counts/{inventoryCountId}/approve')
  Future<HttpResponse<InventoryCount>> approveInventoryCount({
    @Path('inventoryCountId') required int inventoryCountId,
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required ApproveInventoryCountRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras = LogisticsClient.approveInventoryCountOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });
}
