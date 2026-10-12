// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'labeling_partner_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum partner contract supplied by its owning flow.

@ProviderFor(LabelingPartnerViewModel)
final labelingPartnerViewModelProvider = LabelingPartnerViewModelProvider._();

/// Uses only the minimum partner contract supplied by its owning flow.
final class LabelingPartnerViewModelProvider
    extends
        $NotifierProvider<LabelingPartnerViewModel, LabelingPartnerViewState> {
  /// Uses only the minimum partner contract supplied by its owning flow.
  LabelingPartnerViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'labelingPartnerViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$labelingPartnerViewModelHash();

  @$internal
  @override
  LabelingPartnerViewModel create() => LabelingPartnerViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LabelingPartnerViewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LabelingPartnerViewState>(value),
    );
  }
}

String _$labelingPartnerViewModelHash() =>
    r'96797b265d064a58da34d2e68ab59f3113e67621';

/// Uses only the minimum partner contract supplied by its owning flow.

abstract class _$LabelingPartnerViewModel
    extends $Notifier<LabelingPartnerViewState> {
  LabelingPartnerViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<LabelingPartnerViewState, LabelingPartnerViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LabelingPartnerViewState, LabelingPartnerViewState>,
              LabelingPartnerViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
