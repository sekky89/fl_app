import 'dart:async';
import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_locale_provider.g.dart';

/// The locale resolved for all app-scoped consumers.
///
/// Keeping the Flutter locale and HTTP language value on the same typed value
/// prevents UI and transport configuration from resolving the platform locale
/// independently.
enum ResolvedAppLocale {
  /// Japanese presentation and transport language.
  japanese(Locale('ja'), 'ja'),

  /// English presentation and transport language, also used as the fallback.
  english(Locale('en'), 'en');

  const ResolvedAppLocale(this.locale, this.acceptLanguage);

  /// Flutter locale used by application localization delegates.
  final Locale locale;

  /// Language code supplied to HTTP requests.
  final String acceptLanguage;

  /// Uses Japanese when the preferred platform language is Japanese; otherwise English.
  static ResolvedAppLocale fromPlatformLocales(List<Locale> locales) {
    if (locales.isNotEmpty && locales.first.languageCode.toLowerCase() == 'ja') {
      return japanese;
    }
    return english;
  }
}

/// App-lifetime owner of the locale shared by presentation and HTTP consumers.
@Riverpod(keepAlive: true)
final class AppLocaleController extends _$AppLocaleController {
  @override
  ResolvedAppLocale build() => ResolvedAppLocale.fromPlatformLocales(PlatformDispatcher.instance.locales);

  /// Re-resolves the shared locale when the platform language preference changes.
  void platformLocalesChanged(List<Locale>? locales) {
    state = ResolvedAppLocale.fromPlatformLocales(locales ?? const <Locale>[]);
  }
}

/// Bridges Flutter's runtime locale notification into App-scope state.
final class AppLocaleBinding extends ConsumerStatefulWidget {
  /// Creates a lifecycle bridge around the localized application subtree.
  const AppLocaleBinding({required this.child, super.key});

  /// Application subtree that receives the resolved locale.
  final Widget child;

  @override
  ConsumerState<AppLocaleBinding> createState() => _AppLocaleBindingState();
}

final class _AppLocaleBindingState extends ConsumerState<AppLocaleBinding> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // The test binding and embedders may expose a locale that differs from the
    // root dart:ui dispatcher during provider construction.
    unawaited(
      Future<void>.microtask(
        () => ref
            .read(appLocaleControllerProvider.notifier)
            .platformLocalesChanged(WidgetsBinding.instance.platformDispatcher.locales),
      ),
    );
  }

  @override
  void didChangeLocales(List<Locale>? locales) {
    ref.read(appLocaleControllerProvider.notifier).platformLocalesChanged(locales);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
