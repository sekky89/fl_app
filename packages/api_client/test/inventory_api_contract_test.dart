import 'dart:convert';
import 'dart:io';

import 'package:api_client/api_client.dart';
import 'package:dio/dio.dart';
import 'package:test/test.dart';

void main() {
  group('inventory list contracts', () {
    test('deserializes and serializes a representative Step 1 page', () {
      final fixture = _readFixture('inventory_step1_items.json');

      final page = standardSerializers.deserializeWith(Step1ItemPage.serializer, fixture);

      expect(page, isNotNull);
      expect(page!.items, hasLength(2));
      expect(page.items.first.itemId, 'arrival-20260720-001');
      expect(page.items.first.version, 'v3');
      expect(page.items.first.displayValues.single.label.ja, '入荷予定日');
      expect(page.nextCursor, 'cursor-step1-2');
      expect(page.hasMore, isTrue);
      expect(standardSerializers.serializeWith(Step1ItemPage.serializer, page), fixture);
    });

    test('deserializes and serializes a representative Step 2 page', () {
      final fixture = _readFixture('inventory_step2_items.json');

      final page = standardSerializers.deserializeWith(Step2ItemPage.serializer, fixture);

      expect(page, isNotNull);
      expect(page!.step1Item.itemId, 'arrival-20260720-001');
      expect(page.items, hasLength(2));
      expect(page.items.first.availableActionIds, contains('confirm'));
      expect(page.items.last.availableActionIds, isEmpty);
      expect(page.hasMore, isFalse);
      expect(standardSerializers.serializeWith(Step2ItemPage.serializer, page), fixture);
    });

    test('sends inventory list path, locale, and pagination parameters', () async {
      final fixture = _readFixture('inventory_step1_items.json');
      late RequestOptions request;
      final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid'));
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            request = options;
            handler.resolve(Response<Object?>(requestOptions: options, statusCode: 200, data: fixture));
          },
        ),
      );
      final client = ApiClient(dio: dio, interceptors: const []);

      final response = await client.getWorkflowsApi().listStep1Items(
        workflowId: 'inventory',
        acceptLanguage: 'ja',
        cursor: 'cursor-step1-1',
        pageSize: 25,
        query: '東京',
        filterId: 'ready',
      );

      expect(response.data?.items, hasLength(2));
      expect(request.path, '/v1/workflows/inventory/step-1/items');
      expect(request.headers['Accept-Language'], 'ja');
      expect(request.queryParameters, containsPair('cursor', 'cursor-step1-1'));
      expect(request.queryParameters, containsPair('pageSize', 25));
      expect(request.queryParameters, containsPair('query', '東京'));
      expect(request.queryParameters, containsPair('filterId', 'ready'));
    });
  });
}

Map<String, Object?> _readFixture(String name) {
  return jsonDecode(File('test/fixtures/$name').readAsStringSync()) as Map<String, Object?>;
}
