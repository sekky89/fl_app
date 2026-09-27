// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_review_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns review-screen commands while sharing the inventory flow's source of truth.

@ProviderFor(InventoryReviewViewModel)
final inventoryReviewViewModelProvider = InventoryReviewViewModelProvider._();

/// Owns review-screen commands while sharing the inventory flow's source of truth.
final class InventoryReviewViewModelProvider
    extends $NotifierProvider<InventoryReviewViewModel, InventoryReviewState> {
  /// Owns review-screen commands while sharing the inventory flow's source of truth.
  InventoryReviewViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryReviewViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryReviewViewModelHash();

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
}

String _$inventoryReviewViewModelHash() =>
    r'516744d2473c80effde6251af6af9da853da6418';

/// Owns review-screen commands while sharing the inventory flow's source of truth.

abstract class _$InventoryReviewViewModel
    extends $Notifier<InventoryReviewState> {
  InventoryReviewState build();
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
    return element.handleCreate(ref, build);
  }
}
