// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'imports_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The imports flow's independent access boundary.

@ProviderFor(importsRepository)
final importsRepositoryProvider = ImportsRepositoryProvider._();

/// The imports flow's independent access boundary.

final class ImportsRepositoryProvider
    extends $FunctionalProvider<ImportsRepository, ImportsRepository, ImportsRepository>
    with $Provider<ImportsRepository> {
  /// The imports flow's independent access boundary.
  ImportsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'importsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$importsRepositoryHash();

  @$internal
  @override
  $ProviderElement<ImportsRepository> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  ImportsRepository create(Ref ref) {
    return importsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ImportsRepository value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ImportsRepository>(value));
  }
}

String _$importsRepositoryHash() => r'f96172500ba3ea326913adf9759bcf6fe4fc3737';
