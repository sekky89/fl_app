/// Transport failure categories exposed without Dio exception types.
enum ApiTransportFailureKind {
  /// The operation was cancelled before completion.
  cancelled,

  /// The operation exceeded its deadline.
  timeout,

  /// A connection to the remote service could not be completed.
  connection,

  /// The transport rejected the server certificate.
  badCertificate,

  /// The server returned an unsuccessful HTTP response.
  httpResponse,

  /// The same logical identity was reused with a different request.
  requestIdentityConflict,

  /// The update body cannot be detached for safe replay.
  requestSnapshotUnsupported,

  /// The failure could not be classified more precisely.
  unknown,
}

/// Dio-free failure exposed to API adapters.
final class ApiTransportException implements Exception {
  /// Captures the typed failure and its available diagnostic details.
  const ApiTransportException(this.kind, {this.statusCode, this.responseBody, this.cause});

  /// Typed failure category consumed by the owning application state.
  final ApiTransportFailureKind kind;

  /// HTTP status when a server response is available.
  final int? statusCode;

  /// Server response body available for adapter-level error normalization.
  final Object? responseBody;

  /// Original transport failure retained within the infrastructure boundary.
  final Object? cause;

  @override
  String toString() => 'ApiTransportException(kind: $kind, statusCode: $statusCode)';
}
