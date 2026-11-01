import 'package:api_client/api_client.dart' as api;
import 'package:dio/dio.dart';
import 'package:file_selector/file_selector.dart';
import 'package:fl_app/domain/core/operation_cancellation.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/infrastructure/api/api_client_connection.dart';
import 'package:fl_app/infrastructure/api/api_runtime.dart';
import 'package:fl_app/infrastructure/api/runtime/api_request_coalescing_interceptor.dart';
import 'package:fl_app/infrastructure/logistics/logistics_label_printer.dart';
import 'package:flutter/services.dart';

/// Stateless transport adapter sharing authentication, retries and cancellation.
final class ApiLogisticsService {
  /// Captures the session transport and its owning cancellation lifecycle.
  const ApiLogisticsService(this.connection, this.language, this.cancellation);

  /// Connection.
  final ApiClientConnection connection;

  /// Function.
  final String Function() language;

  /// Cancellation.
  final ApiRequestCancellation cancellation;

  /// Generated logistics HTTP operations.
  api.LogisticsClient get logistics => connection.client.logistics;

  /// Resolved request language for this operation.
  api.AcceptLanguage get acceptLanguage => api.AcceptLanguage.fromJson(language());

  /// Function.
  Future<T> request<T>(Future<T> Function(RequestOptions options) action, {OperationCancellation? cancellation}) async {
    final scope = ApiRequestCancellationScope(parent: this.cancellation);
    final removeChild = cancellation?.addListener(scope.cancel);
    try {
      return await ApiRequestExecutor().execute(
        (token) => action(
          RequestOptions(
            cancelToken: token,
            extra: {
              if (cancellation != null)
                ApiRequestCoalescingInterceptor.ownerCancellationKey: ApiRequestCancellation(
                  isCancelled: () => cancellation.isCancelled,
                  addListener: cancellation.addListener,
                ),
            },
          ),
        ),
        cancellation: scope.cancellation,
      );
    } on ApiTransportException catch (error) {
      if (error.kind == ApiTransportFailureKind.unknown) {
        final cause = error.cause;
        if (cause is Exception) throw cause;
        if (cause is Error) throw cause;
        rethrow;
      }
      if (error.kind == ApiTransportFailureKind.requestIdentityConflict) {
        throw const LogisticsFailure('request.idempotency_conflict');
      }
      if (error.kind == ApiTransportFailureKind.requestSnapshotUnsupported) {
        throw const LogisticsFailure('invalid_input', outcome: LogisticsFailureOutcome.notApplied);
      }
      final body = error.responseBody;
      final code = body is Map && body['code'] is String ? body['code'] as String : 'unavailable';
      final status = error.statusCode;
      final rejected =
          status != null &&
          status >= 400 &&
          status < 500 &&
          !const {
            'request.in_progress',
            'request.expired_idempotency_key',
            'request.idempotency_conflict',
          }.contains(code);
      throw LogisticsFailure(
        code,
        retryable: error.statusCode == null || error.statusCode == 503 || error.statusCode == 409,
        outcome: rejected ? LogisticsFailureOutcome.notApplied : LogisticsFailureOutcome.unknown,
      );
    } on FormatException {
      throw const LogisticsFailure('invalid_response');
    } finally {
      removeChild?.call();
      scope.dispose();
    }
  }

  /// The generator's File body is not Web-compatible; this byte transport keeps
  /// the same contract and decodes the generated accepted-response DTO.
  Future<api.VoucherUploadAccepted> upload(
    int jobId,
    Uint8List bytes,
    String operationKey,
    LogisticsCsvEncoding encoding, {
    OperationCancellation? cancellation,
  }) => request((options) async {
    final response = await connection.dio.put<Map<String, dynamic>>(
      '/v1/voucher-import-jobs/$jobId/file',
      data: bytes,
      options: Options(
        contentType: 'text/csv',
        extra: options.extra,
        headers: {
          'Accept-Language': language(),
          'Idempotency-Key': operationKey,
          'X-Csv-Encoding': encoding == LogisticsCsvEncoding.utf8 ? 'utf-8' : 'shift_jis',
        },
      ),
      cancelToken: options.cancelToken,
    );
    return api.VoucherUploadAccepted.fromJson(response.data!);
  }, cancellation: cancellation);

  /// Selects and copies a bounded file without retaining an OS file handle.
  Future<LogisticsCsvFile?> selectCsvFile() async {
    try {
      final file = await openFile(
        acceptedTypeGroups: [
          const XTypeGroup(
            label: 'CSV',
            extensions: ['csv'],
            mimeTypes: ['text/csv'],
            uniformTypeIdentifiers: ['public.comma-separated-values-text'],
          ),
        ],
      );
      if (file == null) return null;
      if (await file.length() > 2 * 1024 * 1024) throw const LogisticsFailure('csv.file_too_large');
      final bytes = await file.readAsBytes();
      if (bytes.length > 2 * 1024 * 1024) throw const LogisticsFailure('csv.file_too_large');
      return LogisticsCsvFile(name: file.name, bytes: List.unmodifiable(bytes));
    } on PlatformException {
      throw const LogisticsFailure('native_unavailable');
    } on MissingPluginException {
      throw const LogisticsFailure('native_unavailable');
    }
  }

  /// Opens the native print dialog; physical printing is not inferred.
  Future<void> printLabel({
    required String partner,
    required String item,
    required String destination,
    required int copies,
  }) async {
    try {
      await printLogisticsLabel(partner: partner, item: item, destination: destination, copies: copies);
    } on PlatformException {
      throw const LogisticsFailure('native_unavailable');
    } on MissingPluginException {
      throw const LogisticsFailure('native_unavailable');
    }
  }
}
