import 'dart:async';

import 'package:api_client/api_client.dart';
import 'package:dio/dio.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/infrastructure/api/api_runtime.dart';
import 'package:fl_app/infrastructure/inventory/inventory_remote_submission_service.dart';

/// Generated-client adapter for foreground inventory submission.
final class ApiInventorySubmissionService implements InventoryRemoteSubmissionService {
  /// Composes foreground submission and bounded completion polling.
  factory ApiInventorySubmissionService({
    required WorkflowsClient api,
    required OperationsClient operationsApi,
    required String acceptLanguage,
    Map<String, dynamic> additionalHeaders = const {},
    Duration requestTimeout = const Duration(seconds: 30),
    Duration operationTimeout = const Duration(minutes: 2),
    Duration pollInterval = const Duration(milliseconds: 250),
    int maxPollAttempts = 120,
  }) {
    if (requestTimeout <= Duration.zero) {
      throw ArgumentError.value(requestTimeout, 'requestTimeout', 'must be positive');
    }
    if (operationTimeout <= Duration.zero) {
      throw ArgumentError.value(operationTimeout, 'operationTimeout', 'must be positive');
    }
    if (pollInterval < Duration.zero) {
      throw ArgumentError.value(pollInterval, 'pollInterval', 'must not be negative');
    }
    if (maxPollAttempts < 1) {
      throw ArgumentError.value(maxPollAttempts, 'maxPollAttempts', 'must be positive');
    }
    return ApiInventorySubmissionService._(
      api,
      operationsApi,
      acceptLanguage,
      ApiAdditionalHeaders(
        additionalHeaders,
        reservedNames: const {'accept-language', 'idempotency-key', 'x-request-id'},
      ).values,
      ApiRequestExecutor(timeout: requestTimeout),
      operationTimeout,
      pollInterval,
      maxPollAttempts,
    );
  }

  const ApiInventorySubmissionService._(
    this._api,
    this._operationsApi,
    this._acceptLanguage,
    this._additionalHeaders,
    this._requestExecutor,
    this._operationTimeout,
    this._pollInterval,
    this._maxPollAttempts,
  );

  final WorkflowsClient _api;
  final OperationsClient _operationsApi;
  final String _acceptLanguage;
  final Map<String, dynamic> _additionalHeaders;
  final ApiRequestExecutor _requestExecutor;
  final Duration _operationTimeout;
  final Duration _pollInterval;
  final int _maxPollAttempts;

  @override
  Future<InventorySubmissionReceipt> submit(
    InventorySubmissionCommand command, {
    InventorySubmissionCancellation? cancellation,
  }) async {
    final parent = cancellation == null
        ? null
        : ApiRequestCancellation(isCancelled: () => cancellation.isCancelled, addListener: cancellation.addListener);
    final operationCancellation = ApiRequestCancellationScope(parent: parent, timeout: _operationTimeout);
    try {
      return await _submit(command, operationCancellation);
    } finally {
      operationCancellation.dispose();
    }
  }

  Future<InventorySubmissionReceipt> _submit(
    InventorySubmissionCommand command,
    ApiRequestCancellationScope operationCancellation,
  ) async {
    try {
      final response = await _requestWithTimeout(
        (cancelToken) => _api.executeWorkflowAction(
          workflowId: command.workflowId,
          actionId: command.actionId,
          acceptLanguage: AcceptLanguage.fromJson(_acceptLanguage),
          idempotencyKey: command.idempotencyKey,
          xRequestId: command.request.operationId,
          body: _request(command),
          options: RequestOptions(
            cancelToken: cancelToken,
            headers: _additionalHeaders,
            validateStatus: (status) => status == 200,
          ),
        ),
        cancellation: operationCancellation.cancellation,
      );
      final result = response.data;
      return _receiptFromResult(result, command);
    } on InventoryRemoteSubmissionException {
      rethrow;
    } on ApiTransportException catch (error) {
      if (error.statusCode == 202) {
        final accepted = _deserializeAccepted(error.responseBody);
        if (accepted != null && accepted.clientOperationId == command.request.operationId) {
          try {
            return await _waitForCompletion(accepted, command, operationCancellation);
          } on InventoryRemoteSubmissionException {
            rethrow;
          } on ApiTransportException catch (pollError) {
            throw _normalizeTransport(_asDeadlineTimeout(pollError, operationCancellation));
          }
        }
        throw const InventoryRemoteSubmissionException(
          disposition: InventorySubmissionDisposition.permanentFailure,
          failureKind: InventorySubmissionFailureKind.incompatibleContract,
          code: 'response.accepted_invalid',
        );
      }
      throw _normalizeTransport(_asDeadlineTimeout(error, operationCancellation));
    } on Object {
      throw const InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.permanentFailure,
        failureKind: InventorySubmissionFailureKind.incompatibleContract,
        code: 'request.serialization_failed',
      );
    }
  }

  Future<InventorySubmissionReceipt> _waitForCompletion(
    ActionAccepted accepted,
    InventorySubmissionCommand command,
    ApiRequestCancellationScope operationCancellation,
  ) async {
    for (var attempt = 0; attempt < _maxPollAttempts; attempt++) {
      if (attempt > 0 && _pollInterval > Duration.zero) {
        await _cancellableDelay(_pollInterval, operationCancellation.cancellation);
      }
      final response = await _requestWithTimeout(
        (cancelToken) => _operationsApi.getOperation(
          operationId: accepted.operationId,
          acceptLanguage: AcceptLanguage.fromJson(_acceptLanguage),
          xRequestId: command.request.operationId,
          options: RequestOptions(cancelToken: cancelToken, headers: _additionalHeaders),
        ),
        cancellation: operationCancellation.cancellation,
      );
      final operation = response.data;
      if (operation.operationId != accepted.operationId || operation.clientOperationId != command.request.operationId) {
        throw const InventoryRemoteSubmissionException(
          disposition: InventorySubmissionDisposition.permanentFailure,
          failureKind: InventorySubmissionFailureKind.incompatibleContract,
          code: 'response.operation_invalid',
        );
      }
      if (operation.state == OperationStatusState.completed) {
        final receipt = _receiptFromResult(operation.result, command);
        if (receipt.submissionId != accepted.operationId) {
          throw const InventoryRemoteSubmissionException(
            disposition: InventorySubmissionDisposition.permanentFailure,
            failureKind: InventorySubmissionFailureKind.incompatibleContract,
            code: 'response.operation_invalid',
          );
        }
        return receipt;
      }
      if (operation.state == OperationStatusState.failed) {
        final error = operation.error;
        throw InventoryRemoteSubmissionException(
          disposition: error?.retryable == true
              ? InventorySubmissionDisposition.transientFailure
              : InventorySubmissionDisposition.permanentFailure,
          failureKind: error?.retryable == true
              ? InventorySubmissionFailureKind.serviceUnavailable
              : InventorySubmissionFailureKind.invalidRequest,
          code: error?.code ?? 'action.failed',
        );
      }
    }
    throw const InventoryRemoteSubmissionException(
      disposition: InventorySubmissionDisposition.transientFailure,
      failureKind: InventorySubmissionFailureKind.timeout,
      code: 'operation.poll_timeout',
    );
  }

  InventorySubmissionReceipt _receiptFromResult(ActionExecutionResult? result, InventorySubmissionCommand command) {
    if (result == null || result.clientOperationId != command.request.operationId) {
      throw const InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.permanentFailure,
        failureKind: InventorySubmissionFailureKind.incompatibleContract,
        code: 'response.invalid',
      );
    }

    final expectedIds = command.request.lines.map((line) => line.productId).toSet();
    final actualIds = result.itemResults.map((item) => item.itemId).toSet();
    if (expectedIds.length != command.request.lines.length ||
        result.itemResults.length != expectedIds.length ||
        actualIds.length != result.itemResults.length ||
        !actualIds.containsAll(expectedIds)) {
      throw const InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.permanentFailure,
        failureKind: InventorySubmissionFailureKind.incompatibleContract,
        code: 'response.items_invalid',
      );
    }

    final failedItem = result.itemResults.where((item) => item.state == ActionItemResultState.failed).firstOrNull;
    if (result.state != ActionExecutionResultState.completed || failedItem != null) {
      throw InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.permanentFailure,
        failureKind: InventorySubmissionFailureKind.invalidRequest,
        code:
            failedItem?.errorCode ??
            result.itemResults.where((item) => item.errorCode != null).firstOrNull?.errorCode ??
            'action.failed',
      );
    }
    return InventorySubmissionReceipt(submissionId: result.operationId);
  }

  Future<T> _requestWithTimeout<T>(ApiRequest<T> request, {required ApiRequestCancellation cancellation}) async {
    return _requestExecutor.execute(request, cancellation: cancellation);
  }

  ApiTransportException _asDeadlineTimeout(
    ApiTransportException error,
    ApiRequestCancellationScope operationCancellation,
  ) => operationCancellation.timedOut ? const ApiTransportException(ApiTransportFailureKind.timeout) : error;

  ActionExecutionRequest _request(InventorySubmissionCommand command) => ActionExecutionRequest(
    clientOperationId: command.request.operationId,
    step1ItemId: command.request.shelfId,
    targets: [
      for (final line in command.request.lines)
        ActionTarget(
          itemId: line.productId,
          expectedVersion: line.expectedVersion,
          inputs: [ActionInput(fieldId: 'quantity', value: line.quantity)],
        ),
    ],
  );

  InventoryRemoteSubmissionException _normalizeTransport(ApiTransportException error) {
    final status = error.statusCode;
    if (status != null) return _normalizeStatus(status, error.responseBody);

    return switch (error.kind) {
      ApiTransportFailureKind.cancelled => const InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.permanentFailure,
        failureKind: InventorySubmissionFailureKind.cancelled,
        code: 'request.cancelled',
      ),
      ApiTransportFailureKind.timeout => const InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.transientFailure,
        failureKind: InventorySubmissionFailureKind.timeout,
        code: 'network.timeout',
      ),
      ApiTransportFailureKind.connection => const InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.transientFailure,
        failureKind: InventorySubmissionFailureKind.connection,
        code: 'network.connection',
      ),
      ApiTransportFailureKind.badCertificate => const InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.permanentFailure,
        failureKind: InventorySubmissionFailureKind.connection,
        code: 'network.bad_certificate',
      ),
      ApiTransportFailureKind.httpResponse ||
      ApiTransportFailureKind.unknown => const InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.permanentFailure,
        failureKind: InventorySubmissionFailureKind.incompatibleContract,
        code: 'response.unreadable',
      ),
    };
  }

  InventoryRemoteSubmissionException _normalizeStatus(int status, Object? body) {
    if (status == 422) {
      final validation = _deserializeValidation(body);
      return InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.permanentFailure,
        failureKind: InventorySubmissionFailureKind.invalidRequest,
        code: validation?.code ?? 'validation.failed',
        fieldErrors: _fieldErrors(validation),
      );
    }

    final error = _deserializeError(body);
    final code = error?.code ?? 'http.$status';
    return switch (status) {
      400 => InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.permanentFailure,
        failureKind: InventorySubmissionFailureKind.invalidRequest,
        code: code,
      ),
      401 => InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.permanentFailure,
        failureKind: InventorySubmissionFailureKind.unauthorized,
        code: code,
      ),
      403 => InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.permanentFailure,
        failureKind: InventorySubmissionFailureKind.forbidden,
        code: code,
      ),
      404 => InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.permanentFailure,
        failureKind: InventorySubmissionFailureKind.invalidRequest,
        code: code,
      ),
      409 => InventoryRemoteSubmissionException(
        disposition: code == 'pessimistic_lock.conflict'
            ? InventorySubmissionDisposition.lockConflict
            : InventorySubmissionDisposition.dataConflict,
        failureKind: InventorySubmissionFailureKind.conflict,
        code: code,
      ),
      410 => InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.permanentFailure,
        failureKind: InventorySubmissionFailureKind.expiredOperation,
        code: code,
      ),
      408 => InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.transientFailure,
        failureKind: InventorySubmissionFailureKind.timeout,
        code: code,
      ),
      429 => InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.transientFailure,
        failureKind: InventorySubmissionFailureKind.rateLimited,
        code: code,
      ),
      500 || 502 || 503 || 504 => InventoryRemoteSubmissionException(
        disposition: InventorySubmissionDisposition.transientFailure,
        failureKind: InventorySubmissionFailureKind.serviceUnavailable,
        code: code,
      ),
      _ => InventoryRemoteSubmissionException(
        disposition: status >= 500
            ? InventorySubmissionDisposition.transientFailure
            : InventorySubmissionDisposition.permanentFailure,
        failureKind: status >= 500
            ? InventorySubmissionFailureKind.serviceUnavailable
            : InventorySubmissionFailureKind.incompatibleContract,
        code: code,
      ),
    };
  }

  ActionAccepted? _deserializeAccepted(Object? value) {
    if (value is ActionAccepted) return value;
    final json = _jsonObject(value);
    if (json == null) return null;
    try {
      return ActionAccepted.fromJson(json);
    } on Object {
      return null;
    }
  }

  ErrorResponse? _deserializeError(Object? value) {
    if (value is ErrorResponse) return value;
    final json = _jsonObject(value);
    if (json == null) return null;
    try {
      return ErrorResponse.fromJson(json);
    } on Object {
      return null;
    }
  }

  ValidationErrorResponse? _deserializeValidation(Object? value) {
    if (value is ValidationErrorResponse) return value;
    final json = _jsonObject(value);
    if (json == null) return null;
    try {
      return ValidationErrorResponse.fromJson(json);
    } on Object {
      return null;
    }
  }

  List<InventorySubmissionFieldError> _fieldErrors(ValidationErrorResponse? validation) {
    if (validation == null) return const [];
    return [
      for (final field in validation.fieldErrors)
        InventorySubmissionFieldError(
          targetItemId: field.targetItemId,
          fieldId: field.fieldId,
          code: field.code,
          parameters: {for (final parameter in field.parameters) parameter.name: parameter.value},
        ),
    ];
  }
}

Map<String, Object?>? _jsonObject(Object? value) => value is Map ? Map<String, Object?>.from(value) : null;

Future<void> _cancellableDelay(Duration delay, ApiRequestCancellation cancellation) {
  if (cancellation.isCancelled) {
    return Future<void>.error(const ApiTransportException(ApiTransportFailureKind.cancelled));
  }
  final completer = Completer<void>();
  late final ApiCancellationListenerRemoval removeListener;
  Timer? timer;
  removeListener = cancellation.addListener(() {
    timer?.cancel();
    if (!completer.isCompleted) {
      completer.completeError(const ApiTransportException(ApiTransportFailureKind.cancelled));
    }
  });
  if (!completer.isCompleted) {
    timer = Timer(delay, completer.complete);
  }
  return completer.future.whenComplete(removeListener);
}
