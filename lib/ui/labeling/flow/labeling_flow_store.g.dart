// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'labeling_flow_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns labeling selections and logical mutation identities until flow exit.

@ProviderFor(LabelingFlowStore)
final labelingFlowStoreProvider = LabelingFlowStoreProvider._();

/// Owns labeling selections and logical mutation identities until flow exit.
final class LabelingFlowStoreProvider
    extends $NotifierProvider<LabelingFlowStore, LabelingFlowState> {
  /// Owns labeling selections and logical mutation identities until flow exit.
  LabelingFlowStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'labelingFlowStoreProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$labelingFlowStoreHash();

  @$internal
  @override
  LabelingFlowStore create() => LabelingFlowStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LabelingFlowState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LabelingFlowState>(value),
    );
  }
}

String _$labelingFlowStoreHash() => r'53d09f80ed98a04f1cc27d27ccfae231bb83c71f';

/// Owns labeling selections and logical mutation identities until flow exit.

abstract class _$LabelingFlowStore extends $Notifier<LabelingFlowState> {
  LabelingFlowState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LabelingFlowState, LabelingFlowState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LabelingFlowState, LabelingFlowState>,
              LabelingFlowState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
