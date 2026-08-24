import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fl_app/data/api/api_runtime.dart';
import 'package:fl_app/domain/validation/api_performance_probe.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('records one shared response measurement contract', () async {
    final options = RequestOptions(path: '/fixture');
    final events = <String>[];
    final transformer = ResponseBodyByteCountingTransformer(
      _FixtureTransformer(),
      isolateThresholdBytes: 2,
      onMeasurement: (event, _) => events.add(event),
    );

    expect(await transformer.transformRequest(options), 'encoded');
    expect(
      await transformer.transformResponse(
        options,
        ResponseBody(
          Stream.fromIterable([
            Uint8List.fromList([1, 2]),
            Uint8List.fromList([3]),
          ]),
          200,
        ),
      ),
      3,
    );

    expect(options.extra[ResponseBodyByteCountingTransformer.responseBodyBytesExtraKey], 3);
    expect(options.extra[ResponseBodyByteCountingTransformer.responseTransformInputBytesExtraKey], 3);
    expect(options.extra[ResponseBodyByteCountingTransformer.backgroundIsolateExpectedExtraKey], isTrue);
    expect(options.extra[ResponseBodyByteCountingTransformer.requestEncodeMicrosecondsExtraKey], isA<int>());
    expect(options.extra[ResponseBodyByteCountingTransformer.responseTransformMicrosecondsExtraKey], isA<int>());
    expect(events, ['performance.http.request.encode', 'performance.http.response.transform']);
  });

  test('measurement payload capabilities use stable names and counts', () {
    expect(
      {for (final payload in ApiProbePayload.values) payload.name: payload.expectedItemCount},
      {'small': 2, 'large': 5000, 'heavy': 100000},
    );
  });

  test('builds probe headers and result from the shared contract', () {
    const request = ApiPerformanceProbeRequest(
      baseUrl: 'https://example.invalid',
      payload: ApiProbePayload.heavy,
      gzip: false,
      delay: Duration(milliseconds: 25),
    );
    final options = RequestOptions(path: '/fixture')
      ..extra.addAll({
        ResponseBodyByteCountingTransformer.responseBodyBytesExtraKey: 100,
        ResponseBodyByteCountingTransformer.responseTransformInputBytesExtraKey: 120,
        ResponseBodyByteCountingTransformer.backgroundIsolateExpectedExtraKey: true,
        ResponseBodyByteCountingTransformer.httpTotalMicrosecondsExtraKey: 800,
        ResponseBodyByteCountingTransformer.asynchronousWaitMicrosecondsExtraKey: 500,
        ResponseBodyByteCountingTransformer.requestEncodeMicrosecondsExtraKey: 100,
        ResponseBodyByteCountingTransformer.responseTransformMicrosecondsExtraKey: 200,
      });

    expect(apiPerformanceProbeHeaders(request), {
      'X-Mock-Size': 'heavy',
      'X-Mock-Gzip': 'false',
      'X-Mock-Delay-Ms': '25',
    });
    final result = apiPerformanceProbeResult(
      itemCount: 100000,
      total: const Duration(microseconds: 1000),
      requestOptions: options,
    );
    expect(result.itemCount, 100000);
    expect(result.responseBodyBytes, 100);
    expect(result.responseTransformInputBytes, 120);
    expect(result.backgroundIsolateExpected, isTrue);
    expect(result.httpTotal, const Duration(microseconds: 800));
    expect(result.generatedModelConversionApproximation, const Duration(microseconds: 200));
  });

  test('lifecycle interceptor records both success and failure', () {
    final measurements = <Map<String, Object?>>[];
    final interceptor = HttpLifecycleTimingInterceptor(
      onMeasurement: (event, attributes) {
        if (event == 'performance.http.total') measurements.add(attributes);
      },
    );

    final success = RequestOptions(path: '/success');
    interceptor.onRequest(success, RequestInterceptorHandler());
    interceptor.onResponse(Response<void>(requestOptions: success), ResponseInterceptorHandler());

    final failure = RequestOptions(path: '/failure');
    interceptor.onRequest(failure, RequestInterceptorHandler());
    interceptor.onError(DioException(requestOptions: failure), _SwallowingErrorHandler());

    expect(measurements.map((entry) => entry['outcome']), ['success', 'failure']);
    expect(success.extra[ResponseBodyByteCountingTransformer.httpTotalMicrosecondsExtraKey], isA<int>());
    expect(failure.extra[ResponseBodyByteCountingTransformer.httpTotalMicrosecondsExtraKey], isA<int>());
  });
}

final class _SwallowingErrorHandler extends ErrorInterceptorHandler {
  @override
  void next(DioException error) {}
}

final class _FixtureTransformer extends Transformer {
  @override
  Future<String> transformRequest(RequestOptions options) async => 'encoded';

  @override
  Future<dynamic> transformResponse(RequestOptions options, ResponseBody responseBody) async {
    var bytes = 0;
    await for (final chunk in responseBody.stream) {
      bytes += chunk.length;
    }
    return bytes;
  }
}
