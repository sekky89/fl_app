// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'picking_flow_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns picking selections and logical mutation identities until flow exit.

@ProviderFor(PickingFlowStore)
final pickingFlowStoreProvider = PickingFlowStoreProvider._();

/// Owns picking selections and logical mutation identities until flow exit.
final class PickingFlowStoreProvider
    extends $NotifierProvider<PickingFlowStore, PickingFlowState> {
  /// Owns picking selections and logical mutation identities until flow exit.
  PickingFlowStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pickingFlowStoreProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pickingFlowStoreHash();

  @$internal
  @override
  PickingFlowStore create() => PickingFlowStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PickingFlowState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PickingFlowState>(value),
    );
  }
}

String _$pickingFlowStoreHash() => r'0cde08ff1ad71fc234a577a7375cf81b3276464a';

/// Owns picking selections and logical mutation identities until flow exit.

abstract class _$PickingFlowStore extends $Notifier<PickingFlowState> {
  PickingFlowState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PickingFlowState, PickingFlowState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PickingFlowState, PickingFlowState>,
              PickingFlowState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
