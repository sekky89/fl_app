import 'package:api_client/api_client.dart';
import 'package:dio/dio.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_repository.dart';
import 'package:fl_app/infrastructure/api/api_runtime.dart';

/// Inventory read adapter backed by the generated OpenAPI client.
final class ApiInventoryRepository implements InventoryRepository {
  /// Composes paginated inventory reads with validated transport headers.
  factory ApiInventoryRepository({
    required WorkflowsClient api,
    required String workflowId,
    required String acceptLanguage,
    Duration timeout = const Duration(seconds: 15),
    int pageSize = 100,
    Map<String, dynamic> additionalHeaders = const {},
  }) => ApiInventoryRepository._(
    api,
    workflowId: workflowId,
    acceptLanguage: acceptLanguage,
    timeout: timeout,
    requestExecutor: ApiRequestExecutor(timeout: timeout),
    pageSize: pageSize,
    additionalHeaders: ApiAdditionalHeaders(additionalHeaders, reservedNames: const {'accept-language'}).values,
  );

  const ApiInventoryRepository._(
    this._api, {
    required this.workflowId,
    required this.acceptLanguage,
    required this.timeout,
    required this._requestExecutor,
    required this.pageSize,
    required this.additionalHeaders,
  });

  final WorkflowsClient _api;
  final ApiRequestExecutor _requestExecutor;

  /// Workflow whose inventory items are read by this adapter.
  final String workflowId;

  /// Language requested for server-provided display text.
  final String acceptLanguage;

  /// Deadline enforced for a request before a timeout failure is returned.
  final Duration timeout;

  /// Maximum number of items requested in each paginated read.
  final int pageSize;

  /// Validated extra headers included in each request.
  final Map<String, dynamic> additionalHeaders;

  @override
  Future<List<InventoryShelf>> loadShelves({InventoryRequestCancellation? cancellation}) async {
    final result = <InventoryShelf>[];
    final seenCursors = <String>{};
    String? cursor;
    do {
      final response = await _execute(
        (cancelToken) => _api.listStep1Items(
          workflowId: workflowId,
          acceptLanguage: AcceptLanguage.fromJson(acceptLanguage),
          cursor: cursor,
          pageSize: pageSize,
          options: RequestOptions(cancelToken: cancelToken, headers: additionalHeaders),
        ),
        cancellation,
      );
      final page = response.data;
      result.addAll(
        page.items.map(
          (item) => InventoryShelf(
            id: item.itemId,
            version: item.version,
            name: item.title,
            locationCount: _intDisplayValue(item.displayValues, const ['location_count', 'locationCount']) ?? 0,
          ),
        ),
      );
      cursor = _nextCursor(page.hasMore, page.nextCursor, seenCursors);
    } while (cursor != null);
    return List.unmodifiable(result);
  }

  @override
  Future<List<InventoryProduct>> loadProducts(String shelfId, {InventoryRequestCancellation? cancellation}) async {
    final result = <InventoryProduct>[];
    final seenCursors = <String>{};
    String? cursor;
    do {
      final response = await _execute(
        (cancelToken) => _api.listStep2Items(
          workflowId: workflowId,
          acceptLanguage: AcceptLanguage.fromJson(acceptLanguage),
          step1ItemId: shelfId,
          cursor: cursor,
          pageSize: pageSize,
          options: RequestOptions(cancelToken: cancelToken, headers: additionalHeaders),
        ),
        cancellation,
      );
      final page = response.data;
      result.addAll(
        page.items.map(
          (item) => InventoryProduct(
            id: item.itemId,
            version: item.version,
            code: _displayValue(item.displayValues, const ['jan_code', 'code']) ?? item.itemId,
            name: item.title,
            expectedQuantity:
                _intDisplayValue(item.displayValues, const ['expected_quantity', 'expectedQuantity']) ?? 0,
            unit: _displayValue(item.displayValues, const ['unit']) ?? '',
          ),
        ),
      );
      cursor = _nextCursor(page.hasMore, page.nextCursor, seenCursors);
    } while (cursor != null);
    return List.unmodifiable(result);
  }

  Future<T> _execute<T>(ApiRequest<T> request, InventoryRequestCancellation? cancellation) async {
    try {
      return await _requestExecutor.execute(
        request,
        cancellation: cancellation == null
            ? null
            : ApiRequestCancellation(
                isCancelled: () => cancellation.isCancelled,
                addListener: cancellation.addListener,
              ),
      );
    } on ApiTransportException catch (error) {
      throw _normalizeTransportException(error);
    } on Object {
      throw const InventoryRepositoryException(InventoryRepositoryFailureKind.unknown);
    }
  }
}

String? _nextCursor(bool hasMore, String? nextCursor, Set<String> seenCursors) {
  if (!hasMore) return null;
  if (nextCursor == null || nextCursor.isEmpty || !seenCursors.add(nextCursor)) {
    throw const InventoryRepositoryException(InventoryRepositoryFailureKind.invalidResponse);
  }
  return nextCursor;
}

String? _displayValue(Iterable<DisplayValue> values, List<String> fieldIds) {
  for (final value in values) {
    if (fieldIds.contains(value.fieldId)) return value.value;
  }
  return null;
}

int? _intDisplayValue(Iterable<DisplayValue> values, List<String> fieldIds) {
  final value = _displayValue(values, fieldIds);
  return value == null ? null : int.tryParse(value);
}

InventoryRepositoryException _normalizeTransportException(ApiTransportException error) {
  final statusCode = error.statusCode;
  final kind = switch (error.kind) {
    ApiTransportFailureKind.cancelled => InventoryRepositoryFailureKind.cancelled,
    ApiTransportFailureKind.timeout => InventoryRepositoryFailureKind.timeout,
    ApiTransportFailureKind.connection ||
    ApiTransportFailureKind.badCertificate => InventoryRepositoryFailureKind.network,
    ApiTransportFailureKind.httpResponse => switch (statusCode) {
      400 || 422 => InventoryRepositoryFailureKind.validation,
      401 => InventoryRepositoryFailureKind.unauthenticated,
      403 => InventoryRepositoryFailureKind.forbidden,
      404 => InventoryRepositoryFailureKind.notFound,
      409 => InventoryRepositoryFailureKind.conflict,
      429 => InventoryRepositoryFailureKind.rateLimited,
      500 || 502 || 503 || 504 => InventoryRepositoryFailureKind.serviceUnavailable,
      null => InventoryRepositoryFailureKind.invalidResponse,
      final int code when code >= 200 && code < 300 => InventoryRepositoryFailureKind.invalidResponse,
      _ => InventoryRepositoryFailureKind.unknown,
    },
    ApiTransportFailureKind.unknown => InventoryRepositoryFailureKind.unknown,
  };
  return InventoryRepositoryException(kind, statusCode: statusCode);
}
