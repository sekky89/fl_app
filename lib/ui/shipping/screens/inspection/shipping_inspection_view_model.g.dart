// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping_inspection_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum inspection contract supplied by its owning flow.

@ProviderFor(ShippingInspectionViewModel)
final shippingInspectionViewModelProvider =
    ShippingInspectionViewModelProvider._();

/// Uses only the minimum inspection contract supplied by its owning flow.
final class ShippingInspectionViewModelProvider
    extends
        $NotifierProvider<
          ShippingInspectionViewModel,
          ShippingInspectionViewState
        > {
  /// Uses only the minimum inspection contract supplied by its owning flow.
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
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ShippingInspectionViewState>(value),
    );
  }
}

String _$shippingInspectionViewModelHash() =>
    r'c3264802ae62d988741f958c4a8a7cee66a8cd24';

/// Uses only the minimum inspection contract supplied by its owning flow.

abstract class _$ShippingInspectionViewModel
    extends $Notifier<ShippingInspectionViewState> {
  ShippingInspectionViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<ShippingInspectionViewState, ShippingInspectionViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                ShippingInspectionViewState,
                ShippingInspectionViewState
              >,
              ShippingInspectionViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
