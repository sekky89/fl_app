import 'dart:async';

import 'package:api_client/api_client.dart';
import 'package:dio/dio.dart';
import 'package:fl_app/domain/inventory/inventory_repository.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';

/// Inventory read adapter backed by the generated OpenAPI client.
final class ApiInventoryRepository implements InventoryRepository {
  factory ApiInventoryRepository({
    required WorkflowsApi api,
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
    pageSize: pageSize,
    additionalHeaders: Map.unmodifiable(additionalHeaders),
  );

  const ApiInventoryRepository._(
    this._api, {
    required this.workflowId,
    required this.acceptLanguage,
    required this.timeout,
    required this.pageSize,
    required this.additionalHeaders,
  });

  final WorkflowsApi _api;
  final String workflowId;
  final String acceptLanguage;
  final Duration timeout;
  final int pageSize;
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
          acceptLanguage: acceptLanguage,
          cursor: cursor,
          pageSize: pageSize,
          cancelToken: cancelToken,
          headers: additionalHeaders,
        ),
        cancellation,
      );
      final page = response.data;
      if (page == null) throw const InventoryRepositoryException(InventoryRepositoryFailureKind.invalidResponse);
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
          acceptLanguage: acceptLanguage,
          step1ItemId: shelfId,
          cursor: cursor,
          pageSize: pageSize,
          cancelToken: cancelToken,
          headers: additionalHeaders,
        ),
        cancellation,
      );
      final page = response.data;
      if (page == null) throw const InventoryRepositoryException(InventoryRepositoryFailureKind.invalidResponse);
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

  Future<Response<T>> _execute<T>(
    Future<Response<T>> Function(CancelToken cancelToken) request,
    InventoryRequestCancellation? cancellation,
  ) async {
    final cancelToken = CancelToken();
    final removeCancellationListener = cancellation?.addListener(() => cancelToken.cancel());
    try {
      if (cancellation?.isCancelled ?? false) {
        throw const InventoryRepositoryException(InventoryRepositoryFailureKind.cancelled);
      }
      return await request(cancelToken).timeout(
        timeout,
        onTimeout: () {
          cancelToken.cancel();
          throw const InventoryRepositoryException(InventoryRepositoryFailureKind.timeout);
        },
      );
    } on InventoryRepositoryException {
      rethrow;
    } on DioException catch (error) {
      throw _normalizeDioException(error);
    } catch (_) {
      throw const InventoryRepositoryException(InventoryRepositoryFailureKind.unknown);
    } finally {
      removeCancellationListener?.call();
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

InventoryRepositoryException _normalizeDioException(DioException error) {
  final statusCode = error.response?.statusCode;
  final kind = switch (error.type) {
    DioExceptionType.cancel => InventoryRepositoryFailureKind.cancelled,
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.transformTimeout => InventoryRepositoryFailureKind.timeout,
    DioExceptionType.connectionError || DioExceptionType.badCertificate => InventoryRepositoryFailureKind.network,
    _ => switch (statusCode) {
      400 || 422 => InventoryRepositoryFailureKind.validation,
      401 => InventoryRepositoryFailureKind.unauthenticated,
      403 => InventoryRepositoryFailureKind.forbidden,
      404 => InventoryRepositoryFailureKind.notFound,
      409 => InventoryRepositoryFailureKind.conflict,
      429 => InventoryRepositoryFailureKind.rateLimited,
      500 || 502 || 503 || 504 => InventoryRepositoryFailureKind.serviceUnavailable,
      null when error.response != null => InventoryRepositoryFailureKind.invalidResponse,
      int code when code >= 200 && code < 300 => InventoryRepositoryFailureKind.invalidResponse,
      _ when error.response != null => InventoryRepositoryFailureKind.unknown,
      _ => InventoryRepositoryFailureKind.unknown,
    },
  };
  return InventoryRepositoryException(kind, statusCode: statusCode);
}
