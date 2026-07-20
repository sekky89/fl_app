import 'package:api_client/api_client.dart';
import 'package:dio/dio.dart';
import 'package:fl_app/data/inventory/offline_inventory_submission_gateway.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/domain/outbox/outbox_sender.dart';

/// Generated-client adapter shared by foreground submission and outbox replay.
final class ApiInventorySubmissionService implements InventoryRemoteSubmissionService {
  factory ApiInventorySubmissionService({
    required WorkflowsApi api,
    required OperationsApi operationsApi,
    required String acceptLanguage,
    Map<String, dynamic> additionalHeaders = const {},
    Duration requestTimeout = const Duration(seconds: 30),
    Duration pollInterval = const Duration(milliseconds: 250),
    int maxPollAttempts = 120,
  }) {
    if (requestTimeout <= Duration.zero) {
      throw ArgumentError.value(requestTimeout, 'requestTimeout', 'must be positive');
    }
    if (pollInterval < Duration.zero) {
      throw ArgumentError.value(pollInterval, 'pollInterval', 'must not be negative');
    }
    if (maxPollAttempts < 1) {
      throw ArgumentError.value(maxPollAttempts, 'maxPollAttempts', 'must be positive');
    }
    for (final header in additionalHeaders.keys) {
      if (_reservedHeaders.contains(header.toLowerCase())) {
        throw ArgumentError.value(header, 'additionalHeaders', 'must not override a transport-owned header');
      }
    }
    return ApiInventorySubmissionService._(
      api,
      operationsApi,
      acceptLanguage,
      Map.unmodifiable(additionalHeaders),
      requestTimeout,
      pollInterval,
      maxPollAttempts,
    );
  }

  const ApiInventorySubmissionService._(
    this._api,
    this._operationsApi,
    this._acceptLanguage,
    this._additionalHeaders,
    this._requestTimeout,
    this._pollInterval,
    this._maxPollAttempts,
  );

  final WorkflowsApi _api;
  final OperationsApi _operationsApi;
  final String _acceptLanguage;
  final Map<String, dynamic> _additionalHeaders;
  final Duration _requestTimeout;
  final Duration _pollInterval;
  final int _maxPollAttempts;

  @override
  Future<InventorySubmissionReceipt> submit(InventorySubmissionCommand command) async {
    try {
      final response = await _requestWithTimeout(
        (cancelToken) => _api.executeWorkflowAction(
          workflowId: command.workflowId,
          actionId: command.actionId,
          acceptLanguage: _acceptLanguage,
          idempotencyKey: command.idempotencyKey,
          xRequestId: command.request.operationId,
          cancelToken: cancelToken,
          headers: _additionalHeaders,
          actionExecutionRequest: _request(command),
        ),
      );
      final result = response.data;
      return _receiptFromResult(result, command);
    } on InventoryRemoteSubmissionException {
      rethrow;
    } on DioException catch (error) {
      if (error.response?.statusCode == 202) {
        final accepted = _deserializeAccepted(error.response?.data);
        if (accepted != null && accepted.clientOperationId == command.request.operationId) {
          try {
            return await _waitForCompletion(accepted, command);
          } on InventoryRemoteSubmissionException {
            rethrow;
          } on DioException catch (pollError) {
            throw _normalizeDio(pollError);
          }
        }
        throw const InventoryRemoteSubmissionException(
          outcome: OutboxSendOutcome.permanentFailure,
          failureKind: InventorySubmissionFailureKind.incompatibleContract,
          code: 'response.accepted_invalid',
        );
      }
      throw _normalizeDio(error);
    } on Object {
      throw const InventoryRemoteSubmissionException(
        outcome: OutboxSendOutcome.permanentFailure,
        failureKind: InventorySubmissionFailureKind.incompatibleContract,
        code: 'request.serialization_failed',
      );
    }
  }

  Future<InventorySubmissionReceipt> _waitForCompletion(
    ActionAccepted accepted,
    InventorySubmissionCommand command,
  ) async {
    for (var attempt = 0; attempt < _maxPollAttempts; attempt++) {
      if (attempt > 0 && _pollInterval > Duration.zero) {
        await Future<void>.delayed(_pollInterval);
      }
      final response = await _requestWithTimeout(
        (cancelToken) => _operationsApi.getOperation(
          operationId: accepted.operationId,
          acceptLanguage: _acceptLanguage,
          xRequestId: command.request.operationId,
          cancelToken: cancelToken,
          headers: _additionalHeaders,
        ),
      );
      final operation = response.data;
      if (operation == null ||
          operation.operationId != accepted.operationId ||
          operation.clientOperationId != command.request.operationId) {
        throw const InventoryRemoteSubmissionException(
          outcome: OutboxSendOutcome.permanentFailure,
          failureKind: InventorySubmissionFailureKind.incompatibleContract,
          code: 'response.operation_invalid',
        );
      }
      if (operation.state == OperationStatusStateEnum.completed) {
        final receipt = _receiptFromResult(operation.result, command);
        if (receipt.submissionId != accepted.operationId) {
          throw const InventoryRemoteSubmissionException(
            outcome: OutboxSendOutcome.permanentFailure,
            failureKind: InventorySubmissionFailureKind.incompatibleContract,
            code: 'response.operation_invalid',
          );
        }
        return receipt;
      }
      if (operation.state == OperationStatusStateEnum.failed) {
        final error = operation.error;
        throw InventoryRemoteSubmissionException(
          outcome: error?.retryable == true ? OutboxSendOutcome.transientFailure : OutboxSendOutcome.permanentFailure,
          failureKind: error?.retryable == true
              ? InventorySubmissionFailureKind.serviceUnavailable
              : InventorySubmissionFailureKind.invalidRequest,
          code: error?.code ?? 'action.failed',
        );
      }
    }
    throw const InventoryRemoteSubmissionException(
      outcome: OutboxSendOutcome.transientFailure,
      failureKind: InventorySubmissionFailureKind.timeout,
      code: 'operation.poll_timeout',
    );
  }

  InventorySubmissionReceipt _receiptFromResult(ActionExecutionResult? result, InventorySubmissionCommand command) {
    if (result == null || result.clientOperationId != command.request.operationId) {
      throw const InventoryRemoteSubmissionException(
        outcome: OutboxSendOutcome.permanentFailure,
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
        outcome: OutboxSendOutcome.permanentFailure,
        failureKind: InventorySubmissionFailureKind.incompatibleContract,
        code: 'response.items_invalid',
      );
    }

    final failedItem = result.itemResults.where((item) => item.state == ActionItemResultStateEnum.failed).firstOrNull;
    if (result.state != ActionExecutionResultStateEnum.completed || failedItem != null) {
      throw InventoryRemoteSubmissionException(
        outcome: OutboxSendOutcome.permanentFailure,
        failureKind: InventorySubmissionFailureKind.invalidRequest,
        code:
            failedItem?.errorCode ??
            result.itemResults.where((item) => item.errorCode != null).firstOrNull?.errorCode ??
            'action.failed',
      );
    }
    return InventorySubmissionReceipt(submissionId: result.operationId);
  }

  Future<T> _requestWithTimeout<T>(Future<T> Function(CancelToken cancelToken) request) async {
    final cancelToken = CancelToken();
    return request(cancelToken).timeout(
      _requestTimeout,
      onTimeout: () {
        cancelToken.cancel('request timeout');
        throw const InventoryRemoteSubmissionException(
          outcome: OutboxSendOutcome.transientFailure,
          failureKind: InventorySubmissionFailureKind.timeout,
          code: 'network.timeout',
        );
      },
    );
  }

  ActionExecutionRequest _request(InventorySubmissionCommand command) => ActionExecutionRequest(
    (builder) => builder
      ..clientOperationId = command.request.operationId
      ..step1ItemId = command.request.shelfId
      ..targets.addAll(
        command.request.lines.map(
          (line) => ActionTarget(
            (target) => target
              ..itemId = line.productId
              ..expectedVersion = line.expectedVersion
              ..inputs.add(
                ActionInput(
                  (input) => input
                    ..fieldId = 'quantity'
                    ..value.replace(_quantityValue(line.quantity)),
                ),
              ),
          ),
        ),
      ),
  );

  ActionInputValue _quantityValue(int quantity) =>
      standardSerializers.deserializeWith(ActionInputValue.serializer, quantity)!;

  InventoryRemoteSubmissionException _normalizeDio(DioException error) {
    final response = error.response;
    final status = response?.statusCode;
    if (status != null) return _normalizeStatus(status, response?.data);

    return switch (error.type) {
      DioExceptionType.cancel => const InventoryRemoteSubmissionException(
        outcome: OutboxSendOutcome.permanentFailure,
        failureKind: InventorySubmissionFailureKind.cancelled,
        code: 'request.cancelled',
      ),
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.transformTimeout => const InventoryRemoteSubmissionException(
        outcome: OutboxSendOutcome.transientFailure,
        failureKind: InventorySubmissionFailureKind.timeout,
        code: 'network.timeout',
      ),
      DioExceptionType.connectionError => const InventoryRemoteSubmissionException(
        outcome: OutboxSendOutcome.transientFailure,
        failureKind: InventorySubmissionFailureKind.connection,
        code: 'network.connection',
      ),
      DioExceptionType.badCertificate => const InventoryRemoteSubmissionException(
        outcome: OutboxSendOutcome.permanentFailure,
        failureKind: InventorySubmissionFailureKind.connection,
        code: 'network.bad_certificate',
      ),
      DioExceptionType.badResponse || DioExceptionType.unknown => const InventoryRemoteSubmissionException(
        outcome: OutboxSendOutcome.permanentFailure,
        failureKind: InventorySubmissionFailureKind.incompatibleContract,
        code: 'response.unreadable',
      ),
    };
  }

  InventoryRemoteSubmissionException _normalizeStatus(int status, Object? body) {
    if (status == 422) {
      final validation = _deserializeValidation(body);
      return InventoryRemoteSubmissionException(
        outcome: OutboxSendOutcome.permanentFailure,
        failureKind: InventorySubmissionFailureKind.invalidRequest,
        code: validation?.code ?? 'validation.failed',
        fieldErrors: _fieldErrors(validation),
      );
    }

    final error = _deserializeError(body);
    final code = error?.code ?? 'http.$status';
    return switch (status) {
      400 => InventoryRemoteSubmissionException(
        outcome: OutboxSendOutcome.permanentFailure,
        failureKind: InventorySubmissionFailureKind.invalidRequest,
        code: code,
      ),
      401 => InventoryRemoteSubmissionException(
        outcome: OutboxSendOutcome.permanentFailure,
        failureKind: InventorySubmissionFailureKind.unauthorized,
        code: code,
      ),
      403 => InventoryRemoteSubmissionException(
        outcome: OutboxSendOutcome.permanentFailure,
        failureKind: InventorySubmissionFailureKind.forbidden,
        code: code,
      ),
      404 => InventoryRemoteSubmissionException(
        outcome: OutboxSendOutcome.permanentFailure,
        failureKind: InventorySubmissionFailureKind.invalidRequest,
        code: code,
      ),
      409 => InventoryRemoteSubmissionException(
        outcome: code == 'pessimistic_lock.conflict' ? OutboxSendOutcome.lockConflict : OutboxSendOutcome.dataConflict,
        failureKind: InventorySubmissionFailureKind.conflict,
        code: code,
      ),
      408 => InventoryRemoteSubmissionException(
        outcome: OutboxSendOutcome.transientFailure,
        failureKind: InventorySubmissionFailureKind.timeout,
        code: code,
      ),
      429 => InventoryRemoteSubmissionException(
        outcome: OutboxSendOutcome.transientFailure,
        failureKind: InventorySubmissionFailureKind.rateLimited,
        code: code,
      ),
      500 || 502 || 503 || 504 => InventoryRemoteSubmissionException(
        outcome: OutboxSendOutcome.transientFailure,
        failureKind: InventorySubmissionFailureKind.serviceUnavailable,
        code: code,
      ),
      _ => InventoryRemoteSubmissionException(
        outcome: status >= 500 ? OutboxSendOutcome.transientFailure : OutboxSendOutcome.permanentFailure,
        failureKind: status >= 500
            ? InventorySubmissionFailureKind.serviceUnavailable
            : InventorySubmissionFailureKind.incompatibleContract,
        code: code,
      ),
    };
  }

  ActionAccepted? _deserializeAccepted(Object? value) {
    if (value is ActionAccepted) return value;
    if (value == null) return null;
    try {
      return standardSerializers.deserializeWith(ActionAccepted.serializer, value);
    } on Object {
      return null;
    }
  }

  ErrorResponse? _deserializeError(Object? value) {
    if (value is ErrorResponse) return value;
    if (value == null) return null;
    try {
      return standardSerializers.deserializeWith(ErrorResponse.serializer, value);
    } on Object {
      return null;
    }
  }

  ValidationErrorResponse? _deserializeValidation(Object? value) {
    if (value is ValidationErrorResponse) return value;
    if (value == null) return null;
    try {
      return standardSerializers.deserializeWith(ValidationErrorResponse.serializer, value);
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

  static const _reservedHeaders = {'accept-language', 'idempotency-key', 'x-request-id'};
}
