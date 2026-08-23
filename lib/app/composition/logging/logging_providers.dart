import 'package:fl_app/data/logging/development_dio_diagnostics.dart';
import 'package:fl_app/data/logging/app_logging.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:talker/talker.dart';
import 'package:talker_riverpod_logger/talker_riverpod_logger.dart';

part 'logging_providers.g.dart';

@Riverpod(keepAlive: true)
AppLogger appLogger(Ref ref) => const NoopAppLogger();

@Riverpod(keepAlive: true)
List<NavigatorObserver> navigatorObservers(Ref ref) => const [];

@Riverpod(keepAlive: true)
DevelopmentDioDiagnostics? developmentDioDiagnostics(Ref ref) => null;

@Riverpod(keepAlive: true)
AppPerformanceLogger appPerformanceLogger(Ref ref) => const NoopAppPerformanceLogger();

ProviderObserver createDevelopmentProviderObserver(Talker talker) =>
    TalkerRiverpodObserver(talker: talker, settings: const TalkerRiverpodLoggerSettings(printProviderDisposed: true));
