// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'picking_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Composes only the data operations used by the picking flow.

@ProviderFor(pickingRepository)
final pickingRepositoryProvider = PickingRepositoryProvider._();

/// Composes only the data operations used by the picking flow.

final class PickingRepositoryProvider
    extends
        $FunctionalProvider<
          PickingRepository,
          PickingRepository,
          PickingRepository
        >
    with $Provider<PickingRepository> {
  /// Composes only the data operations used by the picking flow.
  PickingRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pickingRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pickingRepositoryHash();

  @$internal
  @override
  $ProviderElement<PickingRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PickingRepository create(Ref ref) {
    return pickingRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PickingRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PickingRepository>(value),
    );
  }
}

String _$pickingRepositoryHash() => r'0ece8b13cfe8bb3ee61cc987a271788397d0f93b';
