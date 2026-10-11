import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/infrastructure/api/api_client_factory.dart';
import 'package:fl_app/infrastructure/api/api_runtime.dart';
import 'package:fl_app/infrastructure/logging/development_dio_diagnostics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talker/talker.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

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
      expect(client.dio.interceptors.whereType<TalkerDioLogger>(), hasLength(1));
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
      final tokens = _MutableTokenSource('first-token');
      final adapter = _RecordingAdapter();
      final client = ApiClientFactory(accessToken: tokens.accessToken).create('https://example.invalid');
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
        accessToken: _MutableTokenSource(null).accessToken,
      ).create('https://example.invalid');
      addTearDown(() => client.dio.close(force: true));
      client.dio.httpClientAdapter = adapter;

      await client.dio.get<Object>('/public', options: Options(headers: {'Authorization': 'caller-token'}));

      expect(adapter.authorizationHeaders, [isNull]);
    });

    test('401 ends the session once and still returns the backend response', () async {
      var expiryCalls = 0;
      final client = ApiClientFactory(
        onUnauthorized: () async {
          expiryCalls++;
        },
      ).create('https://example.invalid');
      addTearDown(() => client.dio.close(force: true));
      client.dio.httpClientAdapter = _RecordingAdapter(statusCode: 401);

      await expectLater(
        client.dio.get<Object>('/private'),
        throwsA(isA<DioException>().having((error) => error.response?.statusCode, 'status', 401)),
      );
      expect(expiryCalls, 1);
    });

    test('403 remains an operation error without ending the session', () async {
      var expiryCalls = 0;
      final client = ApiClientFactory(
        onUnauthorized: () async {
          expiryCalls++;
        },
      ).create('https://example.invalid');
      addTearDown(() => client.dio.close(force: true));
      client.dio.httpClientAdapter = _RecordingAdapter(statusCode: 403);

      await expectLater(
        client.dio.get<Object>('/private'),
        throwsA(isA<DioException>().having((error) => error.response?.statusCode, 'status', 403)),
      );
      expect(expiryCalls, 0);
    });

    test('a delayed 401 from an earlier authentication attempt cannot end the new session', () async {
      var generation = 1;
      var expiryCalls = 0;
      final adapter = _PendingStatusAdapter();
      final client = ApiClientFactory(
        currentAuthenticationGeneration: () => generation,
        onUnauthorized: () async {
          expiryCalls++;
        },
      ).create('https://example.invalid');
      addTearDown(() => client.dio.close(force: true));
      client.dio.httpClientAdapter = adapter;

      final request = client.dio.get<Object>('/private');
      await adapter.started.future;
      generation++;
      adapter.complete(401);
      await expectLater(request, throwsA(isA<DioException>()));

      expect(expiryCalls, 0);
    });

    test('an expired renewal from an earlier authentication attempt cannot end the new session', () async {
      var generation = 1;
      var expiryCalls = 0;
      final renewalStarted = Completer<void>();
      final renewal = Completer<String?>();
      final client = ApiClientFactory(
        accessToken: _MutableTokenSource('old-token').accessToken,
        refreshAccessToken: () {
          renewalStarted.complete();
          return renewal.future;
        },
        currentAuthenticationGeneration: () => generation,
        onUnauthorized: () async {
          expiryCalls++;
        },
      ).create('https://example.invalid');
      addTearDown(() => client.dio.close(force: true));
      client.dio.httpClientAdapter = _RecordingAdapter(statusCode: 401);

      final request = client.dio.get<Object>('/private');
      await renewalStarted.future;
      generation++;
      renewal.completeError(const AuthenticationException(AuthenticationFailureKind.expired));
      await expectLater(request, throwsA(isA<DioException>()));

      expect(expiryCalls, 0);
    });

    test('401 refreshes the access token and replays the rejected request once', () async {
      final tokens = _MutableTokenSource('old-token');
      final adapter = _SequentialStatusAdapter([401, 200]);
      var expiryCalls = 0;
      final client = ApiClientFactory(
        accessToken: tokens.accessToken,
        refreshAccessToken: tokens.refreshAccessToken,
        onUnauthorized: () async {
          expiryCalls++;
        },
      ).create('https://example.invalid');
      addTearDown(() => client.dio.close(force: true));
      client.dio.httpClientAdapter = adapter;

      final response = await client.dio.get<Object>('/private');

      expect(response.statusCode, 200);
      expect(adapter.authorizationHeaders, ['Bearer old-token', 'Bearer fresh-token']);
      expect(tokens.renewCalls, 1);
      expect(expiryCalls, 0);
    });

    test('401 replay keeps an update request idempotency key', () async {
      final tokens = _MutableTokenSource('old-token');
      final adapter = _SequentialStatusAdapter([401, 200]);
      final client = ApiClientFactory(
        accessToken: tokens.accessToken,
        refreshAccessToken: tokens.refreshAccessToken,
        onUnauthorized: () async {},
      ).create('https://example.invalid');
      addTearDown(() => client.dio.close(force: true));
      client.dio.httpClientAdapter = adapter;

      await client.dio.post<Object>(
        '/update',
        data: {'count': 1},
        options: Options(headers: {'Idempotency-Key': 'op-1'}),
      );

      expect(adapter.methods, ['POST', 'POST']);
      expect(adapter.idempotencyKeys, ['op-1', 'op-1']);
      expect(tokens.renewCalls, 1);
    });

    test('a second 401 after renewal ends the session without another replay', () async {
      final tokens = _MutableTokenSource('old-token');
      final adapter = _SequentialStatusAdapter([401, 401]);
      var expiryCalls = 0;
      final client = ApiClientFactory(
        accessToken: tokens.accessToken,
        refreshAccessToken: tokens.refreshAccessToken,
        onUnauthorized: () async {
          expiryCalls++;
        },
      ).create('https://example.invalid');
      addTearDown(() => client.dio.close(force: true));
      client.dio.httpClientAdapter = adapter;

      await expectLater(client.dio.get<Object>('/private'), throwsA(isA<DioException>()));

      expect(adapter.authorizationHeaders, hasLength(2));
      expect(tokens.renewCalls, 1);
      expect(expiryCalls, 1);
    });

    test('a temporary renewal failure keeps the login session', () async {
      final tokens = _MutableTokenSource('old-token');
      var expiryCalls = 0;
      final client = ApiClientFactory(
        accessToken: tokens.accessToken,
        refreshAccessToken: () async => throw const AuthenticationException(AuthenticationFailureKind.network),
        onUnauthorized: () async {
          expiryCalls++;
        },
      ).create('https://example.invalid');
      addTearDown(() => client.dio.close(force: true));
      client.dio.httpClientAdapter = _RecordingAdapter(statusCode: 401);

      await expectLater(
        client.dio.get<Object>('/private'),
        throwsA(isA<DioException>().having((error) => error.type, 'type', DioExceptionType.connectionError)),
      );
      expect(expiryCalls, 0);
    });
  });
}

final class _MutableTokenSource {
  _MutableTokenSource(this.token);

  String? token;
  int calls = 0;
  int renewCalls = 0;

  Future<String?> accessToken() async {
    calls++;
    return token;
  }

  Future<String?> refreshAccessToken() async {
    renewCalls++;
    token = 'fresh-token';
    return 'fresh-token';
  }
}

final class _SequentialStatusAdapter implements HttpClientAdapter {
  _SequentialStatusAdapter(this.statusCodes);

  final List<int> statusCodes;
  final List<Object?> authorizationHeaders = [];
  final List<String> methods = [];
  final List<Object?> idempotencyKeys = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    authorizationHeaders.add(options.headers[BearerAuthorizationInterceptor.headerName]);
    methods.add(options.method);
    idempotencyKeys.add(options.headers['Idempotency-Key']);
    final statusCode = statusCodes[authorizationHeaders.length - 1];
    return ResponseBody.fromString(
      '{}',
      statusCode,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

final class _RecordingAdapter implements HttpClientAdapter {
  _RecordingAdapter({this.statusCode = 200});

  final int statusCode;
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
      statusCode,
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

final class _PendingStatusAdapter implements HttpClientAdapter {
  final started = Completer<void>();
  final _response = Completer<ResponseBody>();

  void complete(int statusCode) => _response.complete(
    ResponseBody.fromString(
      '{}',
      statusCode,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    ),
  );

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) {
    started.complete();
    return _response.future;
  }

  @override
  void close({bool force = false}) {}
}

final class _RecordingLogger implements AppLogger {
  AppLogEvent? event;
  AppLogContext? context;

  @override
  void debug(AppLogEvent event, {AppLogContext? context}) {}

  @override
  void info(AppLogEvent event, {AppLogContext? context}) {}

  @override
  void warning(AppLogEvent event, {AppLogContext? context}) {}

  @override
  void error(AppLogEvent event, Object error, StackTrace stackTrace, {AppLogContext? context}) {
    this.event = event;
    this.context = context;
  }
}
