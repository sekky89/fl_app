// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receiving_item_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum item contract supplied by its owning flow.

@ProviderFor(ReceivingItemViewModel)
final receivingItemViewModelProvider = ReceivingItemViewModelProvider._();

/// Uses only the minimum item contract supplied by its owning flow.
final class ReceivingItemViewModelProvider
    extends $NotifierProvider<ReceivingItemViewModel, ReceivingItemViewState> {
  /// Uses only the minimum item contract supplied by its owning flow.
  ReceivingItemViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'receivingItemViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$receivingItemViewModelHash();

  @$internal
  @override
  ReceivingItemViewModel create() => ReceivingItemViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReceivingItemViewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReceivingItemViewState>(value),
    );
  }
}

String _$receivingItemViewModelHash() =>
    r'c0825f826b1e506006bfaeb32dc9563eee4f17ee';

/// Uses only the minimum item contract supplied by its owning flow.

abstract class _$ReceivingItemViewModel
    extends $Notifier<ReceivingItemViewState> {
  ReceivingItemViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<ReceivingItemViewState, ReceivingItemViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ReceivingItemViewState, ReceivingItemViewState>,
              ReceivingItemViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
