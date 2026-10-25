// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_selection_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Shared display and interaction behavior, independent of concrete flows.

@ProviderFor(ItemSelectionViewModel)
final itemSelectionViewModelProvider = ItemSelectionViewModelFamily._();

/// Shared display and interaction behavior, independent of concrete flows.
final class ItemSelectionViewModelProvider extends $NotifierProvider<ItemSelectionViewModel, ItemSelectionViewState> {
  /// Shared display and interaction behavior, independent of concrete flows.
  ItemSelectionViewModelProvider._({
    required ItemSelectionViewModelFamily super.from,
    required ItemScreenKind super.argument,
  }) : super(
         retry: null,
         name: r'itemSelectionViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$itemSelectionViewModelHash();

  @override
  String toString() {
    return r'itemSelectionViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ItemSelectionViewModel create() => ItemSelectionViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ItemSelectionViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ItemSelectionViewState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is ItemSelectionViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$itemSelectionViewModelHash() => r'f3a6793ff19a6978cc2e03f342d33131ef17efd6';

/// Shared display and interaction behavior, independent of concrete flows.

final class ItemSelectionViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          ItemSelectionViewModel,
          ItemSelectionViewState,
          ItemSelectionViewState,
          ItemSelectionViewState,
          ItemScreenKind
        > {
  ItemSelectionViewModelFamily._()
    : super(
        retry: null,
        name: r'itemSelectionViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Shared display and interaction behavior, independent of concrete flows.

  ItemSelectionViewModelProvider call(ItemScreenKind kind) =>
      ItemSelectionViewModelProvider._(argument: kind, from: this);

  @override
  String toString() => r'itemSelectionViewModelProvider';
}

/// Shared display and interaction behavior, independent of concrete flows.

abstract class _$ItemSelectionViewModel extends $Notifier<ItemSelectionViewState> {
  late final _$args = ref.$arg as ItemScreenKind;
  ItemScreenKind get kind => _$args;

  ItemSelectionViewState build(ItemScreenKind kind);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ItemSelectionViewState, ItemSelectionViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ItemSelectionViewState, ItemSelectionViewState>,
              ItemSelectionViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
