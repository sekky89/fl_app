import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/ui/app_overlay_controller.dart';
import 'package:fl_app/ui/core/ui/app_overlay_host.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows one localized overlay at a time and advances after acknowledgement', (tester) async {
    final container = ProviderContainer.test();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          locale: Locale('ja'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: AppOverlayHost(child: ColoredBox(color: Colors.white)),
        ),
      ),
    );
    final controller = container.read(appOverlayControllerProvider.notifier);
    controller.enqueue(
      const GlobalOverlayEffect(
        id: 'maintenance',
        kind: GlobalOverlayKind.maintenance,
        priority: GlobalOverlayPriority.normal,
      ),
    );
    controller.enqueue(
      const GlobalOverlayEffect(
        id: 'fatal',
        kind: GlobalOverlayKind.fatalInitialization,
        priority: GlobalOverlayPriority.critical,
      ),
    );
    await tester.pump();

    expect(find.bySemanticsIdentifier(OverlayAutomationIds.global.value), findsOneWidget);
    expect(find.text('メンテナンス中です'), findsOneWidget);
    expect(find.text('アプリを起動できませんでした'), findsNothing);
    await tester.tap(find.bySemanticsIdentifier(OverlayAutomationIds.primary.value));
    await tester.pump();

    expect(find.text('メンテナンス中です'), findsNothing);
    expect(find.text('アプリを起動できませんでした'), findsOneWidget);
  });

  testWidgets('keeps an active effect pending but hidden while backgrounded', (tester) async {
    final container = ProviderContainer.test();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: AppOverlayHost(child: ColoredBox(color: Colors.white)),
        ),
      ),
    );
    final controller = container.read(appOverlayControllerProvider.notifier);
    controller.enqueue(
      const GlobalOverlayEffect(
        id: 'service',
        kind: GlobalOverlayKind.serviceUnavailable,
        priority: GlobalOverlayPriority.high,
      ),
    );
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pump();
    expect(find.bySemanticsIdentifier(OverlayAutomationIds.global.value), findsNothing);
    expect(container.read(appOverlayControllerProvider).isForeground, isFalse);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(find.bySemanticsIdentifier(OverlayAutomationIds.global.value), findsOneWidget);
    expect(container.read(appOverlayControllerProvider).isForeground, isTrue);
  });
}
