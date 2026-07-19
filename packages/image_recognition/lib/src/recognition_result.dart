import 'dart:collection';

/// A category of value recognized from an image.
enum RecognitionValueKind { machineReadableCode, text }

/// One SDK-neutral value recognized from an image.
final class RecognitionValue {
  const RecognitionValue({required this.kind, required this.text});

  final RecognitionValueKind kind;
  final String text;

  @override
  bool operator ==(Object other) =>
      other is RecognitionValue && other.kind == kind && other.text == text;

  @override
  int get hashCode => Object.hash(kind, text);

  @override
  String toString() => 'RecognitionValue(kind: $kind, text: $text)';
}

/// Values produced together from one processed image or frame.
final class RecognitionResult {
  RecognitionResult({
    required this.id,
    required DateTime capturedAt,
    required Iterable<RecognitionValue> values,
  }) : capturedAt = capturedAt.toUtc(),
       values = UnmodifiableListView(List<RecognitionValue>.of(values));

  final String id;
  final DateTime capturedAt;
  final List<RecognitionValue> values;

  @override
  bool operator ==(Object other) {
    if (other is! RecognitionResult ||
        other.id != id ||
        other.capturedAt != capturedAt) {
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
  String toString() =>
      'RecognitionResult(id: $id, capturedAt: $capturedAt, values: $values)';
}
