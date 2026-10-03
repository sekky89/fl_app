import 'package:meta/meta.dart';

/// Stable failure categories shared by native adapters, Web fixtures, and UI.
enum RecognitionFailureKind {
  /// Camera access was not granted.
  permissionDenied,

  /// The capture capability is unavailable on this device.
  unavailable,

  /// The adapter configuration cannot start recognition.
  invalidConfiguration,

  /// Capture was interrupted by platform or lifecycle events.
  interrupted,

  /// An image could not be processed successfully.
  processing,

  /// The adapter could not classify the failure.
  unknown,
}

/// An SDK-neutral recognition failure safe to expose outside an adapter.
@immutable
final class RecognitionFailure implements Exception {
  /// Creates a translated failure without exposing native SDK types.
  const RecognitionFailure({required this.kind, required this.message, this.isRetryable = false});

  /// Stable category used by callers to select feedback or recovery.
  final RecognitionFailureKind kind;

  /// Adapter-provided explanation of the failure.
  final String message;

  /// Whether the adapter considers an explicit retry meaningful.
  final bool isRetryable;

  @override
  bool operator ==(Object other) =>
      other is RecognitionFailure && other.kind == kind && other.message == message && other.isRetryable == isRetryable;

  @override
  int get hashCode => Object.hash(kind, message, isRetryable);

  @override
  String toString() => 'RecognitionFailure(kind: $kind, message: $message, isRetryable: $isRetryable)';
}
