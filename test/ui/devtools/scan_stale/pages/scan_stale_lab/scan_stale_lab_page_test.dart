import 'package:fl_app/ui/devtools/scan_stale/pages/scan_stale_lab/scan_stale_lab_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('fixture scanner sends a normalized serial to the ViewModel', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: ScanStaleLabPage())));

    await tester.tap(find.byKey(const ValueKey('fixture-known-serial')));
    await tester.pumpAndSettle();

    expect(find.textContaining('Matched stale data: Fixture item 001'), findsOneWidget);
  });
}
