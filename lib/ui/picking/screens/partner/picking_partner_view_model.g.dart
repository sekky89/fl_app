// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'picking_partner_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum partner contract supplied by its owning flow.

@ProviderFor(PickingPartnerViewModel)
final pickingPartnerViewModelProvider = PickingPartnerViewModelProvider._();

/// Uses only the minimum partner contract supplied by its owning flow.
final class PickingPartnerViewModelProvider
    extends
        $NotifierProvider<PickingPartnerViewModel, PickingPartnerViewState> {
  /// Uses only the minimum partner contract supplied by its owning flow.
  PickingPartnerViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pickingPartnerViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pickingPartnerViewModelHash();

  @$internal
  @override
  PickingPartnerViewModel create() => PickingPartnerViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PickingPartnerViewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PickingPartnerViewState>(value),
    );
  }
}

String _$pickingPartnerViewModelHash() =>
    r'153c9c62ea07956a1b1e07178bdd589d8f75df4e';

/// Uses only the minimum partner contract supplied by its owning flow.

abstract class _$PickingPartnerViewModel
    extends $Notifier<PickingPartnerViewState> {
  PickingPartnerViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<PickingPartnerViewState, PickingPartnerViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PickingPartnerViewState, PickingPartnerViewState>,
              PickingPartnerViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
