// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Session-owned transport shared across independently disposed feature adapters.

@ProviderFor(logisticsApiConnection)
final logisticsApiConnectionProvider = LogisticsApiConnectionProvider._();

/// Session-owned transport shared across independently disposed feature adapters.

final class LogisticsApiConnectionProvider
    extends $FunctionalProvider<ApiClientConnection?, ApiClientConnection?, ApiClientConnection?>
    with $Provider<ApiClientConnection?> {
  /// Session-owned transport shared across independently disposed feature adapters.
  LogisticsApiConnectionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logisticsApiConnectionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logisticsApiConnectionHash();

  @$internal
  @override
  $ProviderElement<ApiClientConnection?> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  ApiClientConnection? create(Ref ref) {
    return logisticsApiConnection(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ApiClientConnection? value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ApiClientConnection?>(value));
  }
}

String _$logisticsApiConnectionHash() => r'746c1588068d27e9dcd1de13cc8169546912faee';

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
