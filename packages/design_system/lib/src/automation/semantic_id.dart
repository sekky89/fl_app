import 'package:freezed_annotation/freezed_annotation.dart';

part 'semantic_id.freezed.dart';

/// A stable, locale-independent identifier for accessibility and UI automation.
///
/// Feature packages own their identifier catalogs. The design system only
/// owns this value type so shared widgets can require a typed identifier.
@Freezed(toStringOverride: false)
abstract class SemanticId with _$SemanticId {
  /// Creates an identifier that must be non-empty.
  @Assert("value != ''", 'Semantic identifiers must be non-empty.')
  const factory SemanticId(String value) = _SemanticId;

  const SemanticId._();

  @override
  String toString() => value;
}
