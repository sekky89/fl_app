// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_review_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns review-screen commands while sharing the inventory flow's source of truth.

@ProviderFor(InventoryReviewViewModel)
final inventoryReviewViewModelProvider = InventoryReviewViewModelFamily._();

/// Owns review-screen commands while sharing the inventory flow's source of truth.
final class InventoryReviewViewModelProvider
    extends $NotifierProvider<InventoryReviewViewModel, InventoryReviewState> {
  /// Owns review-screen commands while sharing the inventory flow's source of truth.
  InventoryReviewViewModelProvider._({
    required InventoryReviewViewModelFamily super.from,
    required FlowInstanceId super.argument,
  }) : super(
         retry: null,
         name: r'inventoryReviewViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$inventoryReviewViewModelHash();

  @override
  String toString() {
    return r'inventoryReviewViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  InventoryReviewViewModel create() => InventoryReviewViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryReviewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryReviewState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is InventoryReviewViewModelProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$inventoryReviewViewModelHash() =>
    r'7405c8bc410be9524c493a66f49ba0e3a50294fe';

/// Owns review-screen commands while sharing the inventory flow's source of truth.

final class InventoryReviewViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          InventoryReviewViewModel,
          InventoryReviewState,
          InventoryReviewState,
          InventoryReviewState,
          FlowInstanceId
        > {
  InventoryReviewViewModelFamily._()
    : super(
        retry: null,
        name: r'inventoryReviewViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns review-screen commands while sharing the inventory flow's source of truth.

  InventoryReviewViewModelProvider call(FlowInstanceId flowInstanceId) =>
      InventoryReviewViewModelProvider._(argument: flowInstanceId, from: this);

  @override
  String toString() => r'inventoryReviewViewModelProvider';
}

/// Owns review-screen commands while sharing the inventory flow's source of truth.

abstract class _$InventoryReviewViewModel
    extends $Notifier<InventoryReviewState> {
  late final _$args = ref.$arg as FlowInstanceId;
  FlowInstanceId get flowInstanceId => _$args;

  InventoryReviewState build(FlowInstanceId flowInstanceId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<InventoryReviewState, InventoryReviewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<InventoryReviewState, InventoryReviewState>,
              InventoryReviewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
