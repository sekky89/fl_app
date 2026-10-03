// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_overlay_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns only global notification ordering. Rendering remains in `AppOverlayHost`.

@ProviderFor(AppOverlayController)
final appOverlayControllerProvider = AppOverlayControllerProvider._();

/// Owns only global notification ordering. Rendering remains in `AppOverlayHost`.
final class AppOverlayControllerProvider
    extends $NotifierProvider<AppOverlayController, AppOverlayState> {
  /// Owns only global notification ordering. Rendering remains in `AppOverlayHost`.
  AppOverlayControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appOverlayControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appOverlayControllerHash();

  @$internal
  @override
  AppOverlayController create() => AppOverlayController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppOverlayState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppOverlayState>(value),
    );
  }
}

String _$appOverlayControllerHash() =>
    r'5acc318e892b3404b3ae228b525c5b921ea1b8d8';

/// Owns only global notification ordering. Rendering remains in `AppOverlayHost`.

abstract class _$AppOverlayController extends $Notifier<AppOverlayState> {
  AppOverlayState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AppOverlayState, AppOverlayState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AppOverlayState, AppOverlayState>,
              AppOverlayState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
