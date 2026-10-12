// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_client.dart';

// dart format off

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: type=lint
// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations,unused_element_parameter,avoid_unused_constructor_parameters,unreachable_from_main,avoid_redundant_argument_values

class _LogisticsClient implements LogisticsClient {
  _LogisticsClient(this._dio, {this.baseUrl, this.errorLogger});

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<HttpResponse<LogisticsMasters>> getLogisticsMasters({
    required AcceptLanguage acceptLanguage,
    String? xRequestId,
    Map<String, dynamic>? extras =
        LogisticsClient.getLogisticsMastersOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Accept-Language': acceptLanguage,
      r'X-Request-Id': xRequestId,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final newOptions = newRequestOptions(options);
    newOptions.extra.addAll(_extra);
    newOptions.headers.addAll(_dio.options.headers);
    newOptions.headers.addAll(_headers);
    final _options = newOptions.copyWith(
      method: 'GET',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/logistics/masters',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late LogisticsMasters _value;
    try {
      _value = LogisticsMasters.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<LogisticsCandidatePage>> listLogisticsCandidates({
    required Kind kind,
    required AcceptLanguage acceptLanguage,
    int? limit = 50,
    int? partnerOrgId,
    int? officeId,
    int? destinationOfficeId,
    int? afterId,
    String? xRequestId,
    Map<String, dynamic>? extras =
        LogisticsClient.listLogisticsCandidatesOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{
      r'kind': kind,
      r'limit': limit,
      r'partnerOrgId': partnerOrgId,
      r'officeId': officeId,
      r'destinationOfficeId': destinationOfficeId,
      r'afterId': afterId,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Accept-Language': acceptLanguage,
      r'X-Request-Id': xRequestId,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final newOptions = newRequestOptions(options);
    newOptions.extra.addAll(_extra);
    newOptions.headers.addAll(_dio.options.headers);
    newOptions.headers.addAll(_headers);
    final _options = newOptions.copyWith(
      method: 'GET',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/logistics/candidates',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late LogisticsCandidatePage _value;
    try {
      _value = LogisticsCandidatePage.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<LogisticsWorkOrderPage>> listWorkOrders({
    required AcceptLanguage acceptLanguage,
    int? limit = 50,
    int? itemVariantId,
    VoucherType? voucherType,
    int? afterId,
    String? xRequestId,
    Map<String, dynamic>? extras = LogisticsClient.listWorkOrdersOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{
      r'limit': limit,
      r'itemVariantId': itemVariantId,
      r'voucherType': voucherType,
      r'afterId': afterId,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Accept-Language': acceptLanguage,
      r'X-Request-Id': xRequestId,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final newOptions = newRequestOptions(options);
    newOptions.extra.addAll(_extra);
    newOptions.headers.addAll(_dio.options.headers);
    newOptions.headers.addAll(_headers);
    final _options = newOptions.copyWith(
      method: 'GET',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/logistics/work-orders',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late LogisticsWorkOrderPage _value;
    try {
      _value = LogisticsWorkOrderPage.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<LogisticsWorkOrder>> createWorkOrder({
    required AcceptLanguage acceptLanguage,
    required String idempotencyKey,
    required CreateWorkOrderRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras = LogisticsClient.createWorkOrderOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Accept-Language': acceptLanguage,
      r'Idempotency-Key': idempotencyKey,
      r'X-Request-Id': xRequestId,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final newOptions = newRequestOptions(options);
    newOptions.extra.addAll(_extra);
    newOptions.headers.addAll(_dio.options.headers);
    newOptions.headers.addAll(_headers);
    final _options = newOptions.copyWith(
      method: 'POST',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/logistics/work-orders',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late LogisticsWorkOrder _value;
    try {
      _value = LogisticsWorkOrder.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<LogisticsWorkOrder>> getWorkOrder({
    required int workOrderId,
    required AcceptLanguage acceptLanguage,
    String? xRequestId,
    Map<String, dynamic>? extras = LogisticsClient.getWorkOrderOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Accept-Language': acceptLanguage,
      r'X-Request-Id': xRequestId,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final newOptions = newRequestOptions(options);
    newOptions.extra.addAll(_extra);
    newOptions.headers.addAll(_dio.options.headers);
    newOptions.headers.addAll(_headers);
    final _options = newOptions.copyWith(
      method: 'GET',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/logistics/work-orders/${workOrderId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late LogisticsWorkOrder _value;
    try {
      _value = LogisticsWorkOrder.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<LogisticsWorkResult>> recordWorkResult({
    required int workOrderId,
    required AcceptLanguage acceptLanguage,
    required String idempotencyKey,
    required RecordWorkResultRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras =
        LogisticsClient.recordWorkResultOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Accept-Language': acceptLanguage,
      r'Idempotency-Key': idempotencyKey,
      r'X-Request-Id': xRequestId,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final newOptions = newRequestOptions(options);
    newOptions.extra.addAll(_extra);
    newOptions.headers.addAll(_dio.options.headers);
    newOptions.headers.addAll(_headers);
    final _options = newOptions.copyWith(
      method: 'POST',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/logistics/work-orders/${workOrderId}/results',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late LogisticsWorkResult _value;
    try {
      _value = LogisticsWorkResult.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<StockBalancePage>> listStockBalances({
    required int ownerOrgId,
    required AcceptLanguage acceptLanguage,
    int? limit = 50,
    int? itemVariantId,
    int? locationId,
    int? afterId,
    String? xRequestId,
    Map<String, dynamic>? extras =
        LogisticsClient.listStockBalancesOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{
      r'ownerOrgId': ownerOrgId,
      r'limit': limit,
      r'itemVariantId': itemVariantId,
      r'locationId': locationId,
      r'afterId': afterId,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Accept-Language': acceptLanguage,
      r'X-Request-Id': xRequestId,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final newOptions = newRequestOptions(options);
    newOptions.extra.addAll(_extra);
    newOptions.headers.addAll(_dio.options.headers);
    newOptions.headers.addAll(_headers);
    final _options = newOptions.copyWith(
      method: 'GET',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/stocks',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late StockBalancePage _value;
    try {
      _value = StockBalancePage.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<StockReservationPage>> listStockReservations({
    required AcceptLanguage acceptLanguage,
    int? limit = 50,
    int? stockBalanceId,
    int? afterId,
    String? xRequestId,
    Map<String, dynamic>? extras =
        LogisticsClient.listStockReservationsOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{
      r'limit': limit,
      r'stockBalanceId': stockBalanceId,
      r'afterId': afterId,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Accept-Language': acceptLanguage,
      r'X-Request-Id': xRequestId,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final newOptions = newRequestOptions(options);
    newOptions.extra.addAll(_extra);
    newOptions.headers.addAll(_dio.options.headers);
    newOptions.headers.addAll(_headers);
    final _options = newOptions.copyWith(
      method: 'GET',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/stock-reservations',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late StockReservationPage _value;
    try {
      _value = StockReservationPage.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<StockReservation>> createStockReservation({
    required AcceptLanguage acceptLanguage,
    required String idempotencyKey,
    required CreateStockReservationRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras =
        LogisticsClient.createStockReservationOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Accept-Language': acceptLanguage,
      r'Idempotency-Key': idempotencyKey,
      r'X-Request-Id': xRequestId,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final newOptions = newRequestOptions(options);
    newOptions.extra.addAll(_extra);
    newOptions.headers.addAll(_dio.options.headers);
    newOptions.headers.addAll(_headers);
    final _options = newOptions.copyWith(
      method: 'POST',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/stock-reservations',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late StockReservation _value;
    try {
      _value = StockReservation.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<StockReservation>> updateStockReservation({
    required int reservationId,
    required AcceptLanguage acceptLanguage,
    required String idempotencyKey,
    required UpdateStockReservationRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras =
        LogisticsClient.updateStockReservationOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Accept-Language': acceptLanguage,
      r'Idempotency-Key': idempotencyKey,
      r'X-Request-Id': xRequestId,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final newOptions = newRequestOptions(options);
    newOptions.extra.addAll(_extra);
    newOptions.headers.addAll(_dio.options.headers);
    newOptions.headers.addAll(_headers);
    final _options = newOptions.copyWith(
      method: 'PUT',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/stock-reservations/${reservationId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late StockReservation _value;
    try {
      _value = StockReservation.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<StockReservation>> releaseStockReservation({
    required int expectedVersion,
    required int reservationId,
    required AcceptLanguage acceptLanguage,
    required String idempotencyKey,
    String? xRequestId,
    Map<String, dynamic>? extras =
        LogisticsClient.releaseStockReservationOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{
      r'expectedVersion': expectedVersion,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Accept-Language': acceptLanguage,
      r'Idempotency-Key': idempotencyKey,
      r'X-Request-Id': xRequestId,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final newOptions = newRequestOptions(options);
    newOptions.extra.addAll(_extra);
    newOptions.headers.addAll(_dio.options.headers);
    newOptions.headers.addAll(_headers);
    final _options = newOptions.copyWith(
      method: 'DELETE',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/stock-reservations/${reservationId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late StockReservation _value;
    try {
      _value = StockReservation.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<InventoryCountPage>> listInventoryCounts({
    required AcceptLanguage acceptLanguage,
    int? limit = 50,
    int? stockBalanceId,
    int? afterId,
    String? xRequestId,
    Map<String, dynamic>? extras =
        LogisticsClient.listInventoryCountsOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{
      r'limit': limit,
      r'stockBalanceId': stockBalanceId,
      r'afterId': afterId,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Accept-Language': acceptLanguage,
      r'X-Request-Id': xRequestId,
    };
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final newOptions = newRequestOptions(options);
    newOptions.extra.addAll(_extra);
    newOptions.headers.addAll(_dio.options.headers);
    newOptions.headers.addAll(_headers);
    final _options = newOptions.copyWith(
      method: 'GET',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/inventory-counts',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late InventoryCountPage _value;
    try {
      _value = InventoryCountPage.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<InventoryCount>> createInventoryCount({
    required AcceptLanguage acceptLanguage,
    required String idempotencyKey,
    required CreateInventoryCountRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras =
        LogisticsClient.createInventoryCountOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Accept-Language': acceptLanguage,
      r'Idempotency-Key': idempotencyKey,
      r'X-Request-Id': xRequestId,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final newOptions = newRequestOptions(options);
    newOptions.extra.addAll(_extra);
    newOptions.headers.addAll(_dio.options.headers);
    newOptions.headers.addAll(_headers);
    final _options = newOptions.copyWith(
      method: 'POST',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/inventory-counts',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late InventoryCount _value;
    try {
      _value = InventoryCount.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<InventoryCount>> recordInventoryCount({
    required int inventoryCountId,
    required AcceptLanguage acceptLanguage,
    required String idempotencyKey,
    required RecordInventoryCountRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras =
        LogisticsClient.recordInventoryCountOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Accept-Language': acceptLanguage,
      r'Idempotency-Key': idempotencyKey,
      r'X-Request-Id': xRequestId,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final newOptions = newRequestOptions(options);
    newOptions.extra.addAll(_extra);
    newOptions.headers.addAll(_dio.options.headers);
    newOptions.headers.addAll(_headers);
    final _options = newOptions.copyWith(
      method: 'PUT',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/inventory-counts/${inventoryCountId}/count',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late InventoryCount _value;
    try {
      _value = InventoryCount.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<InventoryCount>> approveInventoryCount({
    required int inventoryCountId,
    required AcceptLanguage acceptLanguage,
    required String idempotencyKey,
    required ApproveInventoryCountRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras =
        LogisticsClient.approveInventoryCountOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{
      r'Accept-Language': acceptLanguage,
      r'Idempotency-Key': idempotencyKey,
      r'X-Request-Id': xRequestId,
    };
    _headers.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final newOptions = newRequestOptions(options);
    newOptions.extra.addAll(_extra);
    newOptions.headers.addAll(_dio.options.headers);
    newOptions.headers.addAll(_headers);
    final _options = newOptions.copyWith(
      method: 'POST',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/inventory-counts/${inventoryCountId}/approve',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late InventoryCount _value;
    try {
      _value = InventoryCount.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  RequestOptions newRequestOptions(Object? options) {
    if (options is RequestOptions) {
      return options;
    }
    if (options is Options) {
      return RequestOptions(
        method: options.method,
        sendTimeout: options.sendTimeout,
        receiveTimeout: options.receiveTimeout,
        extra: options.extra,
        headers: options.headers,
        responseType: options.responseType,
        contentType: options.contentType?.toString(),
        validateStatus: options.validateStatus,
        receiveDataWhenStatusError: options.receiveDataWhenStatusError,
        followRedirects: options.followRedirects,
        maxRedirects: options.maxRedirects,
        requestEncoder: options.requestEncoder,
        responseDecoder: options.responseDecoder,
        path: '',
      );
    }
    return RequestOptions(path: '');
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(String dioBaseUrl, String? baseUrl) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}

// dart format on
