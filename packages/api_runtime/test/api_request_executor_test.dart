import 'dart:async';

import 'package:api_runtime/api_runtime.dart';
import 'package:dio/dio.dart';
import 'package:test/test.dart';

void main() {
  group('ApiRequestExecutor', () {
    test('returns successful result', () async {
      final executor = ApiRequestExecutor();

      expect(await executor.execute((_) async => 42), 42);
    });

    test('rejects cancellation before starting and removes listener', () async {
      final cancellation = _TestCancellation()..cancel();
      var started = false;

      await expectLater(
        ApiRequestExecutor().execute((_) async {
          started = true;
          return 1;
        }, cancellation: cancellation.bridge),
        throwsA(_transportFailure(ApiTransportFailureKind.cancelled)),
      );
      expect(started, isFalse);
      expect(cancellation.listenerCount, 0);
    });

    test('cancels an in-flight request and removes listener', () async {
      final cancellation = _TestCancellation();
      final executor = ApiRequestExecutor();

      final result = executor.execute((token) async {
        await token.whenCancel;
        throw DioException(requestOptions: RequestOptions(), type: DioExceptionType.cancel);
      }, cancellation: cancellation.bridge);
      cancellation.cancel();

      await expectLater(result, throwsA(_transportFailure(ApiTransportFailureKind.cancelled)));
      expect(cancellation.listenerCount, 0);
    });

    test('timeout cancels the underlying transport', () async {
      final transportCancelled = Completer<void>();
      final executor = ApiRequestExecutor(timeout: const Duration(milliseconds: 1));

      await expectLater(
        executor.execute((token) {
          unawaited(token.whenCancel.then((_) => transportCancelled.complete()));
          return Completer<int>().future;
        }),
        throwsA(_transportFailure(ApiTransportFailureKind.timeout)),
      );
      await expectLater(transportCancelled.future, completes);
    });

    test('classifies Dio failures and preserves response details', () async {
      final cases = <(DioExceptionType, ApiTransportFailureKind)>[
        (DioExceptionType.cancel, ApiTransportFailureKind.cancelled),
        (DioExceptionType.connectionTimeout, ApiTransportFailureKind.timeout),
        (DioExceptionType.sendTimeout, ApiTransportFailureKind.timeout),
        (DioExceptionType.receiveTimeout, ApiTransportFailureKind.timeout),
        (DioExceptionType.transformTimeout, ApiTransportFailureKind.timeout),
        (DioExceptionType.connectionError, ApiTransportFailureKind.connection),
        (DioExceptionType.badCertificate, ApiTransportFailureKind.badCertificate),
        (DioExceptionType.badResponse, ApiTransportFailureKind.httpResponse),
        (DioExceptionType.unknown, ApiTransportFailureKind.httpResponse),
      ];

      for (final (type, kind) in cases) {
        final request = RequestOptions();
        final response = Response<Object?>(
          requestOptions: request,
          statusCode: 503,
          data: const {'code': 'service.unavailable'},
        );
        await expectLater(
          ApiRequestExecutor().execute<int>(
            (_) => Future.error(DioException(requestOptions: request, response: response, type: type)),
          ),
          throwsA(
            isA<ApiTransportException>()
                .having((error) => error.kind, 'kind', kind)
                .having((error) => error.statusCode, 'status', 503)
                .having((error) => error.responseBody, 'body', const {'code': 'service.unavailable'}),
          ),
        );
      }
    });

    test('classifies unknown failures without a response', () async {
      await expectLater(
        ApiRequestExecutor().execute<int>(
          (_) => Future.error(DioException(requestOptions: RequestOptions(), type: DioExceptionType.unknown)),
        ),
        throwsA(_transportFailure(ApiTransportFailureKind.unknown)),
      );
    });

    test('does not misclassify non-Dio application failures', () async {
      final failure = StateError('serialization failed');

      await expectLater(ApiRequestExecutor().execute<int>((_) => Future.error(failure)), throwsA(same(failure)));
    });
  });

  group('ApiRequestCancellationController', () {
    test('propagates parent cancellation and removes its listener on dispose', () {
      final parent = _TestCancellation();
      final controller = ApiRequestCancellationController(parent: parent.bridge);

      parent.cancel();

      expect(controller.isCancelled, isTrue);
      controller.dispose();
      expect(parent.listenerCount, 0);
    });

    test('marks deadline cancellation as timed out', () async {
      final controller = ApiRequestCancellationController(timeout: const Duration(milliseconds: 1));
      final cancelled = Completer<void>();
      controller.cancellation.addListener(cancelled.complete);

      await cancelled.future;

      expect(controller.timedOut, isTrue);
      controller.dispose();
    });
  });
}

Matcher _transportFailure(ApiTransportFailureKind kind) =>
    isA<ApiTransportException>().having((error) => error.kind, 'kind', kind);

final class _TestCancellation {
  var _cancelled = false;
  final Set<void Function()> _listeners = {};

  ApiRequestCancellation get bridge => ApiRequestCancellation(
    isCancelled: () => _cancelled,
    addListener: (listener) {
      if (_cancelled) {
        listener();
        return () {};
      }
      _listeners.add(listener);
      return () => _listeners.remove(listener);
    },
  );

  int get listenerCount => _listeners.length;

  void cancel() {
    _cancelled = true;
    for (final listener in List.of(_listeners)) {
      listener();
    }
    _listeners.clear();
  }
}
