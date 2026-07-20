/// A stable, locale-independent identifier for accessibility and UI automation.
///
/// Feature packages own their identifier catalogs. The design system only
/// owns this value type so shared widgets can require a typed identifier.
final class AutomationId {
  const AutomationId(this.value) : assert(value != '');

  /// The value supplied to `Semantics.identifier`, keys, and automation tools.
  final String value;

  @override
  bool operator ==(Object other) => other is AutomationId && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}
