import 'package:design_system/design_system.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('feature packages can own typed identifier catalogs', () {
    const first = AutomationId('feature.action');
    const second = AutomationId('feature.action');

    expect(first.value, 'feature.action');
    expect(first, second);
    expect(first.toString(), 'feature.action');
  });
}
