// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Logistics operation id factory.

@ProviderFor(logisticsOperationIdFactory)
final logisticsOperationIdFactoryProvider =
    LogisticsOperationIdFactoryProvider._();

/// Logistics operation id factory.

final class LogisticsOperationIdFactoryProvider
    extends
        $FunctionalProvider<
          LogisticsOperationIdFactory,
          LogisticsOperationIdFactory,
          LogisticsOperationIdFactory
        >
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
  $ProviderElement<LogisticsOperationIdFactory> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LogisticsOperationIdFactory create(Ref ref) {
    return logisticsOperationIdFactory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LogisticsOperationIdFactory value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LogisticsOperationIdFactory>(value),
    );
  }
}

String _$logisticsOperationIdFactoryHash() =>
    r'058bb103e6d043e67a4dbe1e2e7927cd1b836ec1';
