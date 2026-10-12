// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Composes only the data operations used by the shipping flow.

@ProviderFor(shippingRepository)
final shippingRepositoryProvider = ShippingRepositoryProvider._();

/// Composes only the data operations used by the shipping flow.

final class ShippingRepositoryProvider
    extends
        $FunctionalProvider<
          ShippingRepository,
          ShippingRepository,
          ShippingRepository
        >
    with $Provider<ShippingRepository> {
  /// Composes only the data operations used by the shipping flow.
  ShippingRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shippingRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shippingRepositoryHash();

  @$internal
  @override
  $ProviderElement<ShippingRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ShippingRepository create(Ref ref) {
    return shippingRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ShippingRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ShippingRepository>(value),
    );
  }
}

String _$shippingRepositoryHash() =>
    r'43e1896a84206be890d8fcaeca85bab8dd9c6b66';
