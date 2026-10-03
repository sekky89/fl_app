/// Validated, immutable headers supplied in addition to typed API arguments.
final class ApiAdditionalHeaders {
  /// Copies headers and rejects case-insensitive collisions with reserved names.
  factory ApiAdditionalHeaders(Map<String, dynamic> values, {Iterable<String> reservedNames = const []}) {
    final reserved = {for (final name in reservedNames) name.toLowerCase()};
    for (final name in values.keys) {
      if (reserved.contains(name.toLowerCase())) {
        throw ArgumentError.value(name, 'values', 'must not override a transport-owned header');
      }
    }
    return ApiAdditionalHeaders._(Map.unmodifiable(values));
  }

  const ApiAdditionalHeaders._(this.values);

  /// Unmodifiable validated headers that do not replace reserved transport headers.
  final Map<String, dynamic> values;
}
