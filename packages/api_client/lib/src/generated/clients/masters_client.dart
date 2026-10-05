// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/accept_language.dart';
import '../models/create_location_request.dart';
import '../models/create_lot_request.dart';
import '../models/create_package_content_request.dart';
import '../models/create_party_request.dart';
import '../models/create_product_family_request.dart';
import '../models/create_product_identifier_request.dart';
import '../models/create_product_request.dart';
import '../models/create_site_request.dart';
import '../models/create_warehouse_request.dart';
import '../models/location.dart';
import '../models/location_page.dart';
import '../models/lot.dart';
import '../models/lot_page.dart';
import '../models/package_content.dart';
import '../models/package_content_page.dart';
import '../models/party.dart';
import '../models/party_page.dart';
import '../models/product.dart';
import '../models/product_family.dart';
import '../models/product_family_page.dart';
import '../models/product_identifier.dart';
import '../models/product_identifier_page.dart';
import '../models/product_page.dart';
import '../models/site.dart';
import '../models/site_page.dart';
import '../models/update_location_request.dart';
import '../models/update_lot_request.dart';
import '../models/update_party_request.dart';
import '../models/update_product_family_request.dart';
import '../models/update_product_identifier_request.dart';
import '../models/update_product_request.dart';
import '../models/update_site_request.dart';
import '../models/update_warehouse_request.dart';
import '../models/warehouse.dart';
import '../models/warehouse_page.dart';

part 'masters_client.g.dart';

@RestApi()
abstract class MastersClient {
  factory MastersClient(Dio dio, {String? baseUrl}) = _MastersClient;

  static const Map<String, dynamic> listPartiesOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "listParties",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> createPartyOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "createParty",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> getPartyOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "getParty",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> updatePartyOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "updateParty",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> listSitesOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "listSites",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> createSiteOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "createSite",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> getSiteOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "getSite",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> updateSiteOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "updateSite",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> listProductFamiliesOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "listProductFamilies",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> createProductFamilyOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "createProductFamily",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> getProductFamilyOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "getProductFamily",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> updateProductFamilyOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "updateProductFamily",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> listProductsOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "listProducts",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> createProductOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "createProduct",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> getProductOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "getProduct",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> updateProductOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "updateProduct",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> listPackageContentsOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "listPackageContents",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> createPackageContentOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "createPackageContent",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> listWarehousesOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "listWarehouses",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> createWarehouseOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "createWarehouse",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> getWarehouseOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "getWarehouse",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> updateWarehouseOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "updateWarehouse",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> listLocationsOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "listLocations",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> createLocationOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "createLocation",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> getLocationOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "getLocation",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> updateLocationOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "updateLocation",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> listLotsOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "listLots",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> createLotOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "createLot",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> getLotOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "getLot",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> updateLotOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "updateLot",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> listProductIdentifiersOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "listProductIdentifiers",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> createProductIdentifierOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "createProductIdentifier",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> getProductIdentifierOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "getProductIdentifier",
      'externalDocsUrl': null,
    },
  };
  static const Map<String, dynamic> updateProductIdentifierOpenapiExtras =
      <String, dynamic>{
    'openapi': <String, dynamic>{
      'tags': <String>["Masters"],
      'operationId': "updateProductIdentifier",
      'externalDocsUrl': null,
    },
  };

  /// List active and inactive parties.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/parties')
  Future<HttpResponse<PartyPage>> listParties({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Query('pageSize') int? pageSize = 50,
    @Header('X-Request-Id') String? xRequestId,
    @Query('cursor') String? cursor,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.listPartiesOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Create a Party master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than 24 hours old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @POST('/v1/parties')
  Future<HttpResponse<Party>> createParty({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required CreatePartyRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.createPartyOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Get a Party master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/parties/{partyId}')
  Future<HttpResponse<Party>> getParty({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Path('partyId') required String partyId,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.getPartyOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Update a Party master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than 24 hours old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @PATCH('/v1/parties/{partyId}')
  Future<HttpResponse<Party>> updateParty({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Path('partyId') required String partyId,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required UpdatePartyRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.updatePartyOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// List active and inactive sites.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/sites')
  Future<HttpResponse<SitePage>> listSites({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Query('pageSize') int? pageSize = 50,
    @Header('X-Request-Id') String? xRequestId,
    @Query('cursor') String? cursor,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.listSitesOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Create a Site master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than 24 hours old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @POST('/v1/sites')
  Future<HttpResponse<Site>> createSite({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required CreateSiteRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.createSiteOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Get a Site master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/sites/{siteId}')
  Future<HttpResponse<Site>> getSite({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Path('siteId') required String siteId,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.getSiteOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Update a Site master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than 24 hours old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @PATCH('/v1/sites/{siteId}')
  Future<HttpResponse<Site>> updateSite({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Path('siteId') required String siteId,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required UpdateSiteRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.updateSiteOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// List active and inactive product-families.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/product-families')
  Future<HttpResponse<ProductFamilyPage>> listProductFamilies({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Query('pageSize') int? pageSize = 50,
    @Header('X-Request-Id') String? xRequestId,
    @Query('cursor') String? cursor,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.listProductFamiliesOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Create a ProductFamily master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than 24 hours old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @POST('/v1/product-families')
  Future<HttpResponse<ProductFamily>> createProductFamily({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required CreateProductFamilyRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.createProductFamilyOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Get a ProductFamily master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/product-families/{productFamilyId}')
  Future<HttpResponse<ProductFamily>> getProductFamily({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Path('productFamilyId') required String productFamilyId,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.getProductFamilyOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Update a ProductFamily master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than 24 hours old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @PATCH('/v1/product-families/{productFamilyId}')
  Future<HttpResponse<ProductFamily>> updateProductFamily({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Path('productFamilyId') required String productFamilyId,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required UpdateProductFamilyRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.updateProductFamilyOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// List active and inactive products.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/products')
  Future<HttpResponse<ProductPage>> listProducts({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Query('pageSize') int? pageSize = 50,
    @Header('X-Request-Id') String? xRequestId,
    @Query('cursor') String? cursor,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.listProductsOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Create a Product master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than 24 hours old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @POST('/v1/products')
  Future<HttpResponse<Product>> createProduct({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required CreateProductRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.createProductOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Get a Product master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/products/{productId}')
  Future<HttpResponse<Product>> getProduct({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Path('productId') required String productId,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.getProductOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Update a Product master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than 24 hours old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @PATCH('/v1/products/{productId}')
  Future<HttpResponse<Product>> updateProduct({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Path('productId') required String productId,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required UpdateProductRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.updateProductOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// List active and inactive package-contents.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/package-contents')
  Future<HttpResponse<PackageContentPage>> listPackageContents({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Query('pageSize') int? pageSize = 50,
    @Header('X-Request-Id') String? xRequestId,
    @Query('cursor') String? cursor,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.listPackageContentsOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Create a PackageContent master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than 24 hours old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @POST('/v1/package-contents')
  Future<HttpResponse<PackageContent>> createPackageContent({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required CreatePackageContentRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.createPackageContentOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// List active and inactive warehouses.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/warehouses')
  Future<HttpResponse<WarehousePage>> listWarehouses({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Query('pageSize') int? pageSize = 50,
    @Header('X-Request-Id') String? xRequestId,
    @Query('cursor') String? cursor,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.listWarehousesOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Create a Warehouse master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than 24 hours old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @POST('/v1/warehouses')
  Future<HttpResponse<Warehouse>> createWarehouse({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required CreateWarehouseRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.createWarehouseOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Get a Warehouse master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/warehouses/{warehouseId}')
  Future<HttpResponse<Warehouse>> getWarehouse({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Path('warehouseId') required String warehouseId,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.getWarehouseOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Update a Warehouse master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than 24 hours old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @PATCH('/v1/warehouses/{warehouseId}')
  Future<HttpResponse<Warehouse>> updateWarehouse({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Path('warehouseId') required String warehouseId,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required UpdateWarehouseRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.updateWarehouseOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// List active and inactive locations.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/locations')
  Future<HttpResponse<LocationPage>> listLocations({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Query('pageSize') int? pageSize = 50,
    @Header('X-Request-Id') String? xRequestId,
    @Query('cursor') String? cursor,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.listLocationsOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Create a Location master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than 24 hours old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @POST('/v1/locations')
  Future<HttpResponse<Location>> createLocation({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required CreateLocationRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.createLocationOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Get a Location master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/locations/{locationId}')
  Future<HttpResponse<Location>> getLocation({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Path('locationId') required String locationId,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.getLocationOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Update a Location master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than 24 hours old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @PATCH('/v1/locations/{locationId}')
  Future<HttpResponse<Location>> updateLocation({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Path('locationId') required String locationId,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required UpdateLocationRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.updateLocationOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// List active and inactive lots.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/lots')
  Future<HttpResponse<LotPage>> listLots({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Query('pageSize') int? pageSize = 50,
    @Header('X-Request-Id') String? xRequestId,
    @Query('cursor') String? cursor,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.listLotsOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Create a Lot master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than 24 hours old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @POST('/v1/lots')
  Future<HttpResponse<Lot>> createLot({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required CreateLotRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.createLotOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Get a Lot master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/lots/{lotId}')
  Future<HttpResponse<Lot>> getLot({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Path('lotId') required String lotId,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.getLotOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Update a Lot master record.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than 24 hours old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @PATCH('/v1/lots/{lotId}')
  Future<HttpResponse<Lot>> updateLot({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Path('lotId') required String lotId,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required UpdateLotRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.updateLotOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// List product identifiers for scanning and external-code lookup.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/product-identifiers')
  Future<HttpResponse<ProductIdentifierPage>> listProductIdentifiers({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Query('pageSize') int? pageSize = 50,
    @Header('X-Request-Id') String? xRequestId,
    @Query('cursor') String? cursor,
    @Query('scheme') String? scheme,
    @Query('code') String? code,
    @Query('scopePartyId') String? scopePartyId,
    @Query('productId') String? productId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.listProductIdentifiersOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Register a product identifier.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than 24 hours old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @POST('/v1/product-identifiers')
  Future<HttpResponse<ProductIdentifier>> createProductIdentifier({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required CreateProductIdentifierRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.createProductIdentifierOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Get a product identifier.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  @GET('/v1/product-identifiers/{productIdentifierId}')
  Future<HttpResponse<ProductIdentifier>> getProductIdentifier({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Path('productIdentifierId') required String productIdentifierId,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.getProductIdentifierOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });

  /// Update a product identifier mapping.
  ///
  /// [acceptLanguage] - Resolved application locale; initially ja or en.
  ///
  /// [xRequestId] - Non-sensitive correlation identifier generated by the client.
  ///
  /// [idempotencyKey] - Canonical lowercase UUIDv7 reused for every retry of the same operation.
  /// Its timestamp may be at most five minutes ahead of server time and must.
  /// be less than 24 hours old. Expired keys are rejected even after the.
  /// stored result is deleted. When the request body has clientOperationId,.
  /// this header must equal that value.
  @PATCH('/v1/product-identifiers/{productIdentifierId}')
  Future<HttpResponse<ProductIdentifier>> updateProductIdentifier({
    @Header('Accept-Language') required AcceptLanguage acceptLanguage,
    @Path('productIdentifierId') required String productIdentifierId,
    @Header('Idempotency-Key') required String idempotencyKey,
    @Body() required UpdateProductIdentifierRequest body,
    @Header('X-Request-Id') String? xRequestId,
    @Extras() Map<String, dynamic>? extras =
        MastersClient.updateProductIdentifierOpenapiExtras,
    @DioOptions() RequestOptions? options,
  });
}
