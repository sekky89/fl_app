// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'imports_settings_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Depends exclusively on the settings port.

@ProviderFor(ImportsSettingsViewModel)
final importsSettingsViewModelProvider = ImportsSettingsViewModelProvider._();

/// Depends exclusively on the settings port.
final class ImportsSettingsViewModelProvider
    extends
        $NotifierProvider<ImportsSettingsViewModel, ImportsSettingsViewState> {
  /// Depends exclusively on the settings port.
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
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ImportsSettingsViewState>(value),
    );
  }
}

String _$importsSettingsViewModelHash() =>
    r'd8ec03e1dc55239fbc9432b18717008bd67fd5d0';

/// Depends exclusively on the settings port.

abstract class _$ImportsSettingsViewModel
    extends $Notifier<ImportsSettingsViewState> {
  ImportsSettingsViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<ImportsSettingsViewState, ImportsSettingsViewState>;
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
