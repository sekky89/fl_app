import 'dart:collection';

import 'package:meta/meta.dart';

/// A category of value recognized from an image.
enum RecognitionValueKind {
  /// A machine-readable code payload, such as a barcode.
  machineReadableCode,

  /// Text recognized from image content.
  text,
}

/// One SDK-neutral value recognized from an image.
@immutable
final class RecognitionValue {
  /// Creates one recognized value with its SDK-neutral category.
  const RecognitionValue({required this.kind, required this.text});

  /// Category describing how the image value was recognized.
  final RecognitionValueKind kind;

  /// Recognized payload preserved as supplied by the adapter.
  final String text;

  @override
  bool operator ==(Object other) => other is RecognitionValue && other.kind == kind && other.text == text;

  @override
  int get hashCode => Object.hash(kind, text);

  @override
  String toString() => 'RecognitionValue(kind: $kind, text: $text)';
}

/// Values produced together from one processed image or frame.
@immutable
final class RecognitionResult {
  /// Copies the values into an immutable snapshot and normalizes time to UTC.
  RecognitionResult({required this.id, required DateTime capturedAt, required Iterable<RecognitionValue> values})
    : capturedAt = capturedAt.toUtc(),
      values = UnmodifiableListView(List<RecognitionValue>.of(values));

  /// Adapter-provided identity of this recognition result.
  final String id;

  /// Capture timestamp normalized to UTC.
  final DateTime capturedAt;

  /// Immutable ordered values recognized together from one image or frame.
  final List<RecognitionValue> values;

  @override
  bool operator ==(Object other) {
    if (other is! RecognitionResult || other.id != id || other.capturedAt != capturedAt) {
      return false;
    }
    if (other.values.length != values.length) {
      return false;
    }
    for (var index = 0; index < values.length; index++) {
      if (other.values[index] != values[index]) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(id, capturedAt, Object.hashAll(values));

  @override
  String toString() => 'RecognitionResult(id: $id, capturedAt: $capturedAt, values: $values)';
}
