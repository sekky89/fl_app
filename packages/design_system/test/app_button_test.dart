import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget buildSubject(Widget child, {double textScaleFactor = 1}) {
    return MaterialApp(
      theme: AppTheme.light(),
      home: MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(textScaleFactor)),
        child: Scaffold(body: Center(child: child)),
      ),
    );
  }

  testWidgets(
    'primary button exposes a stable identifier and invokes its callback',
    (tester) async {
      var presses = 0;
      await tester.pumpWidget(
        buildSubject(
          AppButton(
            automationId: 'save-button',
            label: 'Save',
            onPressed: () => presses += 1,
          ),
        ),
      );

      final semantics = tester.getSemantics(
        find.byKey(const ValueKey<String>('save-button')),
      );
      expect(semantics.identifier, 'save-button');
      expect(semantics.value, 'idle');
      expect(
        semantics.getSemanticsData().hasAction(SemanticsAction.tap),
        isTrue,
      );
      expect(
        tester.getSize(find.byType(FilledButton)).height,
        greaterThanOrEqualTo(48),
      );

      await tester.tap(find.byType(FilledButton));
      expect(presses, 1);
    },
  );

  testWidgets('secondary button renders as an outlined button', (tester) async {
    await tester.pumpWidget(
      buildSubject(
        AppButton(
          automationId: 'cancel-button',
          label: 'Cancel',
          variant: AppButtonVariant.secondary,
          onPressed: () {},
        ),
      ),
    );

    expect(find.byType(OutlinedButton), findsOneWidget);
    expect(
      tester.getSize(find.byType(OutlinedButton)).height,
      greaterThanOrEqualTo(48),
    );
  });

  testWidgets('disabled button cannot be invoked', (tester) async {
    await tester.pumpWidget(
      buildSubject(
        const AppButton(
          automationId: 'disabled-button',
          label: 'Unavailable',
          onPressed: null,
        ),
      ),
    );

    final semantics = tester.getSemantics(
      find.byKey(const ValueKey<String>('disabled-button')),
    );
    expect(semantics.value, 'disabled');
    expect(
      semantics.getSemanticsData().hasAction(SemanticsAction.tap),
      isFalse,
    );
  });

  testWidgets('loading button cannot be invoked and exposes its async state', (
    tester,
  ) async {
    var presses = 0;
    await tester.pumpWidget(
      buildSubject(
        AppButton(
          automationId: 'submit-button',
          label: 'Submit',
          isLoading: true,
          onPressed: () => presses += 1,
        ),
      ),
    );

    final semantics = tester.getSemantics(
      find.byKey(const ValueKey<String>('submit-button')),
    );
    expect(semantics.value, 'loading');
    expect(
      semantics.getSemanticsData().hasAction(SemanticsAction.tap),
      isFalse,
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.tap(find.byType(FilledButton));
    expect(presses, 0);
  });

  testWidgets('long labels remain usable at a large text scale', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      buildSubject(
        AppButton(
          automationId: 'long-button',
          label: 'Continue with this intentionally long action label',
          expand: true,
          onPressed: () {},
        ),
        textScaleFactor: 3,
      ),
    );

    expect(tester.takeException(), isNull);
    expect(
      find.text('Continue with this intentionally long action label'),
      findsOneWidget,
    );
    expect(
      tester.getSize(find.byType(FilledButton)).height,
      greaterThanOrEqualTo(48),
    );
  });
}
