// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping_inspection_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns screen reads and updates through its Repository Interface.

@ProviderFor(ShippingInspectionViewModel)
final shippingInspectionViewModelProvider = ShippingInspectionViewModelFamily._();

/// Owns screen reads and updates through its Repository Interface.
final class ShippingInspectionViewModelProvider
    extends $NotifierProvider<ShippingInspectionViewModel, ShippingInspectionViewState> {
  /// Owns screen reads and updates through its Repository Interface.
  ShippingInspectionViewModelProvider._({
    required ShippingInspectionViewModelFamily super.from,
    required ShippingInspectionInput super.argument,
  }) : super(
         retry: null,
         name: r'shippingInspectionViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$shippingInspectionViewModelHash();

  @override
  String toString() {
    return r'shippingInspectionViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ShippingInspectionViewModel create() => ShippingInspectionViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ShippingInspectionViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ShippingInspectionViewState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is ShippingInspectionViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$shippingInspectionViewModelHash() => r'a2d6a7ec179c93aab7f89495c5feef8263f13b35';

/// Owns screen reads and updates through its Repository Interface.

final class ShippingInspectionViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          ShippingInspectionViewModel,
          ShippingInspectionViewState,
          ShippingInspectionViewState,
          ShippingInspectionViewState,
          ShippingInspectionInput
        > {
  ShippingInspectionViewModelFamily._()
    : super(
        retry: null,
        name: r'shippingInspectionViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns screen reads and updates through its Repository Interface.

  ShippingInspectionViewModelProvider call(ShippingInspectionInput input) =>
      ShippingInspectionViewModelProvider._(argument: input, from: this);

  @override
  String toString() => r'shippingInspectionViewModelProvider';
}

/// Owns screen reads and updates through its Repository Interface.

abstract class _$ShippingInspectionViewModel extends $Notifier<ShippingInspectionViewState> {
  late final _$args = ref.$arg as ShippingInspectionInput;
  ShippingInspectionInput get input => _$args;

  ShippingInspectionViewState build(ShippingInspectionInput input);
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
    return element.handleCreate(ref, () => build(_$args));
  }
}
