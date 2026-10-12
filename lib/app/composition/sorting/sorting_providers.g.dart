// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sorting_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Composes only the data operations used by the sorting flow.

@ProviderFor(sortingRepository)
final sortingRepositoryProvider = SortingRepositoryProvider._();

/// Composes only the data operations used by the sorting flow.

final class SortingRepositoryProvider
    extends
        $FunctionalProvider<
          SortingRepository,
          SortingRepository,
          SortingRepository
        >
    with $Provider<SortingRepository> {
  /// Composes only the data operations used by the sorting flow.
  SortingRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sortingRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sortingRepositoryHash();

  @$internal
  @override
  $ProviderElement<SortingRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SortingRepository create(Ref ref) {
    return sortingRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SortingRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SortingRepository>(value),
    );
  }
}

String _$sortingRepositoryHash() => r'8e6f3139ca67e1a0607f73c1a88a0bcbd73bc716';
