import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fl_app/data/logging/development_dio_diagnostics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talker/talker.dart';

void main() {
  group('DevelopmentDioDiagnostics', () {
    test('installs the measured FusedTransformer once with a configurable threshold', () {
      final dio = Dio();
      final initialInterceptorCount = dio.interceptors.length;
      final diagnostics = DevelopmentDioDiagnostics(_silentTalker());

      diagnostics.attachTo(dio, contentLengthIsolateThreshold: 32 * 1024);
      diagnostics.attachTo(dio, contentLengthIsolateThreshold: 8 * 1024);

      final transformer = dio.transformer as ResponseBodyByteCountingTransformer;
      expect(transformer.isolateThresholdBytes, 32 * 1024);
      expect(dio.interceptors.length, initialInterceptorCount + 3);
    });

    test('records request encoding and response byte timing metadata', () async {
      final options = RequestOptions(path: '/fixture');
      final transformer = ResponseBodyByteCountingTransformer(
        _FixtureTransformer(),
        _silentTalker(),
        isolateThresholdBytes: 50 * 1024,
      );

      expect(await transformer.transformRequest(options), 'encoded');
      final result = await transformer.transformResponse(
        options,
        ResponseBody(
          Stream.fromIterable([
            Uint8List.fromList([1, 2]),
            Uint8List.fromList([3]),
          ]),
          200,
        ),
      );

      expect(result, 3);
      expect(options.extra[ResponseBodyByteCountingTransformer.requestEncodeMicrosecondsExtraKey], isA<int>());
      expect(options.extra[ResponseBodyByteCountingTransformer.responseBodyBytesExtraKey], 3);
      expect(options.extra[ResponseBodyByteCountingTransformer.responseTransformInputBytesExtraKey], 3);
      expect(options.extra[ResponseBodyByteCountingTransformer.backgroundIsolateExpectedExtraKey], isFalse);
      expect(options.extra[ResponseBodyByteCountingTransformer.responseTransformMicrosecondsExtraKey], isA<int>());
      expect(options.extra[ResponseBodyByteCountingTransformer.responseFirstByteMicrosecondsExtraKey], isA<int>());
      expect(options.extra[ResponseBodyByteCountingTransformer.responseLastByteMicrosecondsExtraKey], isA<int>());
    });

    test('derives background-isolate expectation from the declared transform input length', () async {
      final options = RequestOptions(path: '/fixture');
      final transformer = ResponseBodyByteCountingTransformer(
        _FixtureTransformer(),
        _silentTalker(),
        isolateThresholdBytes: 100,
      );

      await transformer.transformResponse(
        options,
        ResponseBody(
          Stream.value(Uint8List.fromList([1, 2, 3])),
          200,
          headers: {
            Headers.contentLengthHeader: ['150'],
          },
        ),
      );

      expect(options.extra[ResponseBodyByteCountingTransformer.responseTransformInputBytesExtraKey], 150);
      expect(options.extra[ResponseBodyByteCountingTransformer.backgroundIsolateExpectedExtraKey], isTrue);
    });
  });
}

Talker _silentTalker() => Talker(settings: TalkerSettings(enabled: false));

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
