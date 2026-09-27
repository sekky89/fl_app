enum ApiTransportFailureKind { cancelled, timeout, connection, badCertificate, httpResponse, unknown }

/// Dio-free failure exposed to API adapters.
final class ApiTransportException implements Exception {
  const ApiTransportException(this.kind, {this.statusCode, this.responseBody, this.cause});

  final ApiTransportFailureKind kind;
  final int? statusCode;
  final Object? responseBody;
  final Object? cause;

  @override
  String toString() => 'ApiTransportException(kind: $kind, statusCode: $statusCode)';
}
