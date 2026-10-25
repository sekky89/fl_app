// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'imports_settings_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns screen interaction and delegates business actions to its Flow.

@ProviderFor(ImportsSettingsViewModel)
final importsSettingsViewModelProvider = ImportsSettingsViewModelProvider._();

/// Owns screen interaction and delegates business actions to its Flow.
final class ImportsSettingsViewModelProvider
    extends $NotifierProvider<ImportsSettingsViewModel, ImportsSettingsViewState> {
  /// Owns screen interaction and delegates business actions to its Flow.
  ImportsSettingsViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'importsSettingsViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$importsSettingsViewModelHash();

  @$internal
  @override
  ImportsSettingsViewModel create() => ImportsSettingsViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ImportsSettingsViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ImportsSettingsViewState>(value));
  }
}

String _$importsSettingsViewModelHash() => r'c031fa55e7f025de79a258c63e95e32f098e65a8';

/// Owns screen interaction and delegates business actions to its Flow.

abstract class _$ImportsSettingsViewModel extends $Notifier<ImportsSettingsViewState> {
  ImportsSettingsViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ImportsSettingsViewState, ImportsSettingsViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ImportsSettingsViewState, ImportsSettingsViewState>,
              ImportsSettingsViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
