import 'package:fl_app/app.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('fake login loads the dynamic workflow menu', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero))],
        child: const App(),
      ),
    );

    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byKey(const ValueKey<String>('login.submit')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey<String>('login.submit')));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier('screen.menu'), findsOneWidget);
    expect(find.bySemanticsIdentifier('menu.workflow.inventory'), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier('menu.workflow.inventory'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier('screen.workflow.inventory.step1'), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier('workflow.step1.item.zone-a'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier('screen.workflow.inventory.step2'), findsOneWidget);
    expect(find.bySemanticsIdentifier('workflow.step2.item.item-001'), findsOneWidget);
  });
}
