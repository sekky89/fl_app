// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'masters_client.dart';

// dart format off

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: type=lint
// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations,unused_element_parameter,avoid_unused_constructor_parameters,unreachable_from_main,avoid_redundant_argument_values

class _MastersClient implements MastersClient {
  _MastersClient(this._dio, {this.baseUrl, this.errorLogger});

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<HttpResponse<PartyPage>> listParties({
    required AcceptLanguage acceptLanguage,
    int? pageSize = 50,
    String? xRequestId,
    String? cursor,
    Map<String, dynamic>? extras = MastersClient.listPartiesOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{
      r'pageSize': pageSize,
      r'cursor': cursor,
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
      path: '/v1/parties',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late PartyPage _value;
    try {
      _value = PartyPage.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<Party>> createParty({
    required AcceptLanguage acceptLanguage,
    required String idempotencyKey,
    required CreatePartyRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.createPartyOpenapiExtras,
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
      path: '/v1/parties',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late Party _value;
    try {
      _value = Party.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<Party>> getParty({
    required AcceptLanguage acceptLanguage,
    required String partyId,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.getPartyOpenapiExtras,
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
      path: '/v1/parties/${partyId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late Party _value;
    try {
      _value = Party.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<Party>> updateParty({
    required AcceptLanguage acceptLanguage,
    required String partyId,
    required String idempotencyKey,
    required UpdatePartyRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.updatePartyOpenapiExtras,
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
      method: 'PATCH',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/parties/${partyId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late Party _value;
    try {
      _value = Party.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<SitePage>> listSites({
    required AcceptLanguage acceptLanguage,
    int? pageSize = 50,
    String? xRequestId,
    String? cursor,
    Map<String, dynamic>? extras = MastersClient.listSitesOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{
      r'pageSize': pageSize,
      r'cursor': cursor,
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
      path: '/v1/sites',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late SitePage _value;
    try {
      _value = SitePage.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<Site>> createSite({
    required AcceptLanguage acceptLanguage,
    required String idempotencyKey,
    required CreateSiteRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.createSiteOpenapiExtras,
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
      path: '/v1/sites',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late Site _value;
    try {
      _value = Site.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<Site>> getSite({
    required AcceptLanguage acceptLanguage,
    required String siteId,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.getSiteOpenapiExtras,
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
      path: '/v1/sites/${siteId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late Site _value;
    try {
      _value = Site.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<Site>> updateSite({
    required AcceptLanguage acceptLanguage,
    required String siteId,
    required String idempotencyKey,
    required UpdateSiteRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.updateSiteOpenapiExtras,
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
      method: 'PATCH',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/sites/${siteId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late Site _value;
    try {
      _value = Site.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<ProductFamilyPage>> listProductFamilies({
    required AcceptLanguage acceptLanguage,
    int? pageSize = 50,
    String? xRequestId,
    String? cursor,
    Map<String, dynamic>? extras =
        MastersClient.listProductFamiliesOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{
      r'pageSize': pageSize,
      r'cursor': cursor,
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
      path: '/v1/product-families',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late ProductFamilyPage _value;
    try {
      _value = ProductFamilyPage.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<ProductFamily>> createProductFamily({
    required AcceptLanguage acceptLanguage,
    required String idempotencyKey,
    required CreateProductFamilyRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras =
        MastersClient.createProductFamilyOpenapiExtras,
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
      path: '/v1/product-families',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late ProductFamily _value;
    try {
      _value = ProductFamily.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<ProductFamily>> getProductFamily({
    required AcceptLanguage acceptLanguage,
    required String productFamilyId,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.getProductFamilyOpenapiExtras,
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
      path: '/v1/product-families/${productFamilyId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late ProductFamily _value;
    try {
      _value = ProductFamily.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<ProductFamily>> updateProductFamily({
    required AcceptLanguage acceptLanguage,
    required String productFamilyId,
    required String idempotencyKey,
    required UpdateProductFamilyRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras =
        MastersClient.updateProductFamilyOpenapiExtras,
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
      method: 'PATCH',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/product-families/${productFamilyId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late ProductFamily _value;
    try {
      _value = ProductFamily.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<ProductPage>> listProducts({
    required AcceptLanguage acceptLanguage,
    int? pageSize = 50,
    String? xRequestId,
    String? cursor,
    Map<String, dynamic>? extras = MastersClient.listProductsOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{
      r'pageSize': pageSize,
      r'cursor': cursor,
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
      path: '/v1/products',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late ProductPage _value;
    try {
      _value = ProductPage.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<Product>> createProduct({
    required AcceptLanguage acceptLanguage,
    required String idempotencyKey,
    required CreateProductRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.createProductOpenapiExtras,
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
      path: '/v1/products',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late Product _value;
    try {
      _value = Product.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<Product>> getProduct({
    required AcceptLanguage acceptLanguage,
    required String productId,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.getProductOpenapiExtras,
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
      path: '/v1/products/${productId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late Product _value;
    try {
      _value = Product.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<Product>> updateProduct({
    required AcceptLanguage acceptLanguage,
    required String productId,
    required String idempotencyKey,
    required UpdateProductRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.updateProductOpenapiExtras,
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
      method: 'PATCH',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/products/${productId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late Product _value;
    try {
      _value = Product.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<PackageContentPage>> listPackageContents({
    required AcceptLanguage acceptLanguage,
    int? pageSize = 50,
    String? xRequestId,
    String? cursor,
    Map<String, dynamic>? extras =
        MastersClient.listPackageContentsOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{
      r'pageSize': pageSize,
      r'cursor': cursor,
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
      path: '/v1/package-contents',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late PackageContentPage _value;
    try {
      _value = PackageContentPage.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<PackageContent>> createPackageContent({
    required AcceptLanguage acceptLanguage,
    required String idempotencyKey,
    required CreatePackageContentRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras =
        MastersClient.createPackageContentOpenapiExtras,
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
      path: '/v1/package-contents',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late PackageContent _value;
    try {
      _value = PackageContent.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<WarehousePage>> listWarehouses({
    required AcceptLanguage acceptLanguage,
    int? pageSize = 50,
    String? xRequestId,
    String? cursor,
    Map<String, dynamic>? extras = MastersClient.listWarehousesOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{
      r'pageSize': pageSize,
      r'cursor': cursor,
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
      path: '/v1/warehouses',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late WarehousePage _value;
    try {
      _value = WarehousePage.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<Warehouse>> createWarehouse({
    required AcceptLanguage acceptLanguage,
    required String idempotencyKey,
    required CreateWarehouseRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.createWarehouseOpenapiExtras,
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
      path: '/v1/warehouses',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late Warehouse _value;
    try {
      _value = Warehouse.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<Warehouse>> getWarehouse({
    required AcceptLanguage acceptLanguage,
    required String warehouseId,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.getWarehouseOpenapiExtras,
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
      path: '/v1/warehouses/${warehouseId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late Warehouse _value;
    try {
      _value = Warehouse.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<Warehouse>> updateWarehouse({
    required AcceptLanguage acceptLanguage,
    required String warehouseId,
    required String idempotencyKey,
    required UpdateWarehouseRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.updateWarehouseOpenapiExtras,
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
      method: 'PATCH',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/warehouses/${warehouseId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late Warehouse _value;
    try {
      _value = Warehouse.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<LocationPage>> listLocations({
    required AcceptLanguage acceptLanguage,
    int? pageSize = 50,
    String? xRequestId,
    String? cursor,
    Map<String, dynamic>? extras = MastersClient.listLocationsOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{
      r'pageSize': pageSize,
      r'cursor': cursor,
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
      path: '/v1/locations',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late LocationPage _value;
    try {
      _value = LocationPage.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<Location>> createLocation({
    required AcceptLanguage acceptLanguage,
    required String idempotencyKey,
    required CreateLocationRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.createLocationOpenapiExtras,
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
      path: '/v1/locations',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late Location _value;
    try {
      _value = Location.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<Location>> getLocation({
    required AcceptLanguage acceptLanguage,
    required String locationId,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.getLocationOpenapiExtras,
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
      path: '/v1/locations/${locationId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late Location _value;
    try {
      _value = Location.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<Location>> updateLocation({
    required AcceptLanguage acceptLanguage,
    required String locationId,
    required String idempotencyKey,
    required UpdateLocationRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.updateLocationOpenapiExtras,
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
      method: 'PATCH',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/locations/${locationId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late Location _value;
    try {
      _value = Location.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<LotPage>> listLots({
    required AcceptLanguage acceptLanguage,
    int? pageSize = 50,
    String? xRequestId,
    String? cursor,
    Map<String, dynamic>? extras = MastersClient.listLotsOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{
      r'pageSize': pageSize,
      r'cursor': cursor,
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
      path: '/v1/lots',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late LotPage _value;
    try {
      _value = LotPage.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<Lot>> createLot({
    required AcceptLanguage acceptLanguage,
    required String idempotencyKey,
    required CreateLotRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.createLotOpenapiExtras,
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
      path: '/v1/lots',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late Lot _value;
    try {
      _value = Lot.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<Lot>> getLot({
    required AcceptLanguage acceptLanguage,
    required String lotId,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.getLotOpenapiExtras,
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
      path: '/v1/lots/${lotId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late Lot _value;
    try {
      _value = Lot.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<Lot>> updateLot({
    required AcceptLanguage acceptLanguage,
    required String lotId,
    required String idempotencyKey,
    required UpdateLotRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras = MastersClient.updateLotOpenapiExtras,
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
      method: 'PATCH',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/lots/${lotId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late Lot _value;
    try {
      _value = Lot.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<ProductIdentifierPage>> listProductIdentifiers({
    required AcceptLanguage acceptLanguage,
    int? pageSize = 50,
    String? xRequestId,
    String? cursor,
    String? scheme,
    String? code,
    String? scopePartyId,
    String? productId,
    Map<String, dynamic>? extras =
        MastersClient.listProductIdentifiersOpenapiExtras,
    RequestOptions? options,
  }) async {
    final _extra = <String, dynamic>{};
    _extra.addAll(extras ?? <String, dynamic>{});
    final queryParameters = <String, dynamic>{
      r'pageSize': pageSize,
      r'cursor': cursor,
      r'scheme': scheme,
      r'code': code,
      r'scopePartyId': scopePartyId,
      r'productId': productId,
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
      path: '/v1/product-identifiers',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late ProductIdentifierPage _value;
    try {
      _value = ProductIdentifierPage.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<ProductIdentifier>> createProductIdentifier({
    required AcceptLanguage acceptLanguage,
    required String idempotencyKey,
    required CreateProductIdentifierRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras =
        MastersClient.createProductIdentifierOpenapiExtras,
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
      path: '/v1/product-identifiers',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late ProductIdentifier _value;
    try {
      _value = ProductIdentifier.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<ProductIdentifier>> getProductIdentifier({
    required AcceptLanguage acceptLanguage,
    required String productIdentifierId,
    String? xRequestId,
    Map<String, dynamic>? extras =
        MastersClient.getProductIdentifierOpenapiExtras,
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
      path: '/v1/product-identifiers/${productIdentifierId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late ProductIdentifier _value;
    try {
      _value = ProductIdentifier.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    final httpResponse = HttpResponse(_value, _result);
    return httpResponse;
  }

  @override
  Future<HttpResponse<ProductIdentifier>> updateProductIdentifier({
    required AcceptLanguage acceptLanguage,
    required String productIdentifierId,
    required String idempotencyKey,
    required UpdateProductIdentifierRequest body,
    String? xRequestId,
    Map<String, dynamic>? extras =
        MastersClient.updateProductIdentifierOpenapiExtras,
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
      method: 'PATCH',
      baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl),
      queryParameters: queryParameters,
      path: '/v1/product-identifiers/${productIdentifierId}',
    )..data = _data;
    final _result = await _dio.fetch<Map<String, Object?>>(_options);
    late ProductIdentifier _value;
    try {
      _value = ProductIdentifier.fromJson(_result.data!);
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
