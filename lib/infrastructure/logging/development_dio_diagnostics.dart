import 'package:dio/dio.dart';
import 'package:talker/talker.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

/// Adds detailed local-development diagnostics to a Dio instance.
class DevelopmentDioDiagnostics {
  /// Creates detailed local transport diagnostics using the supplied logger.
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

  /// Attaches this diagnostic interceptor once to the supplied transport.
  void attachTo(Dio dio) {
    if (!dio.interceptors.any((interceptor) => identical(interceptor, _logger))) {
      dio.interceptors.add(_logger);
    }
  }
}
