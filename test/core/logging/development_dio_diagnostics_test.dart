import 'package:dio/dio.dart';
import 'package:fl_app/infrastructure/logging/development_dio_diagnostics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talker/talker.dart';

void main() {
  group('DevelopmentDioDiagnostics', () {
    test('installs the Dio logger once without replacing the transformer', () {
      final dio = Dio();
      final transformer = dio.transformer;
      final initialInterceptorCount = dio.interceptors.length;
      final diagnostics = DevelopmentDioDiagnostics(_silentTalker());

      diagnostics.attachTo(dio);
      diagnostics.attachTo(dio);

      expect(dio.transformer, same(transformer));
      expect(dio.interceptors.length, initialInterceptorCount + 1);
    });
  });
}

Talker _silentTalker() => Talker(settings: TalkerSettings(enabled: false));
