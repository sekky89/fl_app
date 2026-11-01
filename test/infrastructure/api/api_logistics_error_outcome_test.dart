import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/infrastructure/api/api_client_factory.dart';
import 'package:fl_app/infrastructure/api/api_runtime.dart';
import 'package:fl_app/infrastructure/logistics/api_logistics_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final (status, code, outcome) in [
    (400, 'invalid_input', LogisticsFailureOutcome.notApplied),
    (409, 'work.version_conflict', LogisticsFailureOutcome.notApplied),
    (409, 'request.in_progress', LogisticsFailureOutcome.unknown),
    (409, 'request.idempotency_conflict', LogisticsFailureOutcome.unknown),
    (410, 'request.expired_idempotency_key', LogisticsFailureOutcome.unknown),
    (503, 'server.unavailable', LogisticsFailureOutcome.unknown),
  ]) {
    test('$status $code distinguishes rejection from an uncertain existing operation', () async {
      final connection = const ApiClientFactory().create('https://example.invalid');
      final cancellation = ApiRequestCancellationScope();
      addTearDown(() {
        cancellation.dispose();
        connection.close(force: true);
      });
      connection.dio.httpClientAdapter = _FailureAdapter(status, code);
      final service = ApiLogisticsService(connection, () => 'en', cancellation.cancellation);
      await expectLater(
        service.request(
          (options) => connection.dio.post<Object>('/update', data: {'count': 1}, cancelToken: options.cancelToken),
        ),
        throwsA(
          isA<LogisticsFailure>()
              .having((failure) => failure.code, 'code', code)
              .having((failure) => failure.outcome, 'outcome', outcome),
        ),
      );
    });
  }
}

final class _FailureAdapter implements HttpClientAdapter {
  _FailureAdapter(this.status, this.code);
  final int status;
  final String code;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    jsonEncode({'code': code}),
    status,
    headers: {
      Headers.contentTypeHeader: ['application/json'],
    },
  );

  @override
  void close({bool force = false}) {}
}
