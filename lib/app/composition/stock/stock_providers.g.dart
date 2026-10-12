// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The stock flow's independent access boundary.

@ProviderFor(stockRepository)
final stockRepositoryProvider = StockRepositoryProvider._();

/// The stock flow's independent access boundary.

final class StockRepositoryProvider
    extends
        $FunctionalProvider<StockRepository, StockRepository, StockRepository>
    with $Provider<StockRepository> {
  /// The stock flow's independent access boundary.
  StockRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'stockRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$stockRepositoryHash();

  @$internal
  @override
  $ProviderElement<StockRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  StockRepository create(Ref ref) {
    return stockRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StockRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StockRepository>(value),
    );
  }
}

String _$stockRepositoryHash() => r'a47840f7edb1ef18ce28475ad745b9d73a4670a0';

/// Supplies identities retained by the flow for explicit retries.

@ProviderFor(stockOperationIdFactory)
final stockOperationIdFactoryProvider = StockOperationIdFactoryProvider._();

/// Supplies identities retained by the flow for explicit retries.

final class StockOperationIdFactoryProvider
    extends
        $FunctionalProvider<
          LogisticsOperationIdFactory,
          LogisticsOperationIdFactory,
          LogisticsOperationIdFactory
        >
    with $Provider<LogisticsOperationIdFactory> {
  /// Supplies identities retained by the flow for explicit retries.
  StockOperationIdFactoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'stockOperationIdFactoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$stockOperationIdFactoryHash();

  @$internal
  @override
  $ProviderElement<LogisticsOperationIdFactory> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LogisticsOperationIdFactory create(Ref ref) {
    return stockOperationIdFactory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LogisticsOperationIdFactory value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LogisticsOperationIdFactory>(value),
    );
  }
}

String _$stockOperationIdFactoryHash() =>
    r'c8e1fc3366f4277327746fa79f8c34231c6afdd6';
