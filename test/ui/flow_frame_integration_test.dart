import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/l10n/app_localizations_delegates.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/app_screen_frame.dart';
import 'package:fl_app/ui/imports/screens/imports_widgets.dart' as imports;
import 'package:fl_app/ui/stock/screens/stock_widgets.dart' as stock;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final frames = <({String name, Widget Function({required bool busy, required VoidCallback onPressed}) build})>[
    (
      name: 'stock',
      build: ({required busy, required onPressed}) => stock.FlowFrame(
        title: 'Stock',
        screenId: ScreenSemanticIds.stockOverview,
        busy: busy,
        error: null,
        notice: null,
        slivers: [
          SliverToBoxAdapter(
            child: TextButton(onPressed: onPressed, child: const Text('Continue')),
          ),
        ],
      ),
    ),
    (
      name: 'imports',
      build: ({required busy, required onPressed}) => imports.FlowFrame(
        title: 'Imports',
        screenId: ScreenSemanticIds.importsScope,
        busy: busy,
        error: null,
        notice: null,
        slivers: [
          SliverToBoxAdapter(
            child: TextButton(onPressed: onPressed, child: const Text('Continue')),
          ),
        ],
      ),
    ),
  ];

  for (final frame in frames) {
    testWidgets('${frame.name} keeps content mounted and blocks actions while busy', (tester) async {
      var taps = 0;
      Widget app({required bool busy}) => MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: frame.build(busy: busy, onPressed: () => taps++),
      );

      await tester.pumpWidget(app(busy: true));
      expect(find.byType(AppScreenFrame), findsOneWidget);
      final action = tester.element(find.text('Continue'));
      await tester.tap(find.text('Continue'), warnIfMissed: false);
      await tester.pump();
      expect(taps, 0);

      await tester.pumpWidget(app(busy: false));
      expect(tester.element(find.text('Continue')), same(action));
      await tester.tap(find.text('Continue'));
      expect(taps, 1);
    });
  }
}
