import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('effect ID sequence preserves its owner prefix and increments monotonically', () {
    final sequence = UiEffectIdSequence('flow-1:page-2');

    expect(sequence.next(), const UiEffectId('flow-1:page-2:1'));
    expect(sequence.next(), const UiEffectId('flow-1:page-2:2'));
  });

  testWidgets('delivers the same effect ID only once across rebuilds', (tester) async {
    UiEffect? effect = const _MessageEffect(UiEffectId('effect-1'));
    late StateSetter setState;
    final handled = <String>[];
    final consumed = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, update) {
            setState = update;
            return UiEffectListener<UiEffect>(
              effect: effect,
              onEffect: (_, value) async => handled.add(value.id.value),
              onConsumed: (id) => consumed.add(id.value),
              child: const SizedBox(),
            );
          },
        ),
      ),
    );
    await tester.pump();

    setState(() => effect = const _MessageEffect(UiEffectId('effect-1')));
    await tester.pump();
    setState(() => effect = const _MessageEffect(UiEffectId('effect-2')));
    await tester.pump();

    expect(handled, ['effect-1', 'effect-2']);
    expect(consumed, ['effect-1', 'effect-2']);
  });

  testWidgets('before-handling consumption clears navigation effects before the page can unmount', (tester) async {
    final events = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: UiEffectListener<UiEffect>(
          effect: const _MessageEffect(UiEffectId('navigation-effect')),
          consumption: UiEffectConsumption.beforeHandling,
          onConsumed: (_) => events.add('consumed'),
          onEffect: (_, _) async => events.add('handled'),
          child: const SizedBox(),
        ),
      ),
    );
    await tester.pump();

    expect(events, ['consumed', 'handled']);
  });

  test('navigation intent carries route identity and typed parameters', () {
    final intent = OpenRouteNavigationIntent(
      id: const UiEffectId('navigation-1'),
      routeId: 'workflow-step-2',
      pathParameters: const [RouteParameter(name: 'workflowId', value: 'inventory')],
      queryParameters: const [RouteParameter(name: 'filter', value: 'open')],
    );

    expect(intent.routeId, 'workflow-step-2');
    expect(intent.pathParameters.single.name, 'workflowId');
    expect(intent.queryParameters.single.value, 'open');
  });
}

final class _MessageEffect implements UiEffect {
  const _MessageEffect(this.id);

  @override
  final UiEffectId id;
}
