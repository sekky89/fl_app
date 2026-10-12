// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receiving_partner_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum partner contract supplied by its owning flow.

@ProviderFor(ReceivingPartnerViewModel)
final receivingPartnerViewModelProvider = ReceivingPartnerViewModelProvider._();

/// Uses only the minimum partner contract supplied by its owning flow.
final class ReceivingPartnerViewModelProvider
    extends
        $NotifierProvider<
          ReceivingPartnerViewModel,
          ReceivingPartnerViewState
        > {
  /// Uses only the minimum partner contract supplied by its owning flow.
  ReceivingPartnerViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'receivingPartnerViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$receivingPartnerViewModelHash();

  @$internal
  @override
  ReceivingPartnerViewModel create() => ReceivingPartnerViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReceivingPartnerViewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReceivingPartnerViewState>(value),
    );
  }
}

String _$receivingPartnerViewModelHash() =>
    r'3bde3e32aa48e38e3a340678a5ca73f7f0332e93';

/// Uses only the minimum partner contract supplied by its owning flow.

abstract class _$ReceivingPartnerViewModel
    extends $Notifier<ReceivingPartnerViewState> {
  ReceivingPartnerViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<ReceivingPartnerViewState, ReceivingPartnerViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ReceivingPartnerViewState, ReceivingPartnerViewState>,
              ReceivingPartnerViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
