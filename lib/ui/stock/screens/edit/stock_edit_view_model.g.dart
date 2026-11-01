// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_edit_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns this screen’s reads, actions and navigation effects.

@ProviderFor(StockEditViewModel)
final stockEditViewModelProvider = StockEditViewModelFamily._();

/// Owns this screen’s reads, actions and navigation effects.
final class StockEditViewModelProvider extends $NotifierProvider<StockEditViewModel, StockEditViewState> {
  /// Owns this screen’s reads, actions and navigation effects.
  StockEditViewModelProvider._({required StockEditViewModelFamily super.from, required (int, int) super.argument})
    : super(
        retry: null,
        name: r'stockEditViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$stockEditViewModelHash();

  @override
  String toString() {
    return r'stockEditViewModelProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  StockEditViewModel create() => StockEditViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StockEditViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<StockEditViewState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is StockEditViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$stockEditViewModelHash() => r'd30e058bf54d7752a4d387be59b15a2abc807f35';

/// Owns this screen’s reads, actions and navigation effects.

final class StockEditViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          StockEditViewModel,
          StockEditViewState,
          StockEditViewState,
          StockEditViewState,
          (int, int)
        > {
  StockEditViewModelFamily._()
    : super(
        retry: null,
        name: r'stockEditViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns this screen’s reads, actions and navigation effects.

  StockEditViewModelProvider call(int ownerOrgId, int selectedStockId) =>
      StockEditViewModelProvider._(argument: (ownerOrgId, selectedStockId), from: this);

  @override
  String toString() => r'stockEditViewModelProvider';
}

/// Owns this screen’s reads, actions and navigation effects.

abstract class _$StockEditViewModel extends $Notifier<StockEditViewState> {
  late final _$args = ref.$arg as (int, int);
  int get ownerOrgId => _$args.$1;
  int get selectedStockId => _$args.$2;

  StockEditViewState build(int ownerOrgId, int selectedStockId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<StockEditViewState, StockEditViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<StockEditViewState, StockEditViewState>,
              StockEditViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}
