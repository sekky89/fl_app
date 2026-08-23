import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/routing/app_router.dart';
import 'package:fl_app/ui/login/login_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('splash session transition navigates to the generated login route', (tester) async {
    final container = ProviderContainer(overrides: [splashDelayProvider.overrideWithValue(Duration.zero)]);
    addTearDown(container.dispose);

    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const App()));
    await tester.pumpAndSettle();

    expect(container.read(sessionControllerProvider).status, SessionStatus.unauthenticated);
    expect(container.read(routerProvider).routeInformationProvider.value.uri.path, '/login');
    expect(find.byType(LoginScreen), findsOneWidget);
  });
}
