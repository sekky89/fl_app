// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns the authenticated transport for the active logistics flow only.

@ProviderFor(logisticsRepository)
final logisticsRepositoryProvider = LogisticsRepositoryProvider._();

/// Owns the authenticated transport for the active logistics flow only.

final class LogisticsRepositoryProvider
    extends $FunctionalProvider<LogisticsRepository, LogisticsRepository, LogisticsRepository>
    with $Provider<LogisticsRepository> {
  /// Owns the authenticated transport for the active logistics flow only.
  LogisticsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logisticsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logisticsRepositoryHash();

  @$internal
  @override
  $ProviderElement<LogisticsRepository> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  LogisticsRepository create(Ref ref) {
    return logisticsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LogisticsRepository value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<LogisticsRepository>(value));
  }
}

String _$logisticsRepositoryHash() => r'30407a9722d9e982be9fc83ed8c7afd1ab0c155c';

/// Logistics operation id factory.

@ProviderFor(logisticsOperationIdFactory)
final logisticsOperationIdFactoryProvider = LogisticsOperationIdFactoryProvider._();

/// Logistics operation id factory.

final class LogisticsOperationIdFactoryProvider
    extends $FunctionalProvider<LogisticsOperationIdFactory, LogisticsOperationIdFactory, LogisticsOperationIdFactory>
    with $Provider<LogisticsOperationIdFactory> {
  /// Logistics operation id factory.
  LogisticsOperationIdFactoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logisticsOperationIdFactoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logisticsOperationIdFactoryHash();

  @$internal
  @override
  $ProviderElement<LogisticsOperationIdFactory> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  LogisticsOperationIdFactory create(Ref ref) {
    return logisticsOperationIdFactory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LogisticsOperationIdFactory value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<LogisticsOperationIdFactory>(value));
  }
}

String _$logisticsOperationIdFactoryHash() => r'058bb103e6d043e67a4dbe1e2e7927cd1b836ec1';
