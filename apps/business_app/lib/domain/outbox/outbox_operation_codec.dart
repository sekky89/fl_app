import 'package:fl_app/domain/outbox/outbox_operation.dart';

enum OutboxCodecFailure { unsupportedType, incompatibleVersion, malformedPayload }

final class OutboxCodecException implements Exception {
  const OutboxCodecException(this.failure, {this.operationId});

  final OutboxCodecFailure failure;
  final String? operationId;
}

/// Converts one typed business command to and from its minimal persisted form.
///
/// Implementations must be deterministic: encoding the same command must retain
/// operation ID, idempotency key, contract version, and retry policy.
abstract interface class OutboxOperationCodec<T> {
  String get operationType;

  OutboxOperation encode(T command);

  T decode(OutboxOperation operation);
}
