// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'imports_upload_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns screen interaction and delegates business actions to its Flow.

@ProviderFor(ImportsUploadViewModel)
final importsUploadViewModelProvider = ImportsUploadViewModelProvider._();

/// Owns screen interaction and delegates business actions to its Flow.
final class ImportsUploadViewModelProvider extends $NotifierProvider<ImportsUploadViewModel, ImportsUploadViewState> {
  /// Owns screen interaction and delegates business actions to its Flow.
  ImportsUploadViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'importsUploadViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$importsUploadViewModelHash();

  @$internal
  @override
  ImportsUploadViewModel create() => ImportsUploadViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ImportsUploadViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ImportsUploadViewState>(value));
  }
}

String _$importsUploadViewModelHash() => r'ae5ee2deac6c0105cfe35627df47e95accd7a1b8';

/// Owns screen interaction and delegates business actions to its Flow.

abstract class _$ImportsUploadViewModel extends $Notifier<ImportsUploadViewState> {
  ImportsUploadViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ImportsUploadViewState, ImportsUploadViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ImportsUploadViewState, ImportsUploadViewState>,
              ImportsUploadViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
