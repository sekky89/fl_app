/// Stable failure categories shared by native adapters, Web fixtures, and UI.
enum RecognitionFailureKind {
  permissionDenied,
  unavailable,
  invalidConfiguration,
  interrupted,
  processing,
  unknown,
}

/// An SDK-neutral recognition failure safe to expose outside an adapter.
final class RecognitionFailure implements Exception {
  const RecognitionFailure({
    required this.kind,
    required this.message,
    this.isRetryable = false,
  });

  final RecognitionFailureKind kind;
  final String message;
  final bool isRetryable;

  @override
  bool operator ==(Object other) =>
      other is RecognitionFailure &&
      other.kind == kind &&
      other.message == message &&
      other.isRetryable == isRetryable;

  @override
  int get hashCode => Object.hash(kind, message, isRetryable);

  @override
  String toString() =>
      'RecognitionFailure(kind: $kind, message: $message, isRetryable: $isRetryable)';
}
