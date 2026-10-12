import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

import 'fixture_session_repository.dart';

Future<void> pumpBusinessApp(WidgetTester tester, {List<Override> overrides = const []}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sessionRepositoryProvider.overrideWith((ref, configuration) => const FixtureSessionRepository()),
        startupAuthenticationServiceProvider.overrideWith((ref, configuration) => FixtureAuthenticationService()),
        ...overrides,
      ],
      child: const App(),
    ),
  );
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pumpAndSettle();
}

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
