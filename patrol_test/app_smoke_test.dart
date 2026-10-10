import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/infrastructure/session/fake_session_repository.dart';
import 'package:fl_app/ui/menu/screens/menu/menu_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';

void main() {
  patrolTest('fake login reaches the workflow menu', ($) async {
    final container = ProviderContainer(
      overrides: [
        sessionRepositoryProvider.overrideWith(
          (ref, configuration) => const FakeSessionRepository(delay: Duration.zero),
        ),
      ],
    );
    addTearDown(container.dispose);
    await $.pumpWidgetAndSettle(UncontrolledProviderScope(container: container, child: const App()));

    await $(FilledButton).tap();
    await $.pumpAndSettle();

    expect($(MenuScreen), findsOneWidget);
  });
}
