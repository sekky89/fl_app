import 'dart:typed_data';

typedef DevelopmentTraceValueRedactor = Object? Function(Object? value);

/// Produces bounded debug-log text without expanding binary payloads.
final class DevelopmentTraceValueRenderer {
  const DevelopmentTraceValueRenderer({
    this.maxStringLength = 2048,
    this.maxCollectionItems = 50,
    this.maxDepth,
    this.redactor,
  }) : assert(maxStringLength > 0),
       assert(maxCollectionItems > 0),
       assert(maxDepth == null || maxDepth > 0);

  final int maxStringLength;
  final int maxCollectionItems;

  /// Optional recursion limit for callers that prefer bounded graph depth.
  ///
  /// The default is unlimited so valid, deeply nested relation graphs are not
  /// truncated. Cyclic collections are still detected independently.
  final int? maxDepth;
  final DevelopmentTraceValueRedactor? redactor;

  String render(Object? value) => _render(_redact(value), depth: 0, ancestors: Set<Object>.identity());

  Object? _redact(Object? value) {
    final callback = redactor;
    return callback == null ? value : callback(value);
  }

  String _render(Object? value, {required int depth, required Set<Object> ancestors}) {
    if (value == null) return 'null';
    if (value is String) return _boundedString(value);
    if (value is DateTime) return value.toIso8601String();
    if (value is Duration) return '${value.inMicroseconds}us';
    if (value is TypedData) return '${value.runtimeType}(bytes: ${value.lengthInBytes})';
    if (value is ByteBuffer) return 'ByteBuffer(bytes: ${value.lengthInBytes})';
    final depthLimit = maxDepth;
    if (depthLimit != null && depth >= depthLimit) {
      return '<${value.runtimeType} depth-limit>';
    }
    if (value is Map<Object?, Object?>) {
      return _withAncestor(value, ancestors, () => _renderMap(value, depth: depth, ancestors: ancestors));
    }
    if (value is Iterable<Object?>) {
      return _withAncestor(value, ancestors, () => _renderIterable(value, depth: depth, ancestors: ancestors));
    }
    try {
      return _boundedString(value.toString());
    } on Object {
      return '<${value.runtimeType} toString-failed>';
    }
  }

  String _renderMap(Map<Object?, Object?> value, {required int depth, required Set<Object> ancestors}) {
    final entries = value.entries
        .take(maxCollectionItems)
        .map(
          (entry) =>
              '${_render(_redact(entry.key), depth: depth + 1, ancestors: ancestors)}: '
              '${_render(_redact(entry.value), depth: depth + 1, ancestors: ancestors)}',
        );
    final omitted = value.length - entries.length;
    return '{${entries.join(', ')}${omitted > 0 ? ', … <$omitted omitted>' : ''}}';
  }

  String _renderIterable(Iterable<Object?> value, {required int depth, required Set<Object> ancestors}) {
    final items = value.take(maxCollectionItems).toList(growable: false);
    final rendered = items.map((item) => _render(_redact(item), depth: depth + 1, ancestors: ancestors)).join(', ');
    final omitted = switch (value) {
      List<Object?> list => list.length - items.length,
      Set<Object?> set => set.length - items.length,
      _ => null,
    };
    final suffix = switch (omitted) {
      int count when count > 0 => ', … <$count omitted>',
      _ when items.length == maxCollectionItems => ', … <truncated>',
      _ => '',
    };
    return '[$rendered$suffix]';
  }

  String _withAncestor(Object value, Set<Object> ancestors, String Function() render) {
    if (!ancestors.add(value)) return '<${value.runtimeType} cycle>';
    try {
      return render();
    } finally {
      ancestors.remove(value);
    }
  }

  String _boundedString(String value) {
    if (value.length <= maxStringLength) return value;
    return '${value.substring(0, maxStringLength)}… <${value.length - maxStringLength} chars omitted>';
  }
}
