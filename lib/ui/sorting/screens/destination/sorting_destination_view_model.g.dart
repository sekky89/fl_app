// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sorting_destination_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns local screen behavior and delegates business actions to its dedicated flow.

@ProviderFor(SortingDestinationViewModel)
final sortingDestinationViewModelProvider = SortingDestinationViewModelFamily._();

/// Owns local screen behavior and delegates business actions to its dedicated flow.
final class SortingDestinationViewModelProvider
    extends $NotifierProvider<SortingDestinationViewModel, SortingDestinationViewState> {
  /// Owns local screen behavior and delegates business actions to its dedicated flow.
  SortingDestinationViewModelProvider._({
    required SortingDestinationViewModelFamily super.from,
    required SortingDestinationInput super.argument,
  }) : super(
         retry: null,
         name: r'sortingDestinationViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$sortingDestinationViewModelHash();

  @override
  String toString() {
    return r'sortingDestinationViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  SortingDestinationViewModel create() => SortingDestinationViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SortingDestinationViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<SortingDestinationViewState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is SortingDestinationViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$sortingDestinationViewModelHash() => r'89a122236a44efdebedb8c0c1c38ad3bb0530068';

/// Owns local screen behavior and delegates business actions to its dedicated flow.

final class SortingDestinationViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          SortingDestinationViewModel,
          SortingDestinationViewState,
          SortingDestinationViewState,
          SortingDestinationViewState,
          SortingDestinationInput
        > {
  SortingDestinationViewModelFamily._()
    : super(
        retry: null,
        name: r'sortingDestinationViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns local screen behavior and delegates business actions to its dedicated flow.

  SortingDestinationViewModelProvider call(SortingDestinationInput input) =>
      SortingDestinationViewModelProvider._(argument: input, from: this);

  @override
  String toString() => r'sortingDestinationViewModelProvider';
}

/// Owns local screen behavior and delegates business actions to its dedicated flow.

abstract class _$SortingDestinationViewModel extends $Notifier<SortingDestinationViewState> {
  late final _$args = ref.$arg as SortingDestinationInput;
  SortingDestinationInput get input => _$args;

  SortingDestinationViewState build(SortingDestinationInput input);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SortingDestinationViewState, SortingDestinationViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SortingDestinationViewState, SortingDestinationViewState>,
              SortingDestinationViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
