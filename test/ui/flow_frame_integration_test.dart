import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/app_screen_frame.dart';
import 'package:fl_app/ui/imports/screens/imports_widgets.dart' as imports;
import 'package:fl_app/ui/stock/screens/stock_widgets.dart' as stock;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final frames = <({String name, Widget Function(bool, VoidCallback) build})>[
    (
      name: 'stock',
      build: (busy, onPressed) => stock.FlowFrame(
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
      build: (busy, onPressed) => imports.FlowFrame(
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
      Widget app(bool busy) => MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: frame.build(busy, () => taps++),
      );

      await tester.pumpWidget(app(true));
      expect(find.byType(AppScreenFrame), findsOneWidget);
      final action = tester.element(find.text('Continue'));
      await tester.tap(find.text('Continue'), warnIfMissed: false);
      await tester.pump();
      expect(taps, 0);

      await tester.pumpWidget(app(false));
      expect(tester.element(find.text('Continue')), same(action));
      await tester.tap(find.text('Continue'));
      expect(taps, 1);
    });
  }
}
