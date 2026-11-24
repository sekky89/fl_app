import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fl_app/domain/core/operation_cancellation.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/infrastructure/api/api_client_factory.dart';
import 'package:fl_app/infrastructure/api/api_runtime.dart';
import 'package:fl_app/infrastructure/imports/api_imports_repository.dart';
import 'package:fl_app/infrastructure/logistics/api_logistics_service.dart';
import 'package:fl_app/infrastructure/logistics/logistics_api_gateway.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final stage in ['upload', 'status']) {
    test('ending an import cancels its nested $stage transport', () async {
      final parent = ApiRequestCancellationScope();
      final child = OperationCancellationScope();
      final connection = const ApiClientFactory().create('https://example.invalid');
      final adapter = _ImportAdapter(stage);
      connection.dio.httpClientAdapter = adapter;
      final repository = ApiImportsRepository(
        LogisticsApiGateway(ApiLogisticsService(connection, () => 'en', parent.cancellation)),
      );
      addTearDown(() {
        child.dispose();
        parent.dispose();
        connection.close(force: true);
      });
      final request = repository.importCsv(
        const LogisticsCsvSetting(id: 1, orgId: 1, code: 'test', name: 'Test', skipRecords: 0, mappings: []),
        'receipt',
        'test.csv',
        Uint8List.fromList([1]),
        'create-key',
        'upload-key',
        LogisticsCsvEncoding.utf8,
        cancellation: child.cancellation,
      );
      final expectation = expectLater(request, throwsA(isA<LogisticsFailure>()));
      await adapter.started.future;
      child.cancel();
      await adapter.cancelled.future;
      await expectation;
      expect(parent.isCancelled, isFalse);
      expect(adapter.closed, isFalse);
    });
  }

  test('ending a child cancels its transport and preserves its parent connection', () async {
    final parent = ApiRequestCancellationScope();
    final child = OperationCancellationScope();
    final connection = const ApiClientFactory().create('https://example.invalid');
    final adapter = _CancellationAdapter();
    connection.dio.httpClientAdapter = adapter;
    final service = ApiLogisticsService(connection, () => 'en', parent.cancellation);
    addTearDown(() {
      child.dispose();
      parent.dispose();
      connection.close(force: true);
    });

    final request = service.request(
      (options) => connection.dio.get<Object>('/child', cancelToken: options.cancelToken),
      cancellation: child.cancellation,
    );
    final expectation = expectLater(request, throwsA(isA<LogisticsFailure>()));
    await adapter.started.future;
    child.cancel();
    await adapter.cancelled.future;
    await expectation;

    expect(parent.isCancelled, isFalse);
    expect(adapter.closed, isFalse);
    final response = await service.request(
      (options) => connection.dio.get<Object>('/next', cancelToken: options.cancelToken),
    );
    expect(response.statusCode, 200);
  });

  test('a child cancelled before a request never reaches transport', () async {
    final parent = ApiRequestCancellationScope();
    final child = OperationCancellationScope()..cancel();
    final connection = const ApiClientFactory().create('https://example.invalid');
    final adapter = _CancellationAdapter();
    connection.dio.httpClientAdapter = adapter;
    addTearDown(() {
      child.dispose();
      parent.dispose();
      connection.close(force: true);
    });
    final service = ApiLogisticsService(connection, () => 'en', parent.cancellation);
    await expectLater(
      service.request(
        (options) => connection.dio.get<Object>('/child', cancelToken: options.cancelToken),
        cancellation: child.cancellation,
      ),
      throwsA(isA<LogisticsFailure>()),
    );
    expect(adapter.started.isCompleted, isFalse);
  });
}

final class _CancellationAdapter implements HttpClientAdapter {
  final started = Completer<void>();
  final cancelled = Completer<void>();
  bool closed = false;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (options.path == '/child') {
      started.complete();
      await cancelFuture;
      cancelled.complete();
      throw DioException.requestCancelled(requestOptions: options, reason: 'child ended');
    }
    return ResponseBody.fromString(
      '{}',
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {
    closed = true;
  }
}

final class _ImportAdapter implements HttpClientAdapter {
  _ImportAdapter(this.stage);
  final String stage;
  final started = Completer<void>();
  final cancelled = Completer<void>();
  bool closed = false;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final isUpload = options.method == 'PUT';
    final isStatus = options.method == 'GET';
    if ((stage == 'upload' && isUpload) || (stage == 'status' && isStatus)) {
      started.complete();
      await cancelFuture;
      cancelled.complete();
      throw DioException.requestCancelled(requestOptions: options, reason: 'import ended');
    }
    final body = isUpload
        ? {'jobId': 1, 'state': 'queued'}
        : {
            'jobId': 1,
            'fileName': 'test.csv',
            'sourceFormat': 'csv',
            'objectKey': 'test',
            'csvSettingId': 1,
            'voucherType': 'receipt',
            'errorCode': null,
            'processedRecordCount': 0,
            'state': 'pending_upload',
            'createdAt': '2026-10-25T00:00:00Z',
            'updatedAt': '2026-10-25T00:00:00Z',
          };
    return ResponseBody.fromString(
      jsonEncode(body),
      // The generated client accepts only each operation's declared success status.
      switch (options.method) {
        'POST' => 201,
        'PUT' => 202,
        _ => 200,
      },
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {
    closed = true;
  }
}
