import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/composition/inventory/inventory_api_providers.dart';
import 'package:fl_app/app/composition/inventory/inventory_submission_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/infrastructure/inventory/fixture_inventory_submission_service.dart';
import 'package:fl_app/infrastructure/session/fake_session_repository.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

Future<void> pumpBusinessApp(WidgetTester tester, {List<Override> overrides = const []}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        inventoryRemoteSubmissionServiceProvider.overrideWithValue(
          const FixtureInventorySubmissionService(FixtureSubmissionOutcome.success, delay: Duration.zero),
        ),
        sessionRepositoryProvider.overrideWith(
          (ref, configuration) => const FakeSessionRepository(delay: Duration.zero),
        ),
        startupAuthenticationServiceProvider.overrideWith((ref, configuration) => FixtureAuthenticationService()),
        inventorySubmissionContextProvider.overrideWithValue(_submissionContext),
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
);

final class FixtureAuthenticationService implements AuthenticationService {
  FixtureAuthenticationService({this.failSignOut = false});

  final bool failSignOut;
  int _signInCalls = 0;

  @override
  Future<AuthenticationState> restore() async => const AuthenticationSignedOut();

  @override
  Future<AuthenticationSignedIn> signIn() async {
    if (_signInCalls++ == 0) {
      throw const AuthenticationException(AuthenticationFailureKind.cancelled);
    }
    return const AuthenticationSignedIn(AuthenticatedUser(userId: 'test-user', displayName: 'Test User'));
  }

  @override
  Future<void> signOut() async {
    if (failSignOut) throw const AuthenticationException(AuthenticationFailureKind.network);
  }

  @override
  Future<String?> accessToken() async => null;

  @override
  Future<String?> refreshAccessToken() async => null;

  @override
  Future<void> clearCredentials() async {}
}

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
