import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/providers/outbox_composition_providers.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

import 'fake_outbox_repository_handle.dart';

Future<void> pumpBusinessApp(WidgetTester tester, {List<Override> overrides = const []}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
        outboxRepositoryHandleProvider.overrideWithValue(createFakeOutboxRepositoryHandle()),
        ...overrides,
      ],
      child: const App(),
    ),
  );
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pumpAndSettle();
}

Future<void> loginBusinessApp(WidgetTester tester) async {
  final submit = find.bySemanticsIdentifier(LoginAutomationIds.submit.value);
  expect(submit, findsOneWidget);
  await tester.ensureVisible(submit);
  await tester.tap(submit);
  await tester.pumpAndSettle();
}

Future<void> openFirstWorkflow(WidgetTester tester) async {
  final option = find.bySemanticsIdentifier(MenuAutomationIds.option.value);
  expect(option, findsOneWidget);
  await tester.ensureVisible(option);
  await tester.tap(option);
  await tester.pumpAndSettle();
}

Future<void> openFirstInventoryItem(WidgetTester tester) async {
  final item = find.bySemanticsIdentifier(InventoryAutomationIds.listItem.value).first;
  expect(item, findsOneWidget);
  await tester.ensureVisible(item);
  await tester.tap(item);
  await tester.pumpAndSettle();
}
