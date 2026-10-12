// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'imports_upload_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Depends exclusively on the upload port.

@ProviderFor(ImportsUploadViewModel)
final importsUploadViewModelProvider = ImportsUploadViewModelProvider._();

/// Depends exclusively on the upload port.
final class ImportsUploadViewModelProvider
    extends $NotifierProvider<ImportsUploadViewModel, ImportsUploadViewState> {
  /// Depends exclusively on the upload port.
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
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ImportsUploadViewState>(value),
    );
  }
}

String _$importsUploadViewModelHash() =>
    r'83b9f33e49449674492b109c64faad204188c4a4';

/// Depends exclusively on the upload port.

abstract class _$ImportsUploadViewModel
    extends $Notifier<ImportsUploadViewState> {
  ImportsUploadViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<ImportsUploadViewState, ImportsUploadViewState>;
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
