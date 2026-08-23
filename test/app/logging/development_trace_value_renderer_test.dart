import 'dart:typed_data';

import 'package:fl_app/app/logging/development_trace_value_renderer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('summarizes typed binary data without logging byte contents', () {
    final bytes = Uint8List.fromList(List.generate(1024, (index) => index % 256));

    final rendered = const DevelopmentTraceValueRenderer().render(bytes);

    expect(rendered, 'Uint8List(bytes: 1024)');
    expect(rendered, isNot(contains('[0, 1, 2')));
  });

  test('bounds strings and collections while retaining useful shape', () {
    const renderer = DevelopmentTraceValueRenderer(maxStringLength: 5, maxCollectionItems: 2);

    expect(renderer.render('abcdefgh'), 'abcde… <3 chars omitted>');
    expect(renderer.render([1, 2, 3, 4]), '[1, 2, … <2 omitted>]');
    expect(renderer.render({'a': 1, 'b': 2, 'c': 3}), '{a: 1, b: 2, … <1 omitted>}');
  });

  test('stops recursive collections and supports domain-specific redaction', () {
    final cyclic = <Object?>[];
    cyclic.add(cyclic);
    final renderer = DevelopmentTraceValueRenderer(
      redactor: (value) => value is _ImageRequest ? {'image': '<omitted>', 'bytes': value.bytes.length} : value,
    );

    expect(renderer.render(cyclic), '[<List<Object?> cycle>]');
    expect(renderer.render(_ImageRequest(Uint8List(12))), '{image: <omitted>, bytes: 12}');
  });
}

final class _ImageRequest {
  const _ImageRequest(this.bytes);

  final Uint8List bytes;
}
