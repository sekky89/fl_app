// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sorting_flow_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns sorting selections and logical mutation identities until flow exit.

@ProviderFor(SortingFlowStore)
final sortingFlowStoreProvider = SortingFlowStoreProvider._();

/// Owns sorting selections and logical mutation identities until flow exit.
final class SortingFlowStoreProvider
    extends $NotifierProvider<SortingFlowStore, SortingFlowState> {
  /// Owns sorting selections and logical mutation identities until flow exit.
  SortingFlowStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sortingFlowStoreProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sortingFlowStoreHash();

  @$internal
  @override
  SortingFlowStore create() => SortingFlowStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SortingFlowState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SortingFlowState>(value),
    );
  }
}

String _$sortingFlowStoreHash() => r'311e2d4aaadfd0c18963a5a428e8dffa9608abc1';

/// Owns sorting selections and logical mutation identities until flow exit.

abstract class _$SortingFlowStore extends $Notifier<SortingFlowState> {
  SortingFlowState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SortingFlowState, SortingFlowState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SortingFlowState, SortingFlowState>,
              SortingFlowState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
