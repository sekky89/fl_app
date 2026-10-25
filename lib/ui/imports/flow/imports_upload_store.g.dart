// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'imports_upload_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns one upload attempt and its two retry identities, never a history of payloads.

@ProviderFor(ImportsUploadStore)
final importsUploadStoreProvider = ImportsUploadStoreProvider._();

/// Owns one upload attempt and its two retry identities, never a history of payloads.
final class ImportsUploadStoreProvider extends $NotifierProvider<ImportsUploadStore, ImportsUploadState> {
  /// Owns one upload attempt and its two retry identities, never a history of payloads.
  ImportsUploadStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'importsUploadStoreProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$importsUploadStoreHash();

  @$internal
  @override
  ImportsUploadStore create() => ImportsUploadStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ImportsUploadState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ImportsUploadState>(value));
  }
}

String _$importsUploadStoreHash() => r'b3ff73d5b15f8645d8d0fde69ca33515315fb88d';

/// Owns one upload attempt and its two retry identities, never a history of payloads.

abstract class _$ImportsUploadStore extends $Notifier<ImportsUploadState> {
  ImportsUploadState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ImportsUploadState, ImportsUploadState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ImportsUploadState, ImportsUploadState>,
              ImportsUploadState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
