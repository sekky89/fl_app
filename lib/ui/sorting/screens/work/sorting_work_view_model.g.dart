// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sorting_work_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns screen reads and updates through its Repository Interface.

@ProviderFor(SortingWorkViewModel)
final sortingWorkViewModelProvider = SortingWorkViewModelFamily._();

/// Owns screen reads and updates through its Repository Interface.
final class SortingWorkViewModelProvider extends $NotifierProvider<SortingWorkViewModel, SortingWorkViewState> {
  /// Owns screen reads and updates through its Repository Interface.
  SortingWorkViewModelProvider._({
    required SortingWorkViewModelFamily super.from,
    required SortingWorkInput super.argument,
  }) : super(
         retry: null,
         name: r'sortingWorkViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$sortingWorkViewModelHash();

  @override
  String toString() {
    return r'sortingWorkViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  SortingWorkViewModel create() => SortingWorkViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SortingWorkViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<SortingWorkViewState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is SortingWorkViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$sortingWorkViewModelHash() => r'b6040e77df3f3b5e5a78640a6f87165b55acdd90';

/// Owns screen reads and updates through its Repository Interface.

final class SortingWorkViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          SortingWorkViewModel,
          SortingWorkViewState,
          SortingWorkViewState,
          SortingWorkViewState,
          SortingWorkInput
        > {
  SortingWorkViewModelFamily._()
    : super(
        retry: null,
        name: r'sortingWorkViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns screen reads and updates through its Repository Interface.

  SortingWorkViewModelProvider call(SortingWorkInput input) =>
      SortingWorkViewModelProvider._(argument: input, from: this);

  @override
  String toString() => r'sortingWorkViewModelProvider';
}

/// Owns screen reads and updates through its Repository Interface.

abstract class _$SortingWorkViewModel extends $Notifier<SortingWorkViewState> {
  late final _$args = ref.$arg as SortingWorkInput;
  SortingWorkInput get input => _$args;

  SortingWorkViewState build(SortingWorkInput input);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SortingWorkViewState, SortingWorkViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SortingWorkViewState, SortingWorkViewState>,
              SortingWorkViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
