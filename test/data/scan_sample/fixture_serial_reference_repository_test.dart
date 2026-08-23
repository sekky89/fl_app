import 'package:fl_app/data/scan_sample/fixture_serial_reference_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('returns fixture data without retaining runtime state', () async {
    const repository = FixtureSerialReferenceRepository();

    final first = await repository.readSnapshot();
    final second = await repository.readSnapshot();

    expect(first, isNot(same(second)));
    expect(first.version, second.version);
    expect(first.capturedAt, second.capturedAt);
  });
}
