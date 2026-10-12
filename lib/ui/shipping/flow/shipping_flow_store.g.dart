// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping_flow_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns shipping selections and logical mutation identities until flow exit.

@ProviderFor(ShippingFlowStore)
final shippingFlowStoreProvider = ShippingFlowStoreProvider._();

/// Owns shipping selections and logical mutation identities until flow exit.
final class ShippingFlowStoreProvider
    extends $NotifierProvider<ShippingFlowStore, ShippingFlowState> {
  /// Owns shipping selections and logical mutation identities until flow exit.
  ShippingFlowStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shippingFlowStoreProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shippingFlowStoreHash();

  @$internal
  @override
  ShippingFlowStore create() => ShippingFlowStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ShippingFlowState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ShippingFlowState>(value),
    );
  }
}

String _$shippingFlowStoreHash() => r'4e55e7668c4c9da0e9e8fcbfba6592c783fb3494';

/// Owns shipping selections and logical mutation identities until flow exit.

abstract class _$ShippingFlowStore extends $Notifier<ShippingFlowState> {
  ShippingFlowState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ShippingFlowState, ShippingFlowState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ShippingFlowState, ShippingFlowState>,
              ShippingFlowState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
