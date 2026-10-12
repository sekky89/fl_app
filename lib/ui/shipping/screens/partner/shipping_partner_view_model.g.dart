// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping_partner_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum partner contract supplied by its owning flow.

@ProviderFor(ShippingPartnerViewModel)
final shippingPartnerViewModelProvider = ShippingPartnerViewModelProvider._();

/// Uses only the minimum partner contract supplied by its owning flow.
final class ShippingPartnerViewModelProvider
    extends
        $NotifierProvider<ShippingPartnerViewModel, ShippingPartnerViewState> {
  /// Uses only the minimum partner contract supplied by its owning flow.
  ShippingPartnerViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shippingPartnerViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shippingPartnerViewModelHash();

  @$internal
  @override
  ShippingPartnerViewModel create() => ShippingPartnerViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ShippingPartnerViewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ShippingPartnerViewState>(value),
    );
  }
}

String _$shippingPartnerViewModelHash() =>
    r'1dbdc730602748002a3adc065ebda2a4b7d6bcf2';

/// Uses only the minimum partner contract supplied by its owning flow.

abstract class _$ShippingPartnerViewModel
    extends $Notifier<ShippingPartnerViewState> {
  ShippingPartnerViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<ShippingPartnerViewState, ShippingPartnerViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ShippingPartnerViewState, ShippingPartnerViewState>,
              ShippingPartnerViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
