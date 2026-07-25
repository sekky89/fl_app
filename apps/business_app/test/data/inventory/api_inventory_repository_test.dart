import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:api_client/api_client.dart';
import 'package:dio/dio.dart';
import 'package:fl_app/data/inventory/api_inventory_repository.dart';
import 'package:fl_app/domain/inventory/inventory_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ApiInventoryRepository', () {
    test('maps paged Step 1 and Step 2 API models without losing versions', () async {
      final adapter = _ScriptedAdapter([
        _jsonResponse({
          'items': [
            {
              'itemId': 'shelf-1',
              'version': 'shelf-v7',
              'title': 'Shelf 1',
              'status': 'ready',
              'displayValues': [_displayValue('location_count', '3')],
            },
          ],
          'nextCursor': 'page-2',
          'hasMore': true,
        }),
        _jsonResponse({
          'items': [
            {
              'itemId': 'shelf-2',
              'version': 'shelf-v8',
              'title': 'Shelf 2',
              'status': 'ready',
              'displayValues': <Object?>[],
            },
          ],
          'hasMore': false,
        }),
        _jsonResponse({
          'step1Item': {'itemId': 'shelf-1', 'version': 'shelf-v7', 'title': 'Shelf 1'},
          'items': [
            {
              'itemId': 'product-1',
              'version': 'product-v11',
              'title': 'Product 1',
              'status': 'ready',
              'displayValues': [
                _displayValue('jan_code', '490000000001'),
                _displayValue('expected_quantity', '24'),
                _displayValue('unit', 'piece'),
              ],
              'availableActionIds': ['confirm'],
            },
          ],
          'hasMore': false,
        }),
      ]);
      final repository = _repository(adapter, additionalHeaders: const {'X-Mock-Size': 'large'});

      final shelves = await repository.loadShelves();
      final products = await repository.loadProducts('shelf-1');

      expect(shelves, hasLength(2));
      expect(shelves.first.id, 'shelf-1');
      expect(shelves.first.version, 'shelf-v7');
      expect(shelves.first.expectedVersion, 'shelf-v7');
      expect(shelves.first.locationCount, 3);
      expect(products.single.id, 'product-1');
      expect(products.single.version, 'product-v11');
      expect(products.single.expectedVersion, 'product-v11');
      expect(products.single.code, '490000000001');
      expect(products.single.expectedQuantity, 24);
      expect(products.single.unit, 'piece');
      expect(adapter.requests[1].queryParameters['cursor'], 'page-2');
      expect(adapter.requests[2].queryParameters['step1ItemId'], 'shelf-1');
      expect(adapter.requests.every((request) => request.headers['X-Mock-Size'] == 'large'), isTrue);
    });

    test('normalizes HTTP errors without exposing DioException', () async {
      final repository = _repository(
        _ScriptedAdapter([
          _jsonResponse({
            'code': 'service.unavailable',
            'message': {'ja': 'Unavailable', 'en': 'Unavailable'},
            'retryable': true,
          }, statusCode: 503),
        ]),
      );

      await expectLater(
        repository.loadShelves(),
        throwsA(
          isA<InventoryRepositoryException>()
              .having((error) => error.kind, 'kind', InventoryRepositoryFailureKind.serviceUnavailable)
              .having((error) => error.statusCode, 'statusCode', 503),
        ),
      );
    });

    test('normalizes caller cancellation', () async {
      final cancellation = InventoryRequestCancellation();
      final repository = _repository(_ScriptedAdapter([_waitForCancellation()]), timeout: const Duration(seconds: 1));

      final future = repository.loadShelves(cancellation: cancellation);
      cancellation.cancel();

      await expectLater(
        future,
        throwsA(
          isA<InventoryRepositoryException>().having(
            (error) => error.kind,
            'kind',
            InventoryRepositoryFailureKind.cancelled,
          ),
        ),
      );
    });

    test('normalizes adapter-level timeout and cancels transport', () async {
      final repository = _repository(_ScriptedAdapter([_neverRespond()]), timeout: const Duration(milliseconds: 1));

      await expectLater(
        repository.loadShelves(),
        throwsA(
          isA<InventoryRepositoryException>().having(
            (error) => error.kind,
            'kind',
            InventoryRepositoryFailureKind.timeout,
          ),
        ),
      );
    });

    test('rejects a paged response that omits its next cursor', () async {
      final repository = _repository(
        _ScriptedAdapter([
          _jsonResponse({'items': <Object?>[], 'hasMore': true}),
        ]),
      );

      await expectLater(
        repository.loadShelves(),
        throwsA(
          isA<InventoryRepositoryException>().having(
            (error) => error.kind,
            'kind',
            InventoryRepositoryFailureKind.invalidResponse,
          ),
        ),
      );
    });

    test('additional headers cannot override the typed locale header', () {
      expect(
        () => _repository(_ScriptedAdapter(const []), additionalHeaders: const {'ACCEPT-LANGUAGE': 'en'}),
        throwsArgumentError,
      );
    });
  });
}

ApiInventoryRepository _repository(
  _ScriptedAdapter adapter, {
  Duration timeout = const Duration(seconds: 15),
  Map<String, dynamic> additionalHeaders = const {},
}) {
  final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid'))..httpClientAdapter = adapter;
  final client = ApiClient(dio: dio, interceptors: const []);
  return ApiInventoryRepository(
    api: client.getWorkflowsApi(),
    workflowId: 'inventory',
    acceptLanguage: 'ja',
    timeout: timeout,
    additionalHeaders: additionalHeaders,
  );
}

Map<String, Object?> _displayValue(String fieldId, String value) => {
  'fieldId': fieldId,
  'label': {'ja': fieldId, 'en': fieldId},
  'value': value,
};

typedef _ResponseFactory = Future<ResponseBody> Function(RequestOptions, Future<void>?);

_ResponseFactory _jsonResponse(Object body, {int statusCode = 200}) =>
    (_, _) async => ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );

_ResponseFactory _waitForCancellation() => (options, cancelFuture) async {
  await cancelFuture;
  throw DioException(requestOptions: options, type: DioExceptionType.cancel);
};

_ResponseFactory _neverRespond() =>
    (_, _) => Completer<ResponseBody>().future;

final class _ScriptedAdapter implements HttpClientAdapter {
  _ScriptedAdapter(this._responses);

  final List<_ResponseFactory> _responses;
  final List<RequestOptions> requests = [];
  var _index = 0;

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) {
    requests.add(options);
    return _responses[_index++](options, cancelFuture);
  }

  @override
  void close({bool force = false}) {}
}
