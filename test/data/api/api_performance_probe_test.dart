import 'dart:convert';
import 'dart:io';

import 'package:fl_app/data/logging/development_dio_diagnostics.dart';
import 'package:fl_app/data/api/api_performance_probe.dart';
import 'package:fl_app/data/api/measured_api_client.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talker/talker.dart';

void main() {
  test('measures transport, decode, and generated model conversion boundaries', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    server.listen((request) async {
      expect(request.uri.path, '/v1/workflows/inventory/step-1/items');
      expect(request.headers.value('x-mock-size'), 'large');
      request.response.headers.contentType = ContentType.json;
      request.response.write(
        jsonEncode({
          'items': [
            {'itemId': 'item-1', 'version': 'v1', 'title': 'Item 1', 'status': 'ready', 'displayValues': <Object?>[]},
          ],
          'hasMore': false,
        }),
      );
      await request.response.close();
    });

    final talker = Talker(settings: TalkerSettings(enabled: false));
    final probe = ApiPerformanceProbe(
      MeasuredApiClientFactory(diagnostics: DevelopmentDioDiagnostics(talker), isolateThresholdBytes: 1),
    );
    final result = await probe.run(ApiPerformanceProbeRequest(baseUrl: 'http://${server.address.host}:${server.port}'));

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
