import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:api_client_swagger_poc/api_client_swagger_poc.dart';
import 'package:api_runtime/api_runtime.dart';
import 'package:dio/dio.dart';
import 'package:test/test.dart';

void main() {
  test('Freezed DTOs have direct construction and JSON round trips', () {
    const request = ActionExecutionRequest(
      clientOperationId: 'client-operation-1',
      step1ItemId: 'step-1',
      targets: [
        ActionTarget(itemId: 'target-1', expectedVersion: 'v1', inputs: []),
      ],
    );

    final wireJson = jsonDecode(jsonEncode(request.toJson()));

    expect(
      ActionExecutionRequest.fromJson(wireJson as Map<String, Object?>),
      request,
    );
    expect(request.copyWith(step1ItemId: 'step-2').step1ItemId, 'step-2');
  });

  test('injected Dio preserves raw response and per-request options', () async {
    final adapter = _ScriptedAdapter([
      _jsonResponse(
        _step1Page,
        headers: {
          'x-contract': ['raw-response'],
        },
      ),
    ]);
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://example.invalid',
        headers: {'X-Shared': 'from-dio'},
      ),
    )..httpClientAdapter = adapter;
    final client = ApiClient(dio);
    final cancelToken = CancelToken();

    final result = await client.workflows.listStep1Items(
      workflowId: 'inventory',
      acceptLanguage: AcceptLanguage.ja,
      options: RequestOptions(
        path: '',
        cancelToken: cancelToken,
        headers: {'X-Arbitrary': 'from-options'},
      ),
      extras: const {'retry-policy': 'none'},
    );

    expect(result.data.items.single.itemId, 'item-1');
    expect(result.response.statusCode, 200);
    expect(result.response.headers.value('x-contract'), 'raw-response');
    expect(adapter.requests.single.cancelToken, same(cancelToken));
    expect(adapter.requests.single.headers['X-Shared'], 'from-dio');
    expect(adapter.requests.single.headers['X-Arbitrary'], 'from-options');
    expect(adapter.requests.single.headers['Accept-Language'].toString(), 'ja');
    expect(adapter.requests.single.extra['retry-policy'], 'none');
  });

  test('ApiRequestExecutor cancellation reaches the Dio adapter', () async {
    final adapter = _ScriptedAdapter([_waitForCancellation()]);
    final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid'))
      ..httpClientAdapter = adapter;
    final client = ApiClient(dio);
    final transportCancelled = Completer<void>();
    adapter.onCancelled = () => transportCancelled.complete();

    await expectLater(
      ApiRequestExecutor(timeout: const Duration(milliseconds: 10)).execute(
        (cancelToken) => client.workflows.listStep1Items(
          workflowId: 'inventory',
          acceptLanguage: AcceptLanguage.ja,
          options: RequestOptions(path: '', cancelToken: cancelToken),
        ),
      ),
      throwsA(
        isA<ApiTransportException>().having(
          (error) => error.kind,
          'kind',
          ApiTransportFailureKind.timeout,
        ),
      ),
    );
    await expectLater(transportCancelled.future, completes);
    expect(adapter.requests.single.cancelToken, isNotNull);
  });

  test('200 action response decodes to ActionExecutionResult', () async {
    final adapter = _ScriptedAdapter([_jsonResponse(_actionResult)]);
    final client = ApiClient(
      Dio(BaseOptions(baseUrl: 'https://example.invalid'))
        ..httpClientAdapter = adapter,
    );

    final result = await _executeAction(client);

    expect(result.response.statusCode, 200);
    expect(result.data.state, ActionExecutionResultState.completed);
    expect(result.data.itemResults.single.itemId, 'line-1');
  });

  test('202 ActionAccepted remains a generated return-type gap', () async {
    final adapter = _ScriptedAdapter([
      _jsonResponse(_actionAccepted, statusCode: 202),
    ]);
    final client = ApiClient(
      Dio(BaseOptions(baseUrl: 'https://example.invalid'))
        ..httpClientAdapter = adapter,
    );

    await expectLater(_executeAction(client), throwsA(isA<TypeError>()));
    expect(adapter.requests.single.path, contains('/actions/receive'));
  });
}

Future<dynamic> _executeAction(ApiClient client) =>
    client.workflows.executeWorkflowAction(
      workflowId: 'inventory',
      actionId: 'receive',
      acceptLanguage: AcceptLanguage.ja,
      idempotencyKey: 'idempotency-1',
      body: const ActionExecutionRequest(
        clientOperationId: 'client-operation-1',
        step1ItemId: 'step-1',
        targets: [
          ActionTarget(itemId: 'line-1', expectedVersion: 'v1', inputs: []),
        ],
      ),
    );

const _step1Page = <String, Object?>{
  'items': [
    {
      'itemId': 'item-1',
      'version': 'v1',
      'title': 'Item 1',
      'status': 'ready',
      'displayValues': <Object?>[],
    },
  ],
  'hasMore': false,
};

const _actionResult = <String, Object?>{
  'operationId': 'operation-1',
  'clientOperationId': 'client-operation-1',
  'state': 'completed',
  'completedAt': '2026-07-20T00:00:01.000Z',
  'itemResults': [
    {'itemId': 'line-1', 'state': 'completed', 'newVersion': 'v2'},
  ],
};

const _actionAccepted = <String, Object?>{
  'operationId': 'operation-2',
  'clientOperationId': 'client-operation-1',
  'state': 'accepted',
  'acceptedAt': '2026-07-20T00:00:02.000Z',
};

typedef _ResponseFactory =
    Future<ResponseBody> Function(
      RequestOptions options,
      Future<void>? cancelFuture,
    );

_ResponseFactory _jsonResponse(
  Object body, {
  int statusCode = 200,
  Map<String, List<String>> headers = const {},
}) =>
    (_, _) async => ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
        ...headers,
      },
    );

_ResponseFactory _waitForCancellation() => (options, cancelFuture) async {
  await cancelFuture;
  throw DioException(requestOptions: options, type: DioExceptionType.cancel);
};

final class _ScriptedAdapter implements HttpClientAdapter {
  _ScriptedAdapter(this._responses);

  final List<_ResponseFactory> _responses;
  final List<RequestOptions> requests = [];
  var _index = 0;
  void Function()? onCancelled;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    requests.add(options);
    if (cancelFuture != null) {
      unawaited(cancelFuture.then((_) => onCancelled?.call()));
    }
    return _responses[_index++](options, cancelFuture);
  }

  @override
  void close({bool force = false}) {}
}
