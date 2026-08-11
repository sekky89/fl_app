// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_clock_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// App-owned wall-clock boundary.
///
/// Production uses the system clock. Tests and deterministic harnesses replace
/// this provider instead of depending on the process wall clock.

@ProviderFor(appClock)
final appClockProvider = AppClockProvider._();

/// App-owned wall-clock boundary.
///
/// Production uses the system clock. Tests and deterministic harnesses replace
/// this provider instead of depending on the process wall clock.

final class AppClockProvider extends $FunctionalProvider<Clock, Clock, Clock>
    with $Provider<Clock> {
  /// App-owned wall-clock boundary.
  ///
  /// Production uses the system clock. Tests and deterministic harnesses replace
  /// this provider instead of depending on the process wall clock.
  AppClockProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appClockProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appClockHash();

  @$internal
  @override
  $ProviderElement<Clock> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Clock create(Ref ref) {
    return appClock(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Clock value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Clock>(value),
    );
  }
}

String _$appClockHash() => r'b53dd2cd85a5712fc0384fbad71c154e4e2be381';
