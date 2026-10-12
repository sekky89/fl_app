// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum RecordWorkResultRequestWorkKind {
  @JsonValue('receiving')
  receiving('receiving'),
  @JsonValue('putaway')
  putaway('putaway'),
  @JsonValue('picking')
  picking('picking'),
  @JsonValue('labeling')
  labeling('labeling'),
  @JsonValue('sorting')
  sorting('sorting'),
  @JsonValue('container_sorting')
  containerSorting('container_sorting'),
  @JsonValue('shipping')
  shipping('shipping'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const RecordWorkResultRequestWorkKind(this.json);

  factory RecordWorkResultRequestWorkKind.fromJson(String json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final String? json;

  @override
  String toString() => json?.toString() ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<RecordWorkResultRequestWorkKind> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
