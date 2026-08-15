import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders determinate progress and compact percentage label', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightVariant(),
        home: const Scaffold(
          body: AppProgressIndicator(
            automationId: AutomationId('test.list-progress'),
            percent: 37,
            semanticsLabel: 'Progress',
          ),
        ),
      ),
    );

    final indicator = tester.widget<CircularProgressIndicator>(
      find.byType(CircularProgressIndicator),
    );
    expect(indicator.value, 0.37);
    expect(tester.getSize(find.byType(SizedBox)), const Size.square(40));

    final text = tester.widget<Text>(find.byType(Text));
    expect(text.style?.fontSize, 13);
    expect(text.style?.fontWeight, FontWeight.w700);
    final textSpan = text.textSpan! as TextSpan;
    expect(textSpan.children, hasLength(2));
    expect((textSpan.children![0] as TextSpan).text, '37');
    expect((textSpan.children![1] as TextSpan).style?.fontSize, 8);
    expect(
      (textSpan.children![1] as TextSpan).style?.fontWeight,
      FontWeight.w400,
    );

    final semanticsData = tester
        .getSemantics(find.byType(AppProgressIndicator))
        .getSemanticsData();
    expect(semanticsData.identifier, 'test.list-progress');
    expect(semanticsData.label, 'Progress');
    expect(semanticsData.value, '37%');
    semantics.dispose();
  });

  test('rejects percentages outside zero through one hundred', () {
    expect(
      () => AppProgressIndicator(
        automationId: const AutomationId('test.negative'),
        percent: -1,
        semanticsLabel: 'Progress',
      ),
      throwsAssertionError,
    );
    expect(
      () => AppProgressIndicator(
        automationId: const AutomationId('test.over-one-hundred'),
        percent: 101,
        semanticsLabel: 'Progress',
      ),
      throwsAssertionError,
    );
  });
}
