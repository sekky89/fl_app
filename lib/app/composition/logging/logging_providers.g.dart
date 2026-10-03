// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logging_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the application logger; bootstrap replaces the no-op default.

@ProviderFor(appLogger)
final appLoggerProvider = AppLoggerProvider._();

/// Provides the application logger; bootstrap replaces the no-op default.

final class AppLoggerProvider
    extends $FunctionalProvider<AppLogger, AppLogger, AppLogger>
    with $Provider<AppLogger> {
  /// Provides the application logger; bootstrap replaces the no-op default.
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
  $ProviderElement<AppLogger> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppLogger create(Ref ref) {
    return appLogger(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppLogger value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppLogger>(value),
    );
  }
}

String _$appLoggerHash() => r'd4d0d7fea50cdc0022e269b86c3fb83edb6ddbfa';

/// Supplies optional navigation observers installed during bootstrap.

@ProviderFor(navigatorObservers)
final navigatorObserversProvider = NavigatorObserversProvider._();

/// Supplies optional navigation observers installed during bootstrap.

final class NavigatorObserversProvider
    extends
        $FunctionalProvider<
          List<NavigatorObserver>,
          List<NavigatorObserver>,
          List<NavigatorObserver>
        >
    with $Provider<List<NavigatorObserver>> {
  /// Supplies optional navigation observers installed during bootstrap.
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
  $ProviderElement<List<NavigatorObserver>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<NavigatorObserver> create(Ref ref) {
    return navigatorObservers(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<NavigatorObserver> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<NavigatorObserver>>(value),
    );
  }
}

String _$navigatorObserversHash() =>
    r'39a041e01cb553cd60a999d06dfe541e7ae562cb';

/// Supplies HTTP diagnostics only when bootstrap enables development logging.

@ProviderFor(developmentDioDiagnostics)
final developmentDioDiagnosticsProvider = DevelopmentDioDiagnosticsProvider._();

/// Supplies HTTP diagnostics only when bootstrap enables development logging.

final class DevelopmentDioDiagnosticsProvider
    extends
        $FunctionalProvider<
          DevelopmentDioDiagnostics?,
          DevelopmentDioDiagnostics?,
          DevelopmentDioDiagnostics?
        >
    with $Provider<DevelopmentDioDiagnostics?> {
  /// Supplies HTTP diagnostics only when bootstrap enables development logging.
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
  $ProviderElement<DevelopmentDioDiagnostics?> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DevelopmentDioDiagnostics? create(Ref ref) {
    return developmentDioDiagnostics(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DevelopmentDioDiagnostics? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DevelopmentDioDiagnostics?>(value),
    );
  }
}

String _$developmentDioDiagnosticsHash() =>
    r'13a071b7bbf39fa2ec51d8481ccc5a74950d0fde';
