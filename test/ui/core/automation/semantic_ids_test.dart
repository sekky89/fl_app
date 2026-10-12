import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('application catalog values are non-empty and unique', () {
    final values = SemanticIds.all.map((id) => id.value).toList();

    expect(values, everyElement(isNotEmpty));
    expect(values.toSet(), hasLength(values.length));
  });
}
