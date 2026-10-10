import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/composition/inventory/inventory_repository_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/infrastructure/inventory/fake_inventory_repository.dart';
import 'package:fl_app/infrastructure/inventory/fixture_inventory_dataset.dart';
import 'package:fl_app/infrastructure/session/fake_session_repository.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/business_app_test_harness.dart';

void main() {
  const rowCount = 2000;

  testWidgets('ListView.builder does not build all 2000 rows initially', (tester) async {
    final builtRows = <int>{};

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ListView.builder(
            itemCount: rowCount,
            itemExtent: 48,
            itemBuilder: (context, index) {
              builtRows.add(index);
              return Text('Row $index');
            },
          ),
        ),
      ),
    );

    expect(builtRows, isNotEmpty);
    expect(builtRows.length, lessThan(rowCount));
    expect(builtRows, isNot(contains(rowCount - 1)));
  });

  testWidgets('SliverList.builder does not build all 2000 rows initially', (tester) async {
    final builtRows = <int>{};

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverList.builder(
                itemCount: rowCount,
                itemBuilder: (context, index) {
                  builtRows.add(index);
                  return SizedBox(height: 48, child: Text('Row $index'));
                },
              ),
            ],
          ),
        ),
      ),
    );

    expect(builtRows, isNotEmpty);
    expect(builtRows.length, lessThan(rowCount));
    expect(builtRows, isNot(contains(rowCount - 1)));
  });

  testWidgets('actual inventory product screen lazily builds and can reach the 2000th product', (tester) async {
    final dataset = FixtureInventoryDataset.large(seed: 17);
    final targetProducts = dataset.productsByShelf[dataset.targetShelfId]!;
    final firstProduct = targetProducts.first;
    final lastProduct = targetProducts.last;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          startupAuthenticationServiceProvider.overrideWith((ref, configuration) => FixtureAuthenticationService()),
          sessionRepositoryProvider.overrideWith(
            (ref, configuration) => const FakeSessionRepository(delay: Duration.zero),
          ),
          inventoryRepositoryProvider.overrideWithValue(
            FakeInventoryRepository.fromDataset(dataset, delay: Duration.zero),
          ),
        ],
        child: const App(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsIdentifier(LoginSemanticIds.submit.value));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(MenuSemanticIds.option.value));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(InventorySemanticIds.listItem.value).first);
    await tester.pumpAndSettle();

    expect(find.text(firstProduct.name), findsOneWidget);
    expect(find.text(lastProduct.name), findsNothing);
    expect(find.byType(TextFormField).evaluate().length, lessThan(2000));

    await tester.scrollUntilVisible(
      find.text(lastProduct.name),
      10000,
      scrollable: find.byWidgetPredicate(
        (widget) => widget is Scrollable && widget.axisDirection == AxisDirection.down,
        description: 'vertical inventory scrollable',
      ),
      maxScrolls: 100,
    );

    expect(find.text(lastProduct.name), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('invalid raw quantity remains in ViewModel state after its sliver row is unmounted and rebuilt', (
    tester,
  ) async {
    final dataset = FixtureInventoryDataset.medium(seed: 23);
    final targetProducts = dataset.productsByShelf[dataset.targetShelfId]!;
    final firstProduct = targetProducts.first;
    final lastProduct = targetProducts.last;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          startupAuthenticationServiceProvider.overrideWith((ref, configuration) => FixtureAuthenticationService()),
          sessionRepositoryProvider.overrideWith(
            (ref, configuration) => const FakeSessionRepository(delay: Duration.zero),
          ),
          inventoryRepositoryProvider.overrideWithValue(
            FakeInventoryRepository.fromDataset(dataset, delay: Duration.zero),
          ),
        ],
        child: const App(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsIdentifier(LoginSemanticIds.submit.value));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(MenuSemanticIds.option.value));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(InventorySemanticIds.listItem.value).first);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, '9');
    await tester.enterText(find.byType(TextFormField).first, 'not-a-number');
    await tester.scrollUntilVisible(
      find.text(lastProduct.name),
      1000,
      scrollable: find.byWidgetPredicate(
        (widget) => widget is Scrollable && widget.axisDirection == AxisDirection.down,
        description: 'vertical inventory scrollable',
      ),
      maxScrolls: 100,
    );
    expect(find.text(firstProduct.name), findsNothing);

    await tester.scrollUntilVisible(
      find.text(firstProduct.name),
      -1000,
      scrollable: find.byWidgetPredicate(
        (widget) => widget is Scrollable && widget.axisDirection == AxisDirection.down,
        description: 'vertical inventory scrollable',
      ),
      maxScrolls: 100,
    );

    expect(find.text(firstProduct.name), findsOneWidget);
    final rebuiltField = tester.widget<TextFormField>(find.byType(TextFormField).first);
    expect(rebuiltField.controller?.text ?? rebuiltField.initialValue ?? '', 'not-a-number');
    expect(tester.takeException(), isNull);
  });
}
