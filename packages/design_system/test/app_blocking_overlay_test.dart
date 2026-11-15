import 'package:design_system/design_system.dart' as ds;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'test_semantic_ids.dart';

void main() {
  testWidgets('exposes blocking content and typed action slots', (tester) async {
    var primaryCalls = 0;
    var secondaryCalls = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ds.BlockingOverlay(
            semanticId: TestSemanticIds.overlay,
            primaryActionSemanticId: TestSemanticIds.overlayPrimary,
            title: 'Update required',
            message: 'Install the latest version.',
            primaryActionLabel: 'Update',
            onPrimaryAction: () => primaryCalls++,
            secondaryActionLabel: 'Later',
            secondaryActionSemanticId: TestSemanticIds.overlaySecondary,
            onSecondaryAction: () => secondaryCalls++,
          ),
        ),
      ),
    );

    expect(find.bySemanticsIdentifier(TestSemanticIds.overlay.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(TestSemanticIds.overlayPrimary.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(TestSemanticIds.overlaySecondary.value), findsOneWidget);
    await tester.tap(find.bySemanticsIdentifier(TestSemanticIds.overlaySecondary.value));
    await tester.tap(find.bySemanticsIdentifier(TestSemanticIds.overlayPrimary.value));

    expect(primaryCalls, 1);
    expect(secondaryCalls, 1);
  });
}
