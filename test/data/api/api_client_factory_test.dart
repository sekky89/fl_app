import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fl_app/data/api/api_runtime.dart';
import 'package:fl_app/data/api/api_client_factory.dart';
import 'package:fl_app/data/logging/development_dio_diagnostics.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talker/talker.dart';

void main() {
  group('ApiClientFactory', () {
    test('keeps Dio default FusedTransformer without development diagnostics', () {
      final client = const ApiClientFactory().create('https://example.invalid');
      addTearDown(() => client.dio.close(force: true));

      expect(client.dio.transformer, isA<FusedTransformer>());
      expect(client.dio.options.connectTimeout, isNull);
      expect(client.dio.options.sendTimeout, isNull);
      expect(client.dio.options.receiveTimeout, isNull);
    });

    test('installs logging diagnostics without replacing the transformer', () {
      final diagnostics = DevelopmentDioDiagnostics(Talker(settings: TalkerSettings(enabled: false)));
      final client = ApiClientFactory(diagnostics: diagnostics).create('https://example.invalid');
      addTearDown(() => client.dio.close(force: true));

      expect(client.dio.transformer, isA<FusedTransformer>());
      expect(client.dio.interceptors, hasLength(1));
    });

    test('reports a fused JSON decode failure to the application logger', () async {
      final logger = _RecordingLogger();
      final client = ApiClientFactory(logger: logger).create('https://example.invalid');
      addTearDown(() => client.dio.close(force: true));
      client.dio.httpClientAdapter = _MalformedJsonAdapter();

      await expectLater(client.dio.get<Object>('/malformed'), throwsA(isA<DioException>()));

      expect(logger.event, AppLogEvent.responseDecodeFailed);
      expect(logger.context?.attributes, {'method': 'GET'});
    });

    test('resolves and owns the Bearer token for every request', () async {
      final tokens = _MutableAccessTokenProvider('first-token');
      final adapter = _RecordingAdapter();
      final client = ApiClientFactory(accessTokenProvider: tokens).create('https://example.invalid');
      addTearDown(() => client.dio.close(force: true));
      client.dio.httpClientAdapter = adapter;

      await client.dio.get<Object>('/first', options: Options(headers: {'Authorization': 'caller-token'}));
      tokens.token = 'second-token';
      await client.dio.get<Object>('/second');

      expect(tokens.calls, 2);
      expect(adapter.authorizationHeaders, ['Bearer first-token', 'Bearer second-token']);
    });

    test('does not send a caller-owned Authorization header without a token', () async {
      final adapter = _RecordingAdapter();
      final client = ApiClientFactory(
        accessTokenProvider: _MutableAccessTokenProvider(null),
      ).create('https://example.invalid');
      addTearDown(() => client.dio.close(force: true));
      client.dio.httpClientAdapter = adapter;

      await client.dio.get<Object>('/public', options: Options(headers: {'Authorization': 'caller-token'}));

      expect(adapter.authorizationHeaders, [isNull]);
    });
  });
}

final class _MutableAccessTokenProvider implements AccessTokenProvider {
  _MutableAccessTokenProvider(this.token);

  String? token;
  int calls = 0;

  @override
  Future<String?> accessToken({bool forceRefresh = false}) async {
    calls++;
    return token;
  }
}

final class _RecordingAdapter implements HttpClientAdapter {
  final List<Object?> authorizationHeaders = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    authorizationHeaders.add(options.headers[BearerAuthorizationInterceptor.headerName]);
    return ResponseBody.fromString(
      '{}',
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

final class _MalformedJsonAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    '{malformed',
    200,
    headers: {
      Headers.contentTypeHeader: ['application/json'],
      Headers.contentLengthHeader: ['10'],
    },
  );

  @override
  void close({bool force = false}) {}
}

final class _RecordingLogger implements AppLogger {
  AppLogEvent? event;
  AppLogContext? context;

  @override
  void debug(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()}) {}

  @override
  void info(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()}) {}

  @override
  void warning(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()}) {}

  @override
  void error(
    AppLogEvent event,
    Object error,
    StackTrace stackTrace, {
    AppLogContext context = const AppLogContext.empty(),
  }) {
    this.event = event;
    this.context = context;
  }
}
