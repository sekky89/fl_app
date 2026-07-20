import 'package:fl_app/app/logging/app_logging.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('invalid route intent is logged, consumed, and keeps the current screen', (tester) async {
    final logger = _RecordingLogger();
    final consumed = <UiEffectId>[];
    await tester.pumpWidget(
      MaterialApp(
        home: NavigationIntentExecutor(
          configuration: fixtureSessionConfiguration,
          intent: OpenRouteNavigationIntent(id: const UiEffectId('unknown-route-effect'), routeId: 'unknown-route'),
          onConsumed: consumed.add,
          logger: logger,
          child: const Text('current screen'),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('current screen'), findsOneWidget);
    expect(logger.errors, ['navigation.intent.rejected type=OpenRouteNavigationIntent']);
    expect(consumed, [const UiEffectId('unknown-route-effect')]);
  });
}

final class _RecordingLogger implements AppLogger {
  final List<String> errors = [];

  @override
  void debug(String event) {}

  @override
  void info(String event) {}

  @override
  void warning(String event) {}

  @override
  void error(String event, Object error, StackTrace stackTrace) => errors.add(event);
}
