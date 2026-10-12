// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sorting_partner_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum partner contract supplied by its owning flow.

@ProviderFor(SortingPartnerViewModel)
final sortingPartnerViewModelProvider = SortingPartnerViewModelProvider._();

/// Uses only the minimum partner contract supplied by its owning flow.
final class SortingPartnerViewModelProvider
    extends
        $NotifierProvider<SortingPartnerViewModel, SortingPartnerViewState> {
  /// Uses only the minimum partner contract supplied by its owning flow.
  SortingPartnerViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sortingPartnerViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sortingPartnerViewModelHash();

  @$internal
  @override
  SortingPartnerViewModel create() => SortingPartnerViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SortingPartnerViewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SortingPartnerViewState>(value),
    );
  }
}

String _$sortingPartnerViewModelHash() =>
    r'1e56a87f39b0c4e911bcbd421ce099cb642b74eb';

/// Uses only the minimum partner contract supplied by its owning flow.

abstract class _$SortingPartnerViewModel
    extends $Notifier<SortingPartnerViewState> {
  SortingPartnerViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<SortingPartnerViewState, SortingPartnerViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SortingPartnerViewState, SortingPartnerViewState>,
              SortingPartnerViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
