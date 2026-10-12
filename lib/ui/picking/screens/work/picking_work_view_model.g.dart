// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'picking_work_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum work contract supplied by its owning flow.

@ProviderFor(PickingWorkViewModel)
final pickingWorkViewModelProvider = PickingWorkViewModelProvider._();

/// Uses only the minimum work contract supplied by its owning flow.
final class PickingWorkViewModelProvider
    extends $NotifierProvider<PickingWorkViewModel, PickingWorkViewState> {
  /// Uses only the minimum work contract supplied by its owning flow.
  PickingWorkViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pickingWorkViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pickingWorkViewModelHash();

  @$internal
  @override
  PickingWorkViewModel create() => PickingWorkViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PickingWorkViewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PickingWorkViewState>(value),
    );
  }
}

String _$pickingWorkViewModelHash() =>
    r'cc9ba3dd7cb4fc52460d2931a002e567b8e7fe31';

/// Uses only the minimum work contract supplied by its owning flow.

abstract class _$PickingWorkViewModel extends $Notifier<PickingWorkViewState> {
  PickingWorkViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PickingWorkViewState, PickingWorkViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PickingWorkViewState, PickingWorkViewState>,
              PickingWorkViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
