// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'putaway_flow_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns putaway selections and logical mutation identities until flow exit.

@ProviderFor(PutawayFlowStore)
final putawayFlowStoreProvider = PutawayFlowStoreProvider._();

/// Owns putaway selections and logical mutation identities until flow exit.
final class PutawayFlowStoreProvider
    extends $NotifierProvider<PutawayFlowStore, PutawayFlowState> {
  /// Owns putaway selections and logical mutation identities until flow exit.
  PutawayFlowStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'putawayFlowStoreProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$putawayFlowStoreHash();

  @$internal
  @override
  PutawayFlowStore create() => PutawayFlowStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PutawayFlowState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PutawayFlowState>(value),
    );
  }
}

String _$putawayFlowStoreHash() => r'fd147a8c4ba6215f929e1aa174095899fa6d9967';

/// Owns putaway selections and logical mutation identities until flow exit.

abstract class _$PutawayFlowStore extends $Notifier<PutawayFlowState> {
  PutawayFlowState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PutawayFlowState, PutawayFlowState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PutawayFlowState, PutawayFlowState>,
              PutawayFlowState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
