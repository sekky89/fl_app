import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/ui/menu/menu_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';

void main() {
  patrolTest('fake login reaches the workflow menu', ($) async {
    final container = ProviderContainer(
      overrides: [sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero))],
    );
    addTearDown(container.dispose);
    await $.pumpWidgetAndSettle(UncontrolledProviderScope(container: container, child: const App()));

    await $(ds.Button).which<ds.Button>((button) => button.automationId == LoginAutomationIds.submit).tap();
    await $.pumpAndSettle();

    expect($(MenuScreen), findsOneWidget);
  });
}
