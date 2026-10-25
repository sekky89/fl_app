// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping_destination_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns local screen behavior and delegates business actions to its dedicated flow.

@ProviderFor(ShippingDestinationViewModel)
final shippingDestinationViewModelProvider = ShippingDestinationViewModelProvider._();

/// Owns local screen behavior and delegates business actions to its dedicated flow.
final class ShippingDestinationViewModelProvider
    extends $NotifierProvider<ShippingDestinationViewModel, ShippingDestinationViewState> {
  /// Owns local screen behavior and delegates business actions to its dedicated flow.
  ShippingDestinationViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shippingDestinationViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shippingDestinationViewModelHash();

  @$internal
  @override
  ShippingDestinationViewModel create() => ShippingDestinationViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ShippingDestinationViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ShippingDestinationViewState>(value));
  }
}

String _$shippingDestinationViewModelHash() => r'39237de942df2a764dfeda1fd767daa380b18bbf';

/// Owns local screen behavior and delegates business actions to its dedicated flow.

abstract class _$ShippingDestinationViewModel extends $Notifier<ShippingDestinationViewState> {
  ShippingDestinationViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ShippingDestinationViewState, ShippingDestinationViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ShippingDestinationViewState, ShippingDestinationViewState>,
              ShippingDestinationViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
