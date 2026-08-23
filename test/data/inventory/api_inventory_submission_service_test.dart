import 'dart:convert';

import 'package:api_client_swagger_poc/api_client_swagger_poc.dart';
import 'package:dio/dio.dart';
import 'package:fl_app/data/inventory/api_inventory_submission_service.dart';
import 'package:fl_app/data/inventory/inventory_submission_command_codec.dart';
import 'package:fl_app/data/inventory/offline_inventory_submission_gateway.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/domain/outbox/outbox_sender.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('sends idempotency key, expected versions, quantities, and additional headers', () async {
    late RequestOptions captured;
    final service = _service((options, handler) {
      captured = options;
      _respond(handler, _response(options, 200, _successBody));
    }, additionalHeaders: const {'X-Mock-Error': 'none'});

    final receipt = await service.submit(_command());
    final body = _wireBody(captured);
    final targets = body['targets']! as List<Object?>;

    expect(receipt.submissionId, _serverOperationId);
    expect(captured.headers['Idempotency-Key'], _idempotencyKey);
    expect(captured.headers['X-Mock-Error'], 'none');
    expect(targets, [
      {
        'itemId': 'product-1',
        'expectedVersion': 'v7',
        'inputs': [
          {'fieldId': 'quantity', 'value': 3},
        ],
      },
    ]);
    expect(body, isNot(contains('inputs')));
  });

  test('outbox replay uses the identical transport contract and idempotency key', () async {
    late RequestOptions captured;
    final service = _service((options, handler) {
      captured = options;
      _respond(handler, _response(options, 200, _successBody));
    });
    final sender = InventorySubmissionOutboxSender(remote: service, codec: const InventorySubmissionCommandCodec());

    final result = await sender.send(const InventorySubmissionCommandCodec().encode(_command()));
    final target = (_wireBody(captured)['targets']! as List<Object?>).single;

    expect(result.outcome, OutboxSendOutcome.success);
    expect(captured.headers['Idempotency-Key'], _idempotencyKey);
    expect(target, {
      'itemId': 'product-1',
      'expectedVersion': 'v7',
      'inputs': [
        {'fieldId': 'quantity', 'value': 3},
      ],
    });
  });

  test('maps version and pessimistic lock conflicts separately', () async {
    final version = _service(_httpError(409, _errorBody('version.conflict', retryable: false)));
    final locked = _service(_httpError(409, _errorBody('pessimistic_lock.conflict', retryable: true)));

    await expectLater(
      version.submit(_command()),
      throwsA(
        isA<InventoryRemoteSubmissionException>()
            .having((error) => error.outcome, 'outcome', OutboxSendOutcome.dataConflict)
            .having((error) => error.failureKind, 'kind', InventorySubmissionFailureKind.conflict),
      ),
    );
    await expectLater(
      locked.submit(_command()),
      throwsA(
        isA<InventoryRemoteSubmissionException>()
            .having((error) => error.outcome, 'outcome', OutboxSendOutcome.lockConflict)
            .having((error) => error.code, 'code', 'pessimistic_lock.conflict'),
      ),
    );
  });

  test('normalizes field validation without exposing generated models', () async {
    final service = _service(
      _httpError(422, {
        ..._errorBody('validation.failed', retryable: false),
        'fieldErrors': [
          {
            'targetItemId': 'product-1',
            'fieldId': 'quantity',
            'code': 'quantity.out_of_range',
            'parameters': [
              {'name': 'maximum', 'value': '999'},
            ],
          },
        ],
      }),
    );

    await expectLater(
      service.submit(_command()),
      throwsA(
        isA<InventoryRemoteSubmissionException>()
            .having((error) => error.failureKind, 'kind', InventorySubmissionFailureKind.invalidRequest)
            .having((error) => error.fieldErrors.single.targetItemId, 'target item', 'product-1')
            .having((error) => error.fieldErrors.single.fieldId, 'field', 'quantity')
            .having((error) => error.fieldErrors.single.code, 'code', 'quantity.out_of_range')
            .having((error) => error.fieldErrors.single.parameters, 'parameters', {'maximum': '999'}),
      ),
    );
  });

  test('classifies authentication and retryable HTTP failures', () async {
    final cases = <(int, InventorySubmissionFailureKind, OutboxSendOutcome)>[
      (401, InventorySubmissionFailureKind.unauthorized, OutboxSendOutcome.permanentFailure),
      (403, InventorySubmissionFailureKind.forbidden, OutboxSendOutcome.permanentFailure),
      (429, InventorySubmissionFailureKind.rateLimited, OutboxSendOutcome.transientFailure),
      (503, InventorySubmissionFailureKind.serviceUnavailable, OutboxSendOutcome.transientFailure),
    ];

    for (final (status, kind, outcome) in cases) {
      final service = _service(_httpError(status, _errorBody('error.$status', retryable: status >= 429)));
      await expectLater(
        service.submit(_command()),
        throwsA(
          isA<InventoryRemoteSubmissionException>()
              .having((error) => error.failureKind, 'kind', kind)
              .having((error) => error.outcome, 'outcome', outcome),
        ),
      );
    }
  });

  test('classifies timeout, connection, and cancellation independently', () async {
    final cases = <(DioExceptionType, InventorySubmissionFailureKind, OutboxSendOutcome)>[
      (DioExceptionType.receiveTimeout, InventorySubmissionFailureKind.timeout, OutboxSendOutcome.transientFailure),
      (DioExceptionType.connectionError, InventorySubmissionFailureKind.connection, OutboxSendOutcome.transientFailure),
      (DioExceptionType.cancel, InventorySubmissionFailureKind.cancelled, OutboxSendOutcome.permanentFailure),
    ];

    for (final (type, kind, outcome) in cases) {
      final service = _service((options, handler) {
        handler.reject(DioException(requestOptions: options, type: type));
      });
      await expectLater(
        service.submit(_command()),
        throwsA(
          isA<InventoryRemoteSubmissionException>()
              .having((error) => error.failureKind, 'kind', kind)
              .having((error) => error.outcome, 'outcome', outcome),
        ),
      );
    }
  });

  test('bounds a request even when the transport never responds', () async {
    final service = _service((options, handler) {}, requestTimeout: const Duration(milliseconds: 1));

    await expectLater(
      service.submit(_command()),
      throwsA(
        isA<InventoryRemoteSubmissionException>()
            .having((error) => error.failureKind, 'kind', InventorySubmissionFailureKind.timeout)
            .having((error) => error.outcome, 'outcome', OutboxSendOutcome.transientFailure),
      ),
    );
  });

  test('keeps non-transport request failures classified as serialization', () async {
    final service = _service((options, handler) => _respond(handler, _response(options, 200, const {})));

    await expectLater(
      service.submit(_command()),
      throwsA(
        isA<InventoryRemoteSubmissionException>()
            .having((error) => error.failureKind, 'kind', InventorySubmissionFailureKind.incompatibleContract)
            .having((error) => error.code, 'code', 'request.serialization_failed'),
      ),
    );
  });

  test('polls an accepted action until the operation is completed', () async {
    var operationPolls = 0;
    final service = _service((options, handler) {
      if (options.method == 'POST') {
        _respond(
          handler,
          _response(options, 202, {
            'operationId': _serverOperationId,
            'clientOperationId': _clientOperationId,
            'state': 'accepted',
            'acceptedAt': '2026-07-20T00:00:00Z',
          }),
        );
        return;
      }
      operationPolls++;
      _respond(
        handler,
        _response(options, 200, {
          'operationId': _serverOperationId,
          'clientOperationId': _clientOperationId,
          'state': operationPolls == 1 ? 'processing' : 'completed',
          'updatedAt': '2026-07-20T00:00:00Z',
          if (operationPolls > 1) 'result': _successBody,
        }),
      );
    });

    expect((await service.submit(_command())).submissionId, _serverOperationId);
    expect(operationPolls, 2);
  });

  test('does not confirm an accepted action while operation resolution stays pending', () async {
    final service = _service((options, handler) {
      _respond(
        handler,
        _response(
          options,
          options.method == 'POST' ? 202 : 200,
          options.method == 'POST'
              ? {
                  'operationId': _serverOperationId,
                  'clientOperationId': _clientOperationId,
                  'state': 'accepted',
                  'acceptedAt': '2026-07-20T00:00:00Z',
                }
              : {
                  'operationId': _serverOperationId,
                  'clientOperationId': _clientOperationId,
                  'state': 'processing',
                  'updatedAt': '2026-07-20T00:00:00Z',
                },
        ),
      );
    }, maxPollAttempts: 2);

    await expectLater(
      service.submit(_command()),
      throwsA(
        isA<InventoryRemoteSubmissionException>()
            .having((error) => error.outcome, 'outcome', OutboxSendOutcome.transientFailure)
            .having((error) => error.code, 'code', 'operation.poll_timeout'),
      ),
    );
  });

  test('bounds accepted-action polling by a whole-operation deadline', () async {
    final service = _service(
      (options, handler) {
        _respond(
          handler,
          _response(
            options,
            options.method == 'POST' ? 202 : 200,
            options.method == 'POST'
                ? {
                    'operationId': _serverOperationId,
                    'clientOperationId': _clientOperationId,
                    'state': 'accepted',
                    'acceptedAt': '2026-07-20T00:00:00Z',
                  }
                : {
                    'operationId': _serverOperationId,
                    'clientOperationId': _clientOperationId,
                    'state': 'processing',
                    'updatedAt': '2026-07-20T00:00:00Z',
                  },
          ),
        );
      },
      pollInterval: const Duration(hours: 1),
      operationTimeout: const Duration(milliseconds: 5),
    );

    await expectLater(
      service.submit(_command()),
      throwsA(
        isA<InventoryRemoteSubmissionException>()
            .having((error) => error.failureKind, 'kind', InventorySubmissionFailureKind.timeout)
            .having((error) => error.code, 'code', 'network.timeout'),
      ),
    );
  });

  test('surfaces a failed asynchronous operation instead of confirming it', () async {
    final service = _service((options, handler) {
      _respond(
        handler,
        _response(
          options,
          options.method == 'POST' ? 202 : 200,
          options.method == 'POST'
              ? {
                  'operationId': _serverOperationId,
                  'clientOperationId': _clientOperationId,
                  'state': 'accepted',
                  'acceptedAt': '2026-07-20T00:00:00Z',
                }
              : {
                  'operationId': _serverOperationId,
                  'clientOperationId': _clientOperationId,
                  'state': 'failed',
                  'updatedAt': '2026-07-20T00:00:00Z',
                  'error': _errorBody('inventory.rejected', retryable: false),
                },
        ),
      );
    });

    await expectLater(
      service.submit(_command()),
      throwsA(
        isA<InventoryRemoteSubmissionException>()
            .having((error) => error.outcome, 'outcome', OutboxSendOutcome.permanentFailure)
            .having((error) => error.code, 'code', 'inventory.rejected'),
      ),
    );
  });

  test('does not report a failed 200 action result as confirmed', () async {
    final service = _service((options, handler) {
      _respond(
        handler,
        _response(options, 200, {
          ..._successBody,
          'state': 'failed',
          'itemResults': [
            {'itemId': 'product-1', 'state': 'failed', 'errorCode': 'inventory.rejected'},
          ],
        }),
      );
    });

    await expectLater(
      service.submit(_command()),
      throwsA(
        isA<InventoryRemoteSubmissionException>()
            .having((error) => error.outcome, 'outcome', OutboxSendOutcome.permanentFailure)
            .having((error) => error.code, 'code', 'inventory.rejected'),
      ),
    );
  });

  test('does not report a completed action with a failed item as confirmed', () async {
    final service = _service((options, handler) {
      _respond(
        handler,
        _response(options, 200, {
          ..._successBody,
          'itemResults': [
            {'itemId': 'product-1', 'state': 'failed', 'errorCode': 'inventory.rejected'},
          ],
        }),
      );
    });

    await expectLater(
      service.submit(_command()),
      throwsA(
        isA<InventoryRemoteSubmissionException>()
            .having((error) => error.outcome, 'outcome', OutboxSendOutcome.permanentFailure)
            .having((error) => error.code, 'code', 'inventory.rejected'),
      ),
    );
  });

  test('rejects result item coverage that does not exactly match submitted targets', () async {
    final service = _service((options, handler) {
      _respond(handler, _response(options, 200, {..._successBody, 'itemResults': <Object?>[]}));
    });

    await expectLater(
      service.submit(_command()),
      throwsA(
        isA<InventoryRemoteSubmissionException>()
            .having((error) => error.failureKind, 'kind', InventorySubmissionFailureKind.incompatibleContract)
            .having((error) => error.code, 'code', 'response.items_invalid'),
      ),
    );
  });

  test('additional headers cannot override the idempotency contract', () {
    expect(
      () => ApiInventorySubmissionService(
        api: WorkflowsClient(Dio()),
        operationsApi: OperationsClient(Dio()),
        acceptLanguage: 'ja',
        additionalHeaders: const {'idempotency-key': 'different'},
      ),
      throwsArgumentError,
    );
  });
}

ApiInventorySubmissionService _service(
  void Function(RequestOptions, RequestInterceptorHandler) onRequest, {
  Map<String, dynamic> additionalHeaders = const {},
  int maxPollAttempts = 120,
  Duration requestTimeout = const Duration(seconds: 30),
  Duration operationTimeout = const Duration(minutes: 2),
  Duration pollInterval = Duration.zero,
}) {
  final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid'));
  dio.interceptors.add(InterceptorsWrapper(onRequest: onRequest));
  return ApiInventorySubmissionService(
    api: WorkflowsClient(dio),
    operationsApi: OperationsClient(dio),
    acceptLanguage: 'ja',
    additionalHeaders: additionalHeaders,
    requestTimeout: requestTimeout,
    operationTimeout: operationTimeout,
    pollInterval: pollInterval,
    maxPollAttempts: maxPollAttempts,
  );
}

void Function(RequestOptions, RequestInterceptorHandler) _httpError(int status, Map<String, Object?> body) =>
    (options, handler) => handler.reject(
      DioException(
        requestOptions: options,
        response: _response(options, status, body),
        type: DioExceptionType.badResponse,
      ),
    );

Response<Object?> _response(RequestOptions options, int status, Map<String, Object?> body) =>
    Response<Object?>(requestOptions: options, statusCode: status, data: body);

void _respond(RequestInterceptorHandler handler, Response<Object?> response) {
  if (!response.requestOptions.validateStatus(response.statusCode)) {
    handler.reject(
      DioException(requestOptions: response.requestOptions, response: response, type: DioExceptionType.badResponse),
    );
    return;
  }
  handler.resolve(response);
}

Map<String, Object?> _wireBody(RequestOptions options) =>
    Map<String, Object?>.from(jsonDecode(jsonEncode(options.data)) as Map);

Map<String, Object?> _errorBody(String code, {required bool retryable}) => {
  'errorId': '00000000-0000-4000-8000-000000000003',
  'code': code,
  'parameters': <Object?>[],
  'retryable': retryable,
};

InventorySubmissionCommand _command() => InventorySubmissionCommand(
  request: InventorySubmissionRequest(
    operationId: _clientOperationId,
    shelfId: 'shelf-1',
    lines: [const InventorySubmissionLine(productId: 'product-1', expectedVersion: 'v7', quantity: 3)],
  ),
  userId: 'user-1',
  workflowId: 'inventory',
  actionId: 'confirm',
  configurationVersion: 'config-1',
  actionContractVersion: 'inventory-v1',
  idempotencyKey: _idempotencyKey,
  retryPolicyId: 'standard',
  createdAt: DateTime.utc(2026, 7, 20),
);

const _clientOperationId = '10000000-0000-4000-8000-000000000001';
const _serverOperationId = '00000000-0000-4000-8000-000000000001';
const _idempotencyKey = '01901901-9019-7019-8019-019019019019';
const _successBody = <String, Object?>{
  'operationId': _serverOperationId,
  'clientOperationId': _clientOperationId,
  'state': 'completed',
  'completedAt': '2026-07-20T00:00:00Z',
  'itemResults': <Object?>[
    {'itemId': 'product-1', 'state': 'completed', 'newVersion': 'v8'},
  ],
};
