import 'package:fl_app/app/locale/app_locale_provider.dart';
import 'package:fl_app/app/composition/inventory/inventory_api_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('resolves Japanese only when the preferred platform locale is Japanese', () {
    expect(ResolvedAppLocale.fromPlatformLocales(const [Locale('ja', 'JP')]), ResolvedAppLocale.japanese);
    expect(ResolvedAppLocale.fromPlatformLocales(const [Locale('en', 'US')]), ResolvedAppLocale.english);
    expect(ResolvedAppLocale.fromPlatformLocales(const [Locale('fr', 'FR')]), ResolvedAppLocale.english);
    expect(ResolvedAppLocale.fromPlatformLocales(const []), ResolvedAppLocale.english);
  });

  testWidgets('runtime platform locale changes update UI and Accept-Language from one App-scope value', (tester) async {
    tester.platformDispatcher.localesTestValue = const [Locale('en', 'US')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    late WidgetRef appRef;
    await tester.pumpWidget(
      ProviderScope(
        child: AppLocaleBinding(
          child: Consumer(
            builder: (context, ref, child) {
              appRef = ref;
              final locale = ref.watch(appLocaleControllerProvider);
              return Directionality(
                textDirection: TextDirection.ltr,
                child: Text('${locale.locale.toLanguageTag()}:${ref.watch(inventoryApiAcceptLanguageProvider)}'),
              );
            },
          ),
        ),
      ),
    );

    expect(find.text('en:en'), findsOneWidget);

    tester.platformDispatcher.localesTestValue = const [Locale('ja', 'JP')];
    await tester.pump();

    expect(appRef.read(appLocaleControllerProvider), ResolvedAppLocale.japanese);
    expect(find.text('ja:ja'), findsOneWidget);
  });
}
