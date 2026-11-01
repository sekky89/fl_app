// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping_selection_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses a Repository Interface without a workflow-wide state owner.

@ProviderFor(ShippingSelectionViewModel)
final shippingSelectionViewModelProvider = ShippingSelectionViewModelFamily._();

/// Uses a Repository Interface without a workflow-wide state owner.
final class ShippingSelectionViewModelProvider
    extends $NotifierProvider<ShippingSelectionViewModel, ShippingSelectionState> {
  /// Uses a Repository Interface without a workflow-wide state owner.
  ShippingSelectionViewModelProvider._({
    required ShippingSelectionViewModelFamily super.from,
    required ShippingSelectionInput super.argument,
  }) : super(
         retry: null,
         name: r'shippingSelectionViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$shippingSelectionViewModelHash();

  @override
  String toString() {
    return r'shippingSelectionViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ShippingSelectionViewModel create() => ShippingSelectionViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ShippingSelectionState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ShippingSelectionState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is ShippingSelectionViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$shippingSelectionViewModelHash() => r'ad77e403d6a93982f39b7fbc7b5d6f031cb585d5';

/// Uses a Repository Interface without a workflow-wide state owner.

final class ShippingSelectionViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          ShippingSelectionViewModel,
          ShippingSelectionState,
          ShippingSelectionState,
          ShippingSelectionState,
          ShippingSelectionInput
        > {
  ShippingSelectionViewModelFamily._()
    : super(
        retry: null,
        name: r'shippingSelectionViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Uses a Repository Interface without a workflow-wide state owner.

  ShippingSelectionViewModelProvider call(ShippingSelectionInput input) =>
      ShippingSelectionViewModelProvider._(argument: input, from: this);

  @override
  String toString() => r'shippingSelectionViewModelProvider';
}

/// Uses a Repository Interface without a workflow-wide state owner.

abstract class _$ShippingSelectionViewModel extends $Notifier<ShippingSelectionState> {
  late final _$args = ref.$arg as ShippingSelectionInput;
  ShippingSelectionInput get input => _$args;

  ShippingSelectionState build(ShippingSelectionInput input);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ShippingSelectionState, ShippingSelectionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ShippingSelectionState, ShippingSelectionState>,
              ShippingSelectionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
