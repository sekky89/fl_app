import 'package:dio/dio.dart';
import 'package:talker/talker.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

/// Adds detailed local-development diagnostics to a Dio instance.
class DevelopmentDioDiagnostics {
  DevelopmentDioDiagnostics(Talker talker)
    : _logger = TalkerDioLogger(
        talker: talker,
        settings: const TalkerDioLoggerSettings(
          printRequestHeaders: true,
          printRequestExtra: true,
          printResponseHeaders: true,
          printResponseRedirects: true,
          printResponseTime: true,
        ),
      );

  final TalkerDioLogger _logger;

  void attachTo(Dio dio) {
    if (!dio.interceptors.any((interceptor) => identical(interceptor, _logger))) {
      dio.interceptors.add(_logger);
    }
  }
}
