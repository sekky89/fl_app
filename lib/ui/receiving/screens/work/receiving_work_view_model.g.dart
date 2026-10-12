// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receiving_work_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum work contract supplied by its owning flow.

@ProviderFor(ReceivingWorkViewModel)
final receivingWorkViewModelProvider = ReceivingWorkViewModelProvider._();

/// Uses only the minimum work contract supplied by its owning flow.
final class ReceivingWorkViewModelProvider
    extends $NotifierProvider<ReceivingWorkViewModel, ReceivingWorkViewState> {
  /// Uses only the minimum work contract supplied by its owning flow.
  ReceivingWorkViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'receivingWorkViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$receivingWorkViewModelHash();

  @$internal
  @override
  ReceivingWorkViewModel create() => ReceivingWorkViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReceivingWorkViewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReceivingWorkViewState>(value),
    );
  }
}

String _$receivingWorkViewModelHash() =>
    r'9a0a6b398126173c723e5587e6cef68e84ea08aa';

/// Uses only the minimum work contract supplied by its owning flow.

abstract class _$ReceivingWorkViewModel
    extends $Notifier<ReceivingWorkViewState> {
  ReceivingWorkViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<ReceivingWorkViewState, ReceivingWorkViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ReceivingWorkViewState, ReceivingWorkViewState>,
              ReceivingWorkViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
