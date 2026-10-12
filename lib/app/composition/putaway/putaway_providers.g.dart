// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'putaway_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Composes only the data operations used by the putaway flow.

@ProviderFor(putawayRepository)
final putawayRepositoryProvider = PutawayRepositoryProvider._();

/// Composes only the data operations used by the putaway flow.

final class PutawayRepositoryProvider
    extends
        $FunctionalProvider<
          PutawayRepository,
          PutawayRepository,
          PutawayRepository
        >
    with $Provider<PutawayRepository> {
  /// Composes only the data operations used by the putaway flow.
  PutawayRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'putawayRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$putawayRepositoryHash();

  @$internal
  @override
  $ProviderElement<PutawayRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PutawayRepository create(Ref ref) {
    return putawayRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PutawayRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PutawayRepository>(value),
    );
  }
}

String _$putawayRepositoryHash() => r'82904433b0837108efa220f22c163766ea6c8ccc';
