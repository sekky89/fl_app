// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_logging.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(appLogger)
final appLoggerProvider = AppLoggerProvider._();

final class AppLoggerProvider extends $FunctionalProvider<AppLogger, AppLogger, AppLogger> with $Provider<AppLogger> {
  AppLoggerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appLoggerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appLoggerHash();

  @$internal
  @override
  $ProviderElement<AppLogger> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  AppLogger create(Ref ref) {
    return appLogger(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppLogger value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<AppLogger>(value));
  }
}

String _$appLoggerHash() => r'd4d0d7fea50cdc0022e269b86c3fb83edb6ddbfa';

@ProviderFor(navigatorObservers)
final navigatorObserversProvider = NavigatorObserversProvider._();

final class NavigatorObserversProvider
    extends $FunctionalProvider<List<NavigatorObserver>, List<NavigatorObserver>, List<NavigatorObserver>>
    with $Provider<List<NavigatorObserver>> {
  NavigatorObserversProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'navigatorObserversProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$navigatorObserversHash();

  @$internal
  @override
  $ProviderElement<List<NavigatorObserver>> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  List<NavigatorObserver> create(Ref ref) {
    return navigatorObservers(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<NavigatorObserver> value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<List<NavigatorObserver>>(value));
  }
}

String _$navigatorObserversHash() => r'39a041e01cb553cd60a999d06dfe541e7ae562cb';

@ProviderFor(developmentDioDiagnostics)
final developmentDioDiagnosticsProvider = DevelopmentDioDiagnosticsProvider._();

final class DevelopmentDioDiagnosticsProvider
    extends $FunctionalProvider<DevelopmentDioDiagnostics?, DevelopmentDioDiagnostics?, DevelopmentDioDiagnostics?>
    with $Provider<DevelopmentDioDiagnostics?> {
  DevelopmentDioDiagnosticsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'developmentDioDiagnosticsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$developmentDioDiagnosticsHash();

  @$internal
  @override
  $ProviderElement<DevelopmentDioDiagnostics?> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  DevelopmentDioDiagnostics? create(Ref ref) {
    return developmentDioDiagnostics(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DevelopmentDioDiagnostics? value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<DevelopmentDioDiagnostics?>(value));
  }
}

String _$developmentDioDiagnosticsHash() => r'13a071b7bbf39fa2ec51d8481ccc5a74950d0fde';

@ProviderFor(appPerformanceLogger)
final appPerformanceLoggerProvider = AppPerformanceLoggerProvider._();

final class AppPerformanceLoggerProvider
    extends $FunctionalProvider<AppPerformanceLogger, AppPerformanceLogger, AppPerformanceLogger>
    with $Provider<AppPerformanceLogger> {
  AppPerformanceLoggerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appPerformanceLoggerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appPerformanceLoggerHash();

  @$internal
  @override
  $ProviderElement<AppPerformanceLogger> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  AppPerformanceLogger create(Ref ref) {
    return appPerformanceLogger(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppPerformanceLogger value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<AppPerformanceLogger>(value));
  }
}

String _$appPerformanceLoggerHash() => r'0f0a8e07edae567dd3c3e7153bedc4e0a3f04219';

@ProviderFor(appIsolateRunner)
final appIsolateRunnerProvider = AppIsolateRunnerProvider._();

final class AppIsolateRunnerProvider extends $FunctionalProvider<AppIsolateRunner, AppIsolateRunner, AppIsolateRunner>
    with $Provider<AppIsolateRunner> {
  AppIsolateRunnerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appIsolateRunnerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appIsolateRunnerHash();

  @$internal
  @override
  $ProviderElement<AppIsolateRunner> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  AppIsolateRunner create(Ref ref) {
    return appIsolateRunner(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppIsolateRunner value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<AppIsolateRunner>(value));
  }
}

String _$appIsolateRunnerHash() => r'189250fee67df0c97f56768ce911fe1e8e4d9a19';
