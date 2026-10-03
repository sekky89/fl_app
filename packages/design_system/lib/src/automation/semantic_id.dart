import 'package:flutter/foundation.dart';

/// A stable, locale-independent identifier for accessibility and UI automation.
///
/// Feature packages own their identifier catalogs. The design system only
/// owns this value type so shared widgets can require a typed identifier.
@immutable
final class SemanticId {
  /// Creates an identifier that must be non-empty.
  const SemanticId(this.value) : assert(value != '', 'Semantic identifiers must be non-empty.');

  /// The value supplied to `Semantics.identifier`, keys, and automation tools.
  final String value;

  @override
  bool operator ==(Object other) => other is SemanticId && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}
