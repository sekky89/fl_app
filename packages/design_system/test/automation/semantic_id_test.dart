import 'package:design_system/design_system.dart' as ds;
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('feature packages can own typed identifier catalogs', () {
    const first = ds.SemanticId('feature.action');
    const second = ds.SemanticId('feature.action');

    expect(first.value, 'feature.action');
    expect(first, second);
    expect(first.toString(), 'feature.action');
  });
}
