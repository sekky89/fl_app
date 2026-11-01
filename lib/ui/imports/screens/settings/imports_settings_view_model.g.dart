// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'imports_settings_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns this screen’s reads, actions and navigation effects.

@ProviderFor(ImportsSettingsViewModel)
final importsSettingsViewModelProvider = ImportsSettingsViewModelFamily._();

/// Owns this screen’s reads, actions and navigation effects.
final class ImportsSettingsViewModelProvider
    extends $NotifierProvider<ImportsSettingsViewModel, ImportsSettingsViewState> {
  /// Owns this screen’s reads, actions and navigation effects.
  ImportsSettingsViewModelProvider._({
    required ImportsSettingsViewModelFamily super.from,
    required (int, {int? officeId}) super.argument,
  }) : super(
         retry: null,
         name: r'importsSettingsViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$importsSettingsViewModelHash();

  @override
  String toString() {
    return r'importsSettingsViewModelProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  ImportsSettingsViewModel create() => ImportsSettingsViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ImportsSettingsViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ImportsSettingsViewState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is ImportsSettingsViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$importsSettingsViewModelHash() => r'6aa8387364cf1fd07e5370623f2ffb878389c116';

/// Owns this screen’s reads, actions and navigation effects.

final class ImportsSettingsViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          ImportsSettingsViewModel,
          ImportsSettingsViewState,
          ImportsSettingsViewState,
          ImportsSettingsViewState,
          (int, {int? officeId})
        > {
  ImportsSettingsViewModelFamily._()
    : super(
        retry: null,
        name: r'importsSettingsViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns this screen’s reads, actions and navigation effects.

  ImportsSettingsViewModelProvider call(int partnerId, {int? officeId}) =>
      ImportsSettingsViewModelProvider._(argument: (partnerId, officeId: officeId), from: this);

  @override
  String toString() => r'importsSettingsViewModelProvider';
}

/// Owns this screen’s reads, actions and navigation effects.

abstract class _$ImportsSettingsViewModel extends $Notifier<ImportsSettingsViewState> {
  late final _$args = ref.$arg as (int, {int? officeId});
  int get partnerId => _$args.$1;
  int? get officeId => _$args.officeId;

  ImportsSettingsViewState build(int partnerId, {int? officeId});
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
    return element.handleCreate(ref, () => build(_$args.$1, officeId: _$args.officeId));
  }
}
