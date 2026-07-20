import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http_performance_harness/src/api_performance_probe.dart';

void main() {
  test('measures the generated client without business application diagnostics', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    server.listen((request) async {
      expect(request.uri.path, '/v1/workflows/inventory/step-1/items');
      expect(request.headers.value('x-mock-size'), 'large');
      final body = utf8.encode(
        jsonEncode({
          'items': [
            {'itemId': 'item-1', 'version': 'v1', 'title': 'Item 1', 'status': 'ready', 'displayValues': <Object?>[]},
          ],
          'hasMore': false,
        }),
      );
      request.response
        ..headers.contentType = ContentType.json
        ..contentLength = body.length
        ..add(body);
      await request.response.close();
    });

    final probe = ApiPerformanceProbe(isolateThresholdBytes: 1);
    addTearDown(probe.close);
    final result = await probe.run(
      ApiPerformanceProbeRequest(baseUrl: 'http://${server.address.host}:${server.port}'),
    );

    expect(result.itemCount, 1);
    expect(result.responseBodyBytes, greaterThan(0));
    expect(result.responseTransformInputBytes, greaterThan(0));
    expect(result.backgroundIsolateExpected, isTrue);
    expect(result.total, greaterThan(Duration.zero));
    expect(result.httpTotal, greaterThan(Duration.zero));
    expect(result.responseTransform, greaterThan(Duration.zero));
    expect(result.generatedModelConversionApproximation, greaterThanOrEqualTo(Duration.zero));
  });
}
