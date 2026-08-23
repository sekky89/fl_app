import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/composition/outbox/outbox_composition_providers.dart';
import 'package:fl_app/app/composition/inventory/inventory_submission_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/usecase/inventory/use_cases/submit_inventory_use_case.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_view_model.dart';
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
        inventorySubmissionContextProvider.overrideWithValue(_submissionContext),
        submitInventoryUseCaseProvider.overrideWith((ref) => ref.watch(inventorySubmissionUseCaseProvider)),
        ...overrides,
      ],
      child: const App(),
    ),
  );
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pumpAndSettle();
}

const _submissionContext = InventorySubmissionContext(
  userId: 'test-user',
  workflowId: 'inventory',
  actionId: 'submit',
  configurationVersion: 'test-v1',
  actionContractVersion: 'inventory-submission-v2',
  retryPolicyId: 'lock-retry',
);

Future<void> loginBusinessApp(WidgetTester tester) async {
  final submit = find.bySemanticsIdentifier(LoginSemanticIds.submit.value);
  expect(submit, findsOneWidget);
  await tester.ensureVisible(submit);
  await tester.tap(submit);
  await tester.pumpAndSettle();
}

Future<void> openFirstWorkflow(WidgetTester tester) async {
  final option = find.bySemanticsIdentifier(MenuSemanticIds.option.value);
  expect(option, findsOneWidget);
  await tester.ensureVisible(option);
  await tester.tap(option);
  await tester.pumpAndSettle();
}

Future<void> openFirstInventoryItem(WidgetTester tester) async {
  final item = find.bySemanticsIdentifier(InventorySemanticIds.listItem.value).first;
  expect(item, findsOneWidget);
  await tester.ensureVisible(item);
  await tester.tap(item);
  await tester.pumpAndSettle();
}
