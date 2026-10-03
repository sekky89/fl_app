// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_locale_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// App-lifetime owner of the locale shared by presentation and HTTP consumers.

@ProviderFor(AppLocaleController)
final appLocaleControllerProvider = AppLocaleControllerProvider._();

/// App-lifetime owner of the locale shared by presentation and HTTP consumers.
final class AppLocaleControllerProvider
    extends $NotifierProvider<AppLocaleController, ResolvedAppLocale> {
  /// App-lifetime owner of the locale shared by presentation and HTTP consumers.
  AppLocaleControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appLocaleControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appLocaleControllerHash();

  @$internal
  @override
  AppLocaleController create() => AppLocaleController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ResolvedAppLocale value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ResolvedAppLocale>(value),
    );
  }
}

String _$appLocaleControllerHash() =>
    r'971b63acf1ab0866b5c694e103d3b2749aa2fdc8';

/// App-lifetime owner of the locale shared by presentation and HTTP consumers.

abstract class _$AppLocaleController extends $Notifier<ResolvedAppLocale> {
  ResolvedAppLocale build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ResolvedAppLocale, ResolvedAppLocale>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ResolvedAppLocale, ResolvedAppLocale>,
              ResolvedAppLocale,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
