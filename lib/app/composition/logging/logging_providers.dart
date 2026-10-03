import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/infrastructure/logging/app_logging.dart';
import 'package:fl_app/infrastructure/logging/development_dio_diagnostics.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:talker/talker.dart';
import 'package:talker_riverpod_logger/talker_riverpod_logger.dart';

part 'logging_providers.g.dart';

/// Provides the application logger; bootstrap replaces the no-op default.
@Riverpod(keepAlive: true)
AppLogger appLogger(Ref ref) => const NoopAppLogger();

/// Supplies optional navigation observers installed during bootstrap.
@Riverpod(keepAlive: true)
List<NavigatorObserver> navigatorObservers(Ref ref) => const [];

/// Supplies HTTP diagnostics only when bootstrap enables development logging.
@Riverpod(keepAlive: true)
DevelopmentDioDiagnostics? developmentDioDiagnostics(Ref ref) => null;

/// Creates a development observer that records provider lifecycle events to Talker.
ProviderObserver createDevelopmentProviderObserver(Talker talker) =>
    TalkerRiverpodObserver(talker: talker, settings: const TalkerRiverpodLoggerSettings(printProviderDisposed: true));
