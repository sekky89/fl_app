import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fl_app/infrastructure/api/api_client_factory.dart';
import 'package:fl_app/infrastructure/api/api_runtime.dart';
import 'package:fl_app/infrastructure/api/runtime/api_request_coalescing_interceptor.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const key = '019a4000-0000-7000-8000-000000000001';
  Options options() => Options(headers: {'Idempotency-Key': key});

  test('connections share one transport execution and first caller cancellation detaches only its wait', () async {
    final coordinator = InMemoryApiRequestCoordinator();
    addTearDown(coordinator.dispose);
    final factory = ApiClientFactory(coordinator: coordinator);
    final first = factory.create('https://example.invalid');
    final second = factory.create('https://example.invalid');
    addTearDown(() {
      first.close(force: true);
      second.close(force: true);
    });
    final adapter = _Adapter();
    first.dio.httpClientAdapter = adapter;
    second.dio.httpClientAdapter = adapter;
    final cancellation = CancelToken();
    final a = first.dio.post<Object>('/update', data: {'value': 1}, options: options(), cancelToken: cancellation);
    final expected = expectLater(
      a,
      throwsA(isA<DioException>().having((error) => error.type, 'type', DioExceptionType.cancel)),
    );
    await adapter.started.future;
    final b = second.dio.post<Object>('/update', data: {'value': 1}, options: options());
    cancellation.cancel();
    await expected;
    adapter.response.complete(_ok());
    expect((await b).statusCode, 200);
    expect(adapter.requests, hasLength(1));
  });

  test('conflicting input and unsupported body fail before another send', () async {
    final client = const ApiClientFactory().create('https://example.invalid');
    addTearDown(() => client.close(force: true));
    final adapter = _Adapter();
    client.dio.httpClientAdapter = adapter;
    final first = client.dio.post<Object>('/update', data: {'value': 1}, options: options());
    await adapter.started.future;
    await expectLater(
      client.dio.post<Object>('/update', data: {'value': 2}, options: options()),
      throwsA(
        isA<DioException>().having(
          (error) => error.error,
          'typed cause',
          isA<ApiTransportException>().having(
            (error) => error.kind,
            'kind',
            ApiTransportFailureKind.requestIdentityConflict,
          ),
        ),
      ),
    );
    await expectLater(
      client.dio.post<Object>('/update', data: const Stream<int>.empty(), options: options()),
      throwsA(
        isA<DioException>().having(
          (error) => error.error,
          'typed cause',
          isA<ApiTransportException>().having(
            (error) => error.kind,
            'kind',
            ApiTransportFailureKind.requestSnapshotUnsupported,
          ),
        ),
      ),
    );
    adapter.response.complete(_ok());
    await first;
    expect(adapter.requests, hasLength(1));
  });

  test('snapshot remains unchanged through retry waits and duplicate calls share the entire retry', () async {
    final waiting = Completer<void>();
    final release = Completer<void>();
    final delays = <Duration>[];
    final client = ApiClientFactory(
      retryWait: (delay, cancellation) {
        delays.add(delay);
        waiting.complete();
        return release.future;
      },
    ).create('https://example.invalid');
    addTearDown(() => client.close(force: true));
    final adapter = _Adapter(failures: 1, immediateSuccess: true);
    client.dio.httpClientAdapter = adapter;
    final body = {'value': 1};
    final first = client.dio.post<Object>('/update', data: body, options: options());
    await waiting.future;
    body['value'] = 2;
    final second = client.dio.post<Object>('/update', data: {'value': 1}, options: options());
    release.complete();
    await Future.wait([first, second]);
    expect(delays, [const Duration(milliseconds: 100)]);
    expect(adapter.requests, hasLength(2));
    expect(adapter.bodies.map(jsonDecode), [
      {'value': 1},
      {'value': 1},
    ]);
    expect(adapter.requests.map((request) => request.headers['Idempotency-Key']), everyElement(key));
  });

  test('retry exhaustion is bounded and HTTP responses are not transport-retried', () async {
    for (final status in [null, 503]) {
      final delays = <Duration>[];
      final client = ApiClientFactory(
        retryWait: (delay, _) async {
          delays.add(delay);
        },
      ).create('https://example.invalid');
      addTearDown(() => client.close(force: true));
      final adapter = _Adapter(failures: status == null ? 20 : 0, immediateSuccess: true, status: status ?? 200);
      client.dio.httpClientAdapter = adapter;
      await expectLater(
        client.dio.post<Object>('/update', data: {'value': 1}, options: options()),
        throwsA(isA<DioException>()),
      );
      expect(adapter.requests.length, status == null ? 6 : 1);
      expect(delays.length, status == null ? 5 : 0);
    }
  });

  test('authentication teardown cancels all waiters and stops retry after backoff', () async {
    var generation = 1;
    final waiting = Completer<void>();
    final release = Completer<void>();
    final coordinator = InMemoryApiRequestCoordinator();
    addTearDown(coordinator.dispose);
    final client = ApiClientFactory(
      coordinator: coordinator,
      currentAuthenticationGeneration: () => generation,
      retryWait: (_, _) {
        waiting.complete();
        return release.future;
      },
    ).create('https://example.invalid');
    addTearDown(() => client.close(force: true));
    final adapter = _Adapter(failures: 1, immediateSuccess: true);
    client.dio.httpClientAdapter = adapter;
    final first = client.dio.post<Object>('/update', data: 1, options: options());
    final expectation = expectLater(
      first,
      throwsA(isA<DioException>().having((error) => error.type, 'type', DioExceptionType.cancel)),
    );
    await waiting.future;
    generation++;
    coordinator.cancelGeneration(1);
    await expectation;
    release.complete();
    expect(adapter.requests, hasLength(1));
  });

  test('logical owner cancellation reaches transport while independent waiters share failure', () async {
    final owner = ApiRequestCancellationScope();
    addTearDown(owner.dispose);
    final client = const ApiClientFactory().create('https://example.invalid');
    addTearDown(() => client.close(force: true));
    final adapter = _Adapter();
    client.dio.httpClientAdapter = adapter;
    final requestOptions = options()
      ..extra = {ApiRequestCoalescingInterceptor.ownerCancellationKey: owner.cancellation};
    final request = client.dio.post<Object>('/update', data: 1, options: requestOptions);
    final expectation = expectLater(
      request,
      throwsA(isA<DioException>().having((error) => error.type, 'type', DioExceptionType.cancel)),
    );
    await adapter.started.future;
    owner.cancel();
    await expectation;
    expect(adapter.requests.single.cancelToken!.isCancelled, isTrue);
    adapter.response.complete(_ok());
  });

  test('duplicate requests share the operation while authentication renewal is pending', () async {
    var token = 'old';
    var renewals = 0;
    final renewalStarted = Completer<void>();
    final renewal = Completer<String?>();
    final client = ApiClientFactory(
      accessToken: () async => token,
      refreshAccessToken: () async {
        renewals++;
        renewalStarted.complete();
        return token = (await renewal.future)!;
      },
      onUnauthorized: () async {},
    ).create('https://example.invalid');
    addTearDown(() => client.close(force: true));
    final adapter = _Adapter(immediateSuccess: true, statuses: [401, 200]);
    client.dio.httpClientAdapter = adapter;
    final first = client.dio.post<Object>('/update', data: 1, options: options());
    await renewalStarted.future;
    final second = client.dio.post<Object>('/update', data: 1, options: options());
    renewal.complete('fresh');
    expect((await Future.wait([first, second])).map((response) => response.statusCode), [200, 200]);
    expect(adapter.requests, hasLength(2));
    expect(renewals, 1);
  });

  test('normalizing keyed headers does not bypass transport-owned authorization', () async {
    final client = ApiClientFactory(accessToken: () async => null).create('https://example.invalid');
    addTearDown(() => client.close(force: true));
    final adapter = _Adapter(immediateSuccess: true);
    client.dio.httpClientAdapter = adapter;
    await client.dio.post<Object>(
      '/update',
      data: 1,
      options: Options(headers: {'Idempotency-Key': key, 'authorization': 'caller-secret'}),
    );
    expect(adapter.requests.single.headers.keys.map((name) => name.toLowerCase()), isNot(contains('authorization')));
  });

  test('generation change during token acquisition never sends old work with new credentials', () async {
    var generation = 1;
    final started = Completer<void>();
    final token = Completer<String?>();
    final client = ApiClientFactory(
      currentAuthenticationGeneration: () => generation,
      accessToken: () {
        started.complete();
        return token.future;
      },
    ).create('https://example.invalid');
    addTearDown(() => client.close(force: true));
    final adapter = _Adapter(immediateSuccess: true);
    client.dio.httpClientAdapter = adapter;
    final request = client.dio.post<Object>('/update', data: 1, options: options());
    final expectation = expectLater(request, throwsA(isA<DioException>()));
    await started.future;
    generation++;
    token.complete('new-session-token');
    await expectation;
    expect(adapter.requests, isEmpty);
  });
}

ResponseBody _ok([int status = 200]) => ResponseBody.fromString(
  '{}',
  status,
  headers: {
    Headers.contentTypeHeader: ['application/json'],
  },
);

final class _Adapter implements HttpClientAdapter {
  _Adapter({this.failures = 0, this.immediateSuccess = false, this.status = 200, this.statuses});
  final int failures;
  final bool immediateSuccess;
  final int status;
  final List<int>? statuses;
  final started = Completer<void>();
  final response = Completer<ResponseBody>();
  final List<RequestOptions> requests = [];
  final List<String> bodies = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    bodies.add(requestStream == null ? '' : utf8.decode(await requestStream.expand((chunk) => chunk).toList()));
    if (!started.isCompleted) started.complete();
    if (requests.length <= failures) throw DioException.connectionError(requestOptions: options, reason: 'offline');
    if (immediateSuccess) return _ok(statuses?[requests.length - 1] ?? status);
    return await response.future;
  }

  @override
  void close({bool force = false}) {}
}
