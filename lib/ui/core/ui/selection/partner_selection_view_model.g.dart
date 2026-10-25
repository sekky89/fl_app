// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'partner_selection_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Shared display and interaction behavior, independent of concrete flows.

@ProviderFor(PartnerSelectionViewModel)
final partnerSelectionViewModelProvider = PartnerSelectionViewModelFamily._();

/// Shared display and interaction behavior, independent of concrete flows.
final class PartnerSelectionViewModelProvider
    extends $NotifierProvider<PartnerSelectionViewModel, PartnerSelectionViewState> {
  /// Shared display and interaction behavior, independent of concrete flows.
  PartnerSelectionViewModelProvider._({
    required PartnerSelectionViewModelFamily super.from,
    required PartnerScreenKind super.argument,
  }) : super(
         retry: null,
         name: r'partnerSelectionViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$partnerSelectionViewModelHash();

  @override
  String toString() {
    return r'partnerSelectionViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PartnerSelectionViewModel create() => PartnerSelectionViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PartnerSelectionViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<PartnerSelectionViewState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is PartnerSelectionViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$partnerSelectionViewModelHash() => r'6a05c96bbac135114df297742d15fb5d84f2ed68';

/// Shared display and interaction behavior, independent of concrete flows.

final class PartnerSelectionViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          PartnerSelectionViewModel,
          PartnerSelectionViewState,
          PartnerSelectionViewState,
          PartnerSelectionViewState,
          PartnerScreenKind
        > {
  PartnerSelectionViewModelFamily._()
    : super(
        retry: null,
        name: r'partnerSelectionViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Shared display and interaction behavior, independent of concrete flows.

  PartnerSelectionViewModelProvider call(PartnerScreenKind kind) =>
      PartnerSelectionViewModelProvider._(argument: kind, from: this);

  @override
  String toString() => r'partnerSelectionViewModelProvider';
}

/// Shared display and interaction behavior, independent of concrete flows.

abstract class _$PartnerSelectionViewModel extends $Notifier<PartnerSelectionViewState> {
  late final _$args = ref.$arg as PartnerScreenKind;
  PartnerScreenKind get kind => _$args;

  PartnerSelectionViewState build(PartnerScreenKind kind);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PartnerSelectionViewState, PartnerSelectionViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PartnerSelectionViewState, PartnerSelectionViewState>,
              PartnerSelectionViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
