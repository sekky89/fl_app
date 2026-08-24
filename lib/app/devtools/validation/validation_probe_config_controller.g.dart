// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'validation_probe_config_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// App-scoped probe configuration. Pending values become active atomically at
/// the next login-session boundary.

@ProviderFor(ValidationProbeConfigController)
final validationProbeConfigControllerProvider =
    ValidationProbeConfigControllerProvider._();

/// App-scoped probe configuration. Pending values become active atomically at
/// the next login-session boundary.
final class ValidationProbeConfigControllerProvider
    extends
        $NotifierProvider<
          ValidationProbeConfigController,
          ValidationProbeConfig
        > {
  /// App-scoped probe configuration. Pending values become active atomically at
  /// the next login-session boundary.
  ValidationProbeConfigControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'validationProbeConfigControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$validationProbeConfigControllerHash();

  @$internal
  @override
  ValidationProbeConfigController create() => ValidationProbeConfigController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ValidationProbeConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ValidationProbeConfig>(value),
    );
  }
}

String _$validationProbeConfigControllerHash() =>
    r'bb9204000c1c6cc9ed9673a485ba06d1c5d8bb1f';

/// App-scoped probe configuration. Pending values become active atomically at
/// the next login-session boundary.

abstract class _$ValidationProbeConfigController
    extends $Notifier<ValidationProbeConfig> {
  ValidationProbeConfig build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ValidationProbeConfig, ValidationProbeConfig>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ValidationProbeConfig, ValidationProbeConfig>,
              ValidationProbeConfig,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
