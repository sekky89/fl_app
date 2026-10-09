import 'package:freezed_annotation/freezed_annotation.dart';

part 'recognition_result.freezed.dart';

/// A category of value recognized from an image.
enum RecognitionValueKind {
  /// A machine-readable code payload, such as a barcode.
  machineReadableCode,

  /// Text recognized from image content.
  text,
}

/// One SDK-neutral value recognized from an image.
@freezed
abstract class RecognitionValue with _$RecognitionValue {
  /// Creates one recognized value with its SDK-neutral category.
  const factory RecognitionValue({required RecognitionValueKind kind, required String text}) = _RecognitionValue;
}

/// Values produced together from one processed image or frame.
@Freezed(map: FreezedMapOptions.none, when: FreezedWhenOptions.none, toStringOverride: false)
abstract class RecognitionResult with _$RecognitionResult {
  /// Copies the values into an immutable snapshot and normalizes time to UTC.
  factory RecognitionResult({
    required String id,
    required DateTime capturedAt,
    required Iterable<RecognitionValue> values,
  }) => RecognitionResult._snapshot(id: id, capturedAt: capturedAt, values: List.of(values));

  factory RecognitionResult._snapshot({
    required String id,
    required DateTime capturedAt,
    required List<RecognitionValue> values,
  }) = _RecognitionResult;

  RecognitionResult._({required DateTime capturedAt, required List<RecognitionValue> values})
    : capturedAt = capturedAt.toUtc(),
      values = List.unmodifiable(values);

  /// Capture timestamp normalized to UTC.
  final DateTime capturedAt;

  /// Immutable ordered values recognized together from one image or frame.
  final List<RecognitionValue> values;

  @override
  String toString() => 'RecognitionResult(id: $id, capturedAt: $capturedAt, values: $values)';
}
