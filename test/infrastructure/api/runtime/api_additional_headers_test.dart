import 'package:fl_app/infrastructure/api/api_runtime.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('copies allowed headers into an immutable map', () {
    final source = <String, dynamic>{'X-Fixture': 'small'};

    final headers = ApiAdditionalHeaders(source);
    source['X-Fixture'] = 'large';

    expect(headers.values, {'X-Fixture': 'small'});
    expect(() => headers.values['X-Other'] = 'value', throwsUnsupportedError);
  });

  test('rejects reserved names case-insensitively', () {
    expect(
      () => ApiAdditionalHeaders(const {'aCcEpT-LaNgUaGe': 'en'}, reservedNames: const {'Accept-Language'}),
      throwsArgumentError,
    );
  });
}
