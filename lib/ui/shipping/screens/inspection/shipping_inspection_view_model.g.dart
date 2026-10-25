// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping_inspection_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns local screen behavior and delegates business actions to its dedicated flow.

@ProviderFor(ShippingInspectionViewModel)
final shippingInspectionViewModelProvider = ShippingInspectionViewModelProvider._();

/// Owns local screen behavior and delegates business actions to its dedicated flow.
final class ShippingInspectionViewModelProvider
    extends $NotifierProvider<ShippingInspectionViewModel, ShippingInspectionViewState> {
  /// Owns local screen behavior and delegates business actions to its dedicated flow.
  ShippingInspectionViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shippingInspectionViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shippingInspectionViewModelHash();

  @$internal
  @override
  ShippingInspectionViewModel create() => ShippingInspectionViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ShippingInspectionViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ShippingInspectionViewState>(value));
  }
}

String _$shippingInspectionViewModelHash() => r'5096c6b077acc75f43b01187e61217fc09ee168f';

/// Owns local screen behavior and delegates business actions to its dedicated flow.

abstract class _$ShippingInspectionViewModel extends $Notifier<ShippingInspectionViewState> {
  ShippingInspectionViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ShippingInspectionViewState, ShippingInspectionViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ShippingInspectionViewState, ShippingInspectionViewState>,
              ShippingInspectionViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
