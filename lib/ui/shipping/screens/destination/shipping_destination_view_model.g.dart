// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping_destination_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum destination contract supplied by its owning flow.

@ProviderFor(ShippingDestinationViewModel)
final shippingDestinationViewModelProvider =
    ShippingDestinationViewModelProvider._();

/// Uses only the minimum destination contract supplied by its owning flow.
final class ShippingDestinationViewModelProvider
    extends
        $NotifierProvider<
          ShippingDestinationViewModel,
          ShippingDestinationViewState
        > {
  /// Uses only the minimum destination contract supplied by its owning flow.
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
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ShippingDestinationViewState>(value),
    );
  }
}

String _$shippingDestinationViewModelHash() =>
    r'bf7eb43b64414a4bc5ef709fd5a5bf9841d1a48f';

/// Uses only the minimum destination contract supplied by its owning flow.

abstract class _$ShippingDestinationViewModel
    extends $Notifier<ShippingDestinationViewState> {
  ShippingDestinationViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<ShippingDestinationViewState, ShippingDestinationViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                ShippingDestinationViewState,
                ShippingDestinationViewState
              >,
              ShippingDestinationViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
